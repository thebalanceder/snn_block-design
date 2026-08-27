#!/usr/bin/env python3














from __future__ import annotations

import argparse
import json
import re
import struct
import sys
import time
from pathlib import Path

import numpy as np


def repo_root() -> Path:
    return Path(__file__).resolve().parents[2]


ROOT = repo_root()
sys.path.insert(0, str(ROOT))

from tests.fpga_10class_inference import (              
    compute_positive_potential,
    sw_reference_10class,
)


def read_idx_images(path: Path) -> np.ndarray:
    with path.open("rb") as f:
        magic, n_images, rows, cols = struct.unpack(">IIII", f.read(16))
        if magic != 2051:
            raise ValueError(f"Bad MNIST image magic {magic} in {path}")
        data = np.frombuffer(f.read(), dtype=np.uint8)
    return data.reshape(n_images, rows, cols).astype(np.float32) / 255.0


def read_idx_labels(path: Path) -> np.ndarray:
    with path.open("rb") as f:
        magic, n_labels = struct.unpack(">II", f.read(8))
        if magic != 2049:
            raise ValueError(f"Bad MNIST label magic {magic} in {path}")
        data = np.frombuffer(f.read(), dtype=np.uint8)
    if len(data) != n_labels:
        raise ValueError(f"Expected {n_labels} labels, found {len(data)}")
    return data.astype(np.int64)


def find_mnist_raw(root: Path) -> tuple[Path, Path]:
    candidates = [
        root / "software/python/data/MNIST/raw",
        root / "data/MNIST/raw",
        root / "data/raw",
    ]
    for raw in candidates:
        image_path = raw / "t10k-images-idx3-ubyte"
        label_path = raw / "t10k-labels-idx1-ubyte"
        if image_path.exists() and label_path.exists():
            return image_path, label_path
    raise FileNotFoundError("MNIST raw test IDX files were not found")


def confusion_to_per_class(confusion: np.ndarray) -> list[dict]:
    rows = confusion.sum(axis=1)
    out = []
    for cls in range(confusion.shape[0]):
        total = int(rows[cls])
        correct = int(confusion[cls, cls])
        acc = float(correct / total) if total else 0.0
        out.append({
            "class": cls,
            "correct": correct,
            "total": total,
            "accuracy": acc,
        })
    return out


def parse_convergence_log(path: Path) -> dict:
    if not path.exists():
        return {
            "source": str(path),
            "available": False,
            "note": "No convergence log found.",
            "epochs": [],
        }

    text = path.read_text(encoding="utf-8", errors="replace")
    rows = []
    pattern = re.compile(
        r"Ep\s+(\d+):.*?sw_val=([0-9.]+)%\s+fc_val=([0-9.]+)%\s+pi_val=([0-9.]+)%"
    )
    for match in pattern.finditer(text):
        rows.append({
            "epoch": int(match.group(1)),
            "sw_val_accuracy": float(match.group(2)) / 100.0,
            "faithful_onchip_val_accuracy": float(match.group(3)) / 100.0,
            "pure_int8_val_accuracy": float(match.group(4)) / 100.0,
        })

    if not rows:
        return {
            "source": str(path),
            "available": False,
            "note": "Convergence log exists but no epoch rows were parsed.",
            "epochs": [],
        }

    best_sw = max(rows, key=lambda r: r["sw_val_accuracy"])
    best_fc = max(rows, key=lambda r: r["faithful_onchip_val_accuracy"])
    best_pi = max(rows, key=lambda r: r["pure_int8_val_accuracy"])
    return {
        "source": str(path),
        "available": True,
        "note": (
            "Parsed from the author's existing full-scale comparison log. "
            "That log uses 784 inputs and 15 features/class; the deployment "
            "benchmarked here uses the saved 100-output deployment package."
        ),
        "epochs_recorded": len(rows),
        "epochs": rows,
        "best": {
            "sw": best_sw,
            "faithful_onchip": best_fc,
            "pure_int8": best_pi,
        },
    }


def markdown_table_confusion(confusion: np.ndarray) -> str:
    header = "| true\\pred | " + " | ".join(str(i) for i in range(10)) + " |"
    sep = "|---:" + "|---:" * 10 + "|"
    lines = [header, sep]
    for cls, row in enumerate(confusion):
        lines.append("| " + str(cls) + " | " + " | ".join(str(int(v)) for v in row) + " |")
    return "\n".join(lines)


def write_markdown(path: Path, result: dict) -> None:
    ttfs = result["ttfs_first_spike"]
    count = result["group_count_reference"]
    bench = result["benchmark"]
    conv = result["training_convergence"]

    lines = [
        "# Author MNIST Boardless Benchmark",
        "",
        f"Run date: {result['run_date']}",
        "",
        "This benchmark uses the author's saved 10-class deployment package and "
        "the software reference functions from `tests/fpga_10class_inference.py`. "
        "It is boardless: no `design_1_wrapper`, DMA, DDR, or physical FPGA board is used.",
        "",
        "## Classification Accuracy",
        "",
        f"- Primary TTFS/first-spike accuracy: {ttfs['accuracy'] * 100:.2f}% "
        f"({ttfs['correct']}/{ttfs['total']})",
        f"- Group-count reference accuracy: {count['accuracy'] * 100:.2f}% "
        f"({count['correct']}/{count['total']})",
        "",
        "## Per-Class Accuracy",
        "",
        "| Class | Correct | Total | Accuracy |",
        "|---:|---:|---:|---:|",
    ]
    for row in ttfs["per_class_accuracy"]:
        lines.append(
            f"| {row['class']} | {row['correct']} | {row['total']} | "
            f"{row['accuracy'] * 100:.2f}% |"
        )

    lines += [
        "",
        "## Confusion Matrix",
        "",
        "Rows are true labels and columns are predicted labels.",
        "",
        markdown_table_confusion(np.array(ttfs["confusion_matrix"], dtype=np.int64)),
        "",
        "## Full MNIST Benchmark",
        "",
        f"- Test images: {bench['test_images']}",
        f"- Total active pixels: {bench['total_active_pixels']}",
        f"- Average active pixels/image: {bench['avg_active_pixels_per_image']:.2f}",
        f"- Total TTFS spike words: {bench['total_ttfs_spike_words']}",
        f"- Average TTFS spike words/image: {bench['avg_ttfs_spike_words_per_image']:.2f}",
        f"- Host benchmark time: {bench['host_wall_time_s']:.3f} s",
        f"- Host throughput: {bench['host_images_per_second']:.2f} images/s",
        f"- Model outputs: {result['model']['n_output']}",
        f"- Features per class: {result['model']['features_per_class']}",
        f"- Quantized threshold: {result['model']['threshold']}",
        "",
        "## Training Convergence",
        "",
    ]

    if conv["available"]:
        best = conv["best"]
        lines += [
            f"- Source: `{conv['source']}`",
            f"- Epochs recorded: {conv['epochs_recorded']}",
            f"- Best SW validation: {best['sw']['sw_val_accuracy'] * 100:.2f}% "
            f"at epoch {best['sw']['epoch']}",
            f"- Best faithful-on-chip validation: "
            f"{best['faithful_onchip']['faithful_onchip_val_accuracy'] * 100:.2f}% "
            f"at epoch {best['faithful_onchip']['epoch']}",
            f"- Best pure-int8 validation: {best['pure_int8']['pure_int8_val_accuracy'] * 100:.2f}% "
            f"at epoch {best['pure_int8']['epoch']}",
            "",
            "First/selected epoch rows:",
            "",
            "| Epoch | SW Val | Faithful On-Chip Val | Pure Int8 Val |",
            "|---:|---:|---:|---:|",
        ]
        selected = conv["epochs"][:5] + conv["epochs"][-5:]
        seen = set()
        for row in selected:
            if row["epoch"] in seen:
                continue
            seen.add(row["epoch"])
            lines.append(
                f"| {row['epoch']} | {row['sw_val_accuracy'] * 100:.2f}% | "
                f"{row['faithful_onchip_val_accuracy'] * 100:.2f}% | "
                f"{row['pure_int8_val_accuracy'] * 100:.2f}% |"
            )
        lines += ["", f"Note: {conv['note']}"]
    else:
        lines += [f"- {conv['note']}"]

    lines += [
        "",
        "## Boardless Boundary",
        "",
        "- Full classification metrics above are from the author's board inference "
        "software reference path, not a physical PYNQ run.",
        "- The HLS+RTL xsim flow was separately verified on small and MNIST-style "
        "streams in `outputs/boardless_hls_rtl_sim_results.json`.",
        "- Full 10,000-image xsim classification was not run because the complete "
        "checked-in HLS RTL artifact is the older `hls_csim_output` export with "
        "8-bit sideband IDs and no newer `learn_weight_*` ports.",
    ]
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description="Boardless full-MNIST metrics for author deployment")
    parser.add_argument("--deployment", default="data/cache/mnist_10class_deployment_100n.npz")
    parser.add_argument("--convergence-log", default="logs/analysis_existing.txt")
    parser.add_argument("--out-json", default="outputs/author_mnist_boardless_benchmark.json")
    parser.add_argument("--out-md", default="outputs/author_mnist_boardless_benchmark.md")
    parser.add_argument("--pixel-threshold", type=float, default=0.3)
    parser.add_argument("--max-images", type=int, default=0, help="0 means full test set")
    args = parser.parse_args()

    deployment_path = ROOT / args.deployment
    if not deployment_path.exists():
        raise FileNotFoundError(f"Deployment NPZ not found: {deployment_path}")

    image_path, label_path = find_mnist_raw(ROOT)
    images = read_idx_images(image_path)
    labels = read_idx_labels(label_path)
    if args.max_images > 0:
        images = images[:args.max_images]
        labels = labels[:args.max_images]

    data = np.load(deployment_path, allow_pickle=True)
    q_weights = data["q_weights"].astype(np.int8)
    threshold = int(data["threshold"])
    n_output = int(data["n_output"])
    n_classes = int(data["n_classes"])
    features_per_class = int(data["features_per_class"])

    confusion_ttfs = np.zeros((n_classes, n_classes), dtype=np.int64)
    confusion_count = np.zeros((n_classes, n_classes), dtype=np.int64)
    total_active_pixels = 0
    total_ttfs_words = 0
    positive_counts = []

    t0 = time.perf_counter()
    for img, label in zip(images, labels):
        potential = compute_positive_potential(
            img, q_weights, pixel_th=float(args.pixel_threshold)
        )
        ref = sw_reference_10class(
            img,
            q_weights,
            threshold,
            n_classes=n_classes,
            fps_per_class=features_per_class,
            pixel_th=float(args.pixel_threshold),
            potential=potential,
        )
        label_i = int(label)
        pred_ttfs = int(ref["pred"])
        pred_count = int(ref["pred_count"])
        confusion_ttfs[label_i, pred_ttfs] += 1
        confusion_count[label_i, pred_count] += 1

        active_pixels = int((img.reshape(-1) > float(args.pixel_threshold)).sum())
        ttfs_words = int((potential > 0).sum())
        total_active_pixels += active_pixels
        total_ttfs_words += ttfs_words
        positive_counts.append(ttfs_words)

    elapsed = time.perf_counter() - t0
    total = int(len(labels))
    correct_ttfs = int(np.trace(confusion_ttfs))
    correct_count = int(np.trace(confusion_count))

    result = {
        "run_date": time.strftime("%Y-%m-%d %H:%M:%S"),
        "mode": "boardless_author_reference",
        "deployment": str(deployment_path),
        "mnist_images": str(image_path),
        "mnist_labels": str(label_path),
        "model": {
            "n_input": 784,
            "n_output": n_output,
            "n_classes": n_classes,
            "features_per_class": features_per_class,
            "threshold": threshold,
            "q_weight_shape": list(q_weights.shape),
            "q_weight_min": int(q_weights.min()),
            "q_weight_max": int(q_weights.max()),
        },
        "ttfs_first_spike": {
            "correct": correct_ttfs,
            "total": total,
            "accuracy": float(correct_ttfs / total),
            "confusion_matrix": confusion_ttfs.tolist(),
            "per_class_accuracy": confusion_to_per_class(confusion_ttfs),
        },
        "group_count_reference": {
            "correct": correct_count,
            "total": total,
            "accuracy": float(correct_count / total),
            "confusion_matrix": confusion_count.tolist(),
            "per_class_accuracy": confusion_to_per_class(confusion_count),
        },
        "benchmark": {
            "test_images": total,
            "pixel_threshold": float(args.pixel_threshold),
            "total_active_pixels": int(total_active_pixels),
            "avg_active_pixels_per_image": float(total_active_pixels / total),
            "total_ttfs_spike_words": int(total_ttfs_words),
            "avg_ttfs_spike_words_per_image": float(total_ttfs_words / total),
            "min_ttfs_spike_words_per_image": int(np.min(positive_counts)),
            "max_ttfs_spike_words_per_image": int(np.max(positive_counts)),
            "host_wall_time_s": float(elapsed),
            "host_images_per_second": float(total / elapsed),
        },
        "training_convergence": parse_convergence_log(ROOT / args.convergence_log),
        "boardless_boundary": {
            "full_mnist_classification_source": "tests/fpga_10class_inference.py software reference",
            "physical_board_used": False,
            "full_10000_image_xsim_classification_used": False,
            "reason_full_xsim_not_used": (
                "The complete checked-in HLS RTL artifact is older, limited to the "
                "hls_csim_output export with 8-bit sideband IDs and no newer "
                "learn_weight_* ports. The xsim HLS+RTL datapath was verified "
                "separately on small and MNIST-style spike streams."
            ),
        },
    }

    out_json = ROOT / args.out_json
    out_md = ROOT / args.out_md
    out_json.parent.mkdir(parents=True, exist_ok=True)
    out_md.parent.mkdir(parents=True, exist_ok=True)
    out_json.write_text(json.dumps(result, indent=2), encoding="utf-8")
    write_markdown(out_md, result)

    print(f"Primary TTFS accuracy: {correct_ttfs}/{total} = {correct_ttfs / total * 100:.2f}%")
    print(f"Group-count accuracy:  {correct_count}/{total} = {correct_count / total * 100:.2f}%")
    print(f"Host benchmark: {elapsed:.3f}s, {total / elapsed:.2f} images/s")
    print(f"Wrote: {out_json}")
    print(f"Wrote: {out_md}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
