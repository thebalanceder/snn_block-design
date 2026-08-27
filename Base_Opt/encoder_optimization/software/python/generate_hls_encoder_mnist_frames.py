#!/usr/bin/env python3









from __future__ import annotations

import argparse
import json
import struct
from pathlib import Path

import numpy as np


ROOT = Path(__file__).resolve().parents[2]
RAW_DIR = ROOT / "software/python/data/MNIST/raw"
OUT_DIR = ROOT / "hardware/hdl/tb/data"


def read_idx_images(path: Path) -> np.ndarray:
    with path.open("rb") as f:
        magic, n_images, rows, cols = struct.unpack(">IIII", f.read(16))
        if magic != 2051:
            raise ValueError(f"Bad IDX image magic {magic} in {path}")
        data = np.frombuffer(f.read(), dtype=np.uint8)
    return data.reshape(n_images, rows, cols)


def read_idx_labels(path: Path) -> np.ndarray:
    with path.open("rb") as f:
        magic, n_labels = struct.unpack(">II", f.read(8))
        if magic != 2049:
            raise ValueError(f"Bad IDX label magic {magic} in {path}")
        data = np.frombuffer(f.read(), dtype=np.uint8)
    if len(data) != n_labels:
        raise ValueError(f"Expected {n_labels} labels, got {len(data)}")
    return data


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


def main() -> int:
    parser = argparse.ArgumentParser(description="Generate HLS encoder MNIST frame stimulus")
    parser.add_argument("--images", type=int, default=10)
    parser.add_argument("--out-dir", default=str(OUT_DIR))
    args = parser.parse_args()

    images = read_idx_images(RAW_DIR / "t10k-images-idx3-ubyte")
    labels = read_idx_labels(RAW_DIR / "t10k-labels-idx1-ubyte")
    n_images = min(int(args.images), len(labels))

    out_dir = Path(args.out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    frame_path = out_dir / f"hls_encoder_mnist_frames_{n_images}.mem"
    label_path = out_dir / f"hls_encoder_mnist_labels_{n_images}.mem"
    summary_path = out_dir / f"hls_encoder_mnist_frames_{n_images}.json"

    total_active_64 = 0
    total_active_96 = 0
    total_words = 0

    with frame_path.open("w", encoding="utf-8") as frame_f, label_path.open("w", encoding="utf-8") as label_f:
        for img_idx in range(n_images):
            image = images[img_idx]
            label_f.write(f"{int(labels[img_idx])}\n")
            words = pack_frame_words(image)
            for word in words:
                frame_f.write(f"{word:08x}\n")
            total_words += len(words)
            flat = image.reshape(-1)
            total_active_64 += int((flat >= 64).sum())
            total_active_96 += int((flat >= 96).sum())

    summary = {
        "images": n_images,
        "frame_words_per_image": 196,
        "total_frame_words": total_words,
        "frame_file": str(frame_path),
        "label_file": str(label_path),
        "avg_pixels_ge_64": total_active_64 / n_images,
        "avg_pixels_ge_96": total_active_96 / n_images,
        "purpose": "raw MNIST frame stimulus for HLS encoder RTL benchmarking",
    }
    summary_path.write_text(json.dumps(summary, indent=2), encoding="utf-8")

    print(f"Wrote {n_images} raw MNIST frames")
    print(f"Frame words: {total_words} ({196} per image)")
    print(f"Frames: {frame_path}")
    print(f"Labels: {label_path}")
    print(f"Summary: {summary_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
