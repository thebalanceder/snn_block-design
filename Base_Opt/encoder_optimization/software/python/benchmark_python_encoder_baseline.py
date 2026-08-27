#!/usr/bin/env python3

















from __future__ import annotations

import argparse
import json
import statistics
import struct
import time
from pathlib import Path

import numpy as np


ROOT = Path(__file__).resolve().parents[2]
RAW_DIR = ROOT / "software/python/data/MNIST/raw"
OUT_DIR = ROOT / "outputs"


def read_idx_images(path: Path) -> np.ndarray:
    with path.open("rb") as f:
        magic, n_images, rows, cols = struct.unpack(">IIII", f.read(16))
        if magic != 2051:
            raise ValueError(f"Bad IDX image magic {magic} in {path}")
        data = np.frombuffer(f.read(), dtype=np.uint8)
    return data.reshape(n_images, rows, cols)


def pack_frame_words(image: np.ndarray) -> list[int]:
    pixels = image.reshape(-1).astype(np.uint8)
    words: list[int] = []
    for i in range(0, pixels.size, 4):
        b0 = int(pixels[i])
        b1 = int(pixels[i + 1])
        b2 = int(pixels[i + 2])
        b3 = int(pixels[i + 3])
        words.append(b0 | (b1 << 8) | (b2 << 16) | (b3 << 24))
    return words


def encode_scalar(images: np.ndarray, threshold: int, timesteps: int) -> int:
    phase = [0] * 784
    total_spikes = 0
    for image in images:
        pixels = image.reshape(-1)
        for _ in range(timesteps):
            for ch in range(784):
                phase[ch] += int(pixels[ch])
                if phase[ch] >= threshold:
                    total_spikes += 1
                    phase[ch] -= threshold
    return total_spikes


def encode_numpy(images: np.ndarray, threshold: int, timesteps: int) -> int:
    phase = np.zeros(784, dtype=np.int32)
    total_spikes = 0
    flat = images.reshape(images.shape[0], 784).astype(np.int32, copy=False)
    for image in flat:
        for _ in range(timesteps):
            phase += image
            spikes = phase >= threshold
            total_spikes += int(spikes.sum())
            phase[spikes] -= threshold
    return total_spikes


def pack_all_frames(images: np.ndarray) -> int:
    total_words = 0
    for image in images:
        total_words += len(pack_frame_words(image))
    return total_words


def median_timing(fn, repeats: int) -> tuple[float, object]:
    elapsed = []
    result = None
    for _ in range(repeats):
        t0 = time.perf_counter()
        result = fn()
        elapsed.append(time.perf_counter() - t0)
    return statistics.median(elapsed), result


def main() -> int:
    parser = argparse.ArgumentParser(description="Benchmark Python encoder baseline")
    parser.add_argument("--image-counts", nargs="+", type=int, default=[10, 100, 1000, 10000])
    parser.add_argument("--threshold", type=int, default=64)
    parser.add_argument("--timesteps", type=int, default=1)
    parser.add_argument("--repeats", type=int, default=7)
    parser.add_argument("--out-dir", default=str(OUT_DIR))
    args = parser.parse_args()

    images_all = read_idx_images(RAW_DIR / "t10k-images-idx3-ubyte")
    out_dir = Path(args.out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)

    results = []
    for requested in args.image_counts:
        n_images = min(int(requested), len(images_all))
        images = images_all[:n_images]

                                                                                    
        pack_all_frames(images[: min(n_images, 10)])
        encode_numpy(images[: min(n_images, 10)], args.threshold, args.timesteps)

        pack_s, frame_words = median_timing(lambda: pack_all_frames(images), args.repeats)
        numpy_s, numpy_spikes = median_timing(
            lambda: encode_numpy(images, args.threshold, args.timesteps), args.repeats
        )
        scalar_s, scalar_spikes = median_timing(
            lambda: encode_scalar(images, args.threshold, args.timesteps), max(1, min(args.repeats, 3))
        )

        if scalar_spikes != numpy_spikes:
            raise RuntimeError(f"Scalar/NumPy spike mismatch for {n_images}: {scalar_spikes} vs {numpy_spikes}")

        total_s = pack_s + numpy_s
        result = {
            "images": n_images,
            "threshold": int(args.threshold),
            "timesteps": int(args.timesteps),
            "frame_words": int(frame_words),
            "avg_frame_words_per_image": float(frame_words / n_images),
            "encoder_spikes": int(numpy_spikes),
            "avg_encoder_spikes_per_image": float(numpy_spikes / n_images),
            "pack_seconds_median": float(pack_s),
            "numpy_encode_seconds_median": float(numpy_s),
            "software_total_seconds_median": float(total_s),
            "scalar_encode_seconds_median": float(scalar_s),
            "pack_us_per_image": float(pack_s / n_images * 1e6),
            "numpy_encode_us_per_image": float(numpy_s / n_images * 1e6),
            "software_total_us_per_image": float(total_s / n_images * 1e6),
            "scalar_encode_us_per_image": float(scalar_s / n_images * 1e6),
            "numpy_throughput_images_per_s": float(n_images / numpy_s),
            "software_total_throughput_images_per_s": float(n_images / total_s),
            "scalar_throughput_images_per_s": float(n_images / scalar_s),
        }
        results.append(result)

    summary = {
        "benchmark": "Python software baseline for HLS raw-frame delta-sigma encoder",
        "note": "This is an encoder-stage software baseline, not the final MNIST classifier baseline.",
        "method": "Median wall-clock timing over repeated runs; NumPy result is the practical software baseline; scalar loop is included as a direct algorithmic reference.",
        "results": results,
    }

    json_path = out_dir / "python_encoder_baseline_results.json"
    md_path = out_dir / "python_encoder_baseline_results.md"
    csv_path = out_dir / "python_encoder_baseline_results.csv"
    json_path.write_text(json.dumps(summary, indent=2), encoding="utf-8")

    lines = [
        "# Python Encoder Software Baseline",
        "",
        "This benchmark measures the software-side equivalent of the raw-frame delta-sigma encoder. It is separate from the final RTL MNIST classifier accuracy benchmark.",
        "",
        "| Images | Frame words/img | Encoder spikes/img | NumPy encode us/img | Pack+NumPy us/img | NumPy throughput img/s | Pack+NumPy throughput img/s | Scalar encode us/img |",
        "|---:|---:|---:|---:|---:|---:|---:|---:|",
    ]
    for r in results:
        lines.append(
            f"| {r['images']} | {r['avg_frame_words_per_image']:.1f} | "
            f"{r['avg_encoder_spikes_per_image']:.2f} | {r['numpy_encode_us_per_image']:.3f} | "
            f"{r['software_total_us_per_image']:.3f} | {r['numpy_throughput_images_per_s']:.1f} | "
            f"{r['software_total_throughput_images_per_s']:.1f} | {r['scalar_encode_us_per_image']:.3f} |"
        )
    lines.extend(
        [
            "",
            "## Interpretation",
            "",
            "- The NumPy encoder is the practical software baseline because it uses vectorized array operations.",
            "- The scalar loop is included only to show the direct channel-by-channel algorithmic equivalent of the HLS loop.",
            "- These timings are CPU/software wall-clock measurements, so they should not be mixed with HLS cycle latency as if they were the same unit.",
        ]
    )
    md_path.write_text("\n".join(lines) + "\n", encoding="utf-8")

    with csv_path.open("w", encoding="utf-8") as f:
        f.write(
            "images,frame_words,avg_encoder_spikes_per_image,pack_us_per_image,"
            "numpy_encode_us_per_image,software_total_us_per_image,"
            "numpy_throughput_images_per_s,software_total_throughput_images_per_s,"
            "scalar_encode_us_per_image,scalar_throughput_images_per_s\n"
        )
        for r in results:
            f.write(
                f"{r['images']},{r['frame_words']},{r['avg_encoder_spikes_per_image']:.6f},"
                f"{r['pack_us_per_image']:.6f},{r['numpy_encode_us_per_image']:.6f},"
                f"{r['software_total_us_per_image']:.6f},{r['numpy_throughput_images_per_s']:.6f},"
                f"{r['software_total_throughput_images_per_s']:.6f},"
                f"{r['scalar_encode_us_per_image']:.6f},{r['scalar_throughput_images_per_s']:.6f}\n"
            )

    print(f"Wrote {md_path}")
    print(f"Wrote {json_path}")
    print(f"Wrote {csv_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
