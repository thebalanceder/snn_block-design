#!/usr/bin/env python3













from __future__ import annotations

import argparse
import json
import struct
import sys
from pathlib import Path

import numpy as np


ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

from tests.fpga_10class_inference import compute_positive_potential, ttfs_order_from_potential              


def read_idx_images(path: Path) -> np.ndarray:
    with path.open("rb") as f:
        magic, n_images, rows, cols = struct.unpack(">IIII", f.read(16))
        if magic != 2051:
            raise ValueError(f"Bad image magic {magic} in {path}")
        data = np.frombuffer(f.read(), dtype=np.uint8)
    return data.reshape(n_images, rows, cols).astype(np.float32) / 255.0


def read_idx_labels(path: Path) -> np.ndarray:
    with path.open("rb") as f:
        magic, n_labels = struct.unpack(">II", f.read(8))
        if magic != 2049:
            raise ValueError(f"Bad label magic {magic} in {path}")
        data = np.frombuffer(f.read(), dtype=np.uint8)
    if len(data) != n_labels:
        raise ValueError(f"Expected {n_labels} labels, got {len(data)}")
    return data.astype(np.int64)


def main() -> int:
    parser = argparse.ArgumentParser(description="Generate RTL MNIST accuracy stimulus")
    parser.add_argument("--deployment", default="data/cache/mnist_10class_deployment_100n.npz")
    parser.add_argument("--images", type=int, default=100)
    parser.add_argument("--source-offset", type=int, default=128)
    parser.add_argument("--pixel-threshold", type=float, default=0.3)
    parser.add_argument("--out-dir", default="hardware/hdl/tb/data")
    args = parser.parse_args()

    deployment = ROOT / args.deployment
    data = np.load(deployment, allow_pickle=True)
    q_weights = data["q_weights"].astype(np.int8)
    n_output = int(data["n_output"])
    n_classes = int(data["n_classes"])
    features_per_class = int(data["features_per_class"])
    if args.source_offset + n_output > 256:
        raise ValueError("source_offset + n_output must fit old generated HLS 8-bit ID artifact")

    raw = ROOT / "software/python/data/MNIST/raw"
    images = read_idx_images(raw / "t10k-images-idx3-ubyte")
    labels = read_idx_labels(raw / "t10k-labels-idx1-ubyte")
    n_images = min(int(args.images), len(labels))

    out_dir = ROOT / args.out_dir
    out_dir.mkdir(parents=True, exist_ok=True)
    mem_path = out_dir / f"boardless_mnist_rtl_accuracy_{n_images}.mem"
    summary_path = out_dir / f"boardless_mnist_rtl_accuracy_{n_images}.json"

    confusion_expected = np.zeros((n_classes, n_classes), dtype=np.int64)
    event_count = 0
    total_active_pixels = 0
    total_potential_spikes = 0

    with mem_path.open("w", encoding="utf-8") as f:
        f.write(f"# images {n_images}\n")
        f.write(f"# n_output {n_output}\n")
        f.write(f"# features_per_class {features_per_class}\n")
        f.write(f"# source_offset {args.source_offset}\n")
        f.write("# image label expected_class source_id output_id potential rank\n")

        for img_idx in range(n_images):
            img = images[img_idx]
            label = int(labels[img_idx])
            potential = compute_positive_potential(img, q_weights, pixel_th=float(args.pixel_threshold))
            order = ttfs_order_from_potential(potential)
            order = order[potential[order] > 0]
            if order.size == 0:
                order = np.array([0], dtype=np.int64)
            expected_output = int(order[0])
            expected_class = expected_output // features_per_class
            confusion_expected[label, expected_class] += 1
            total_active_pixels += int((img.reshape(-1) > float(args.pixel_threshold)).sum())
            total_potential_spikes += int(order.size)

            for rank, output_id in enumerate(order):
                output_i = int(output_id)
                source_id = int(args.source_offset + output_i)
                f.write(
                    f"{img_idx} {label} {expected_class} {source_id} "
                    f"{output_i} {int(potential[output_i])} {rank}\n"
                )
                event_count += 1

    summary = {
        "deployment": str(deployment),
        "mem_file": str(mem_path),
        "images": n_images,
        "events": event_count,
        "source_offset": int(args.source_offset),
        "n_output": n_output,
        "n_classes": n_classes,
        "features_per_class": features_per_class,
        "pixel_threshold": float(args.pixel_threshold),
        "expected_ttfs_accuracy": float(np.trace(confusion_expected) / n_images),
        "expected_confusion_matrix": confusion_expected.tolist(),
        "avg_active_pixels_per_image": float(total_active_pixels / n_images),
        "avg_events_per_image": float(total_potential_spikes / n_images),
    }
    summary_path.write_text(json.dumps(summary, indent=2), encoding="utf-8")

    print(f"Wrote {event_count} events for {n_images} images")
    print(f"Expected TTFS accuracy: {summary['expected_ttfs_accuracy'] * 100:.2f}%")
    print(f"Mem: {mem_path}")
    print(f"Summary: {summary_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
