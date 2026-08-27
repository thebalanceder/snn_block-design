









from __future__ import annotations

import argparse
import gzip
import struct
from pathlib import Path


REPO_ROOT = Path(__file__).resolve().parents[2]
MNIST_RAW = REPO_ROOT / "software" / "python" / "data" / "MNIST" / "raw"
OUT_DIR = REPO_ROOT / "hardware" / "hdl" / "tb" / "data"


def _open_idx(path: Path):
    if path.exists():
        return path.open("rb")
    gz_path = path.with_suffix(path.suffix + ".gz")
    if gz_path.exists():
        return gzip.open(gz_path, "rb")
    raise FileNotFoundError(f"Missing MNIST IDX file: {path} or {gz_path}")


def load_mnist_images(limit: int):
    image_path = MNIST_RAW / "t10k-images-idx3-ubyte"
    label_path = MNIST_RAW / "t10k-labels-idx1-ubyte"

    with _open_idx(image_path) as image_fh, _open_idx(label_path) as label_fh:
        magic, count, rows, cols = struct.unpack(">IIII", image_fh.read(16))
        label_magic, label_count = struct.unpack(">II", label_fh.read(8))
        if magic != 2051 or label_magic != 2049:
            raise ValueError("Unexpected MNIST IDX magic number")
        n = min(limit, count, label_count)
        images = []
        labels = []
        for _ in range(n):
            raw = image_fh.read(rows * cols)
            labels.append(label_fh.read(1)[0])
            images.append([raw[r * cols:(r + 1) * cols] for r in range(rows)])
    return images, labels


def downsample_14x14(image):
    pixels = []
    for by in range(14):
        for bx in range(14):
            total = 0
            for dy in range(2):
                for dx in range(2):
                    total += image[by * 2 + dy][bx * 2 + dx]
            pixels.append(total // 4)
    return pixels


def image_events(image_id: int, label: int, pixels, threshold: int, max_events: int, gap: int):
    active = [(idx, val) for idx, val in enumerate(pixels) if val >= threshold]
    active.sort(key=lambda item: (-item[1], item[0]))
    active = active[:max_events]
    base_cycle = image_id * gap
    for offset, (neuron_id, value) in enumerate(active):
                                                                             
                                                            
        yield base_cycle + offset, neuron_id, max(1, min(255, value)), image_id, label


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--images", type=int, default=10)
    parser.add_argument("--threshold", type=int, default=96)
    parser.add_argument("--max-events", type=int, default=24)
    parser.add_argument("--gap", type=int, default=64)
    parser.add_argument("--output", type=Path, default=OUT_DIR / "boardless_mnist14_spikes_10.mem")
    parser.add_argument("--labels-output", type=Path, default=OUT_DIR / "boardless_mnist14_labels_10.txt")
    args = parser.parse_args()

    images, labels = load_mnist_images(args.images)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.labels_output.parent.mkdir(parents=True, exist_ok=True)

    total_events = 0
    with args.output.open("w", encoding="ascii") as mem_fh, args.labels_output.open("w", encoding="ascii") as labels_fh:
        for image_id, (image, label) in enumerate(zip(images, labels)):
            labels_fh.write(f"{image_id} {label}\n")
            pixels = downsample_14x14(image)
            for event in image_events(image_id, label, pixels, args.threshold, args.max_events, args.gap):
                mem_fh.write("%d %d %d %d %d\n" % event)
                total_events += 1

    print(f"Wrote {total_events} events for {len(images)} images")
    print(f"Spike file: {args.output}")
    print(f"Labels:     {args.labels_output}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
