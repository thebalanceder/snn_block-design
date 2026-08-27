#!/usr/bin/env python3







from __future__ import annotations

import argparse
import json
import re
from pathlib import Path
from typing import Any


ROOT = Path(__file__).resolve().parents[2]


SUMMARY_RE = re.compile(
    r"images=(?P<images>\d+) events=(?P<events>\d+) "
    r"hls_to_rtl=(?P<hls_to_rtl>\d+) routed=(?P<routed>\d+) "
    r"rtl_output_spikes=(?P<rtl_output_spikes>\d+) host_spikes=(?P<host_spikes>\d+) "
    r"no_predictions=(?P<no_predictions>\d+)"
)
ACCURACY_RE = re.compile(
    r"correct=(?P<correct>\d+) total=(?P<total>\d+) "
    r"accuracy_percent=(?P<accuracy_percent>[0-9.]+) "
    r"expected_match=(?P<expected_match>\d+) "
    r"expected_match_percent=(?P<expected_match_percent>[0-9.]+)"
)
PERF_RE = re.compile(
    r"benchmark_cycles=(?P<benchmark_cycles>\d+) "
    r"throughput_images_per_s_at_100MHz=(?P<throughput_images_per_s_at_100MHz>[0-9.]+) "
    r"avg_input_spikes_per_image=(?P<avg_input_spikes_per_image>[0-9.]+) "
    r"avg_output_spikes_per_image=(?P<avg_output_spikes_per_image>[0-9.]+)"
)
CONF_RE = re.compile(r"\[RTL_CONFUSION\] row=(\d+) (.*)")
XSIM_TIME_RE = re.compile(r"elapsed = ([0-9:]+)")
IMAGE_RE = re.compile(r"\[RTL_IMAGE\].*latency_cycles=(?P<latency_cycles>-?\d+)")


def _to_number(value: str) -> int | float:
    return float(value) if "." in value else int(value)


def parse_log(log_path: Path) -> dict[str, Any]:
    text = log_path.read_text(encoding="utf-8", errors="replace")
    result: dict[str, Any] = {
        "target": log_path.parent.name,
        "log_file": str(log_path),
        "pass": "*** BOARDLESS RTL MNIST ACCURACY SIM COMPLETED ***" in text,
        "checks": {},
        "confusion_matrix": [],
    }

    for line in text.splitlines():
        if line.startswith("[PASS] "):
            result["checks"][line[len("[PASS] ") :]] = True
        elif line.startswith("[FAIL] "):
            result["checks"][line[len("[FAIL] ") :]] = False

        summary = SUMMARY_RE.search(line)
        if summary:
            result.update({k: _to_number(v) for k, v in summary.groupdict().items()})
            continue

        accuracy = ACCURACY_RE.search(line)
        if accuracy:
            result.update({k: _to_number(v) for k, v in accuracy.groupdict().items()})
            continue

        perf = PERF_RE.search(line)
        if perf:
            result.update({k: _to_number(v) for k, v in perf.groupdict().items()})
            continue

        conf = CONF_RE.search(line)
        if conf:
            row_values = [int(x) for x in conf.group(2).split()]
            result["confusion_matrix"].append(row_values)
            continue

        image = IMAGE_RE.search(line)
        if image:
            result.setdefault("_latency_cycles", []).append(int(image.group("latency_cycles")))
            continue

        elapsed = XSIM_TIME_RE.search(line)
        if elapsed:
            result["xsim_elapsed"] = elapsed.group(1)

    confusion = result.get("confusion_matrix", [])
    if confusion:
        per_class = []
        for row in confusion:
            row_total = sum(row)
            per_class.append((100.0 * row[len(per_class)] / row_total) if row_total else 0.0)
        result["per_class_accuracy_percent"] = per_class
    else:
        result["per_class_accuracy_percent"] = []

    images = int(result.get("images", 0) or 0)
    cycles = int(result.get("benchmark_cycles", 0) or 0)
    latencies = [v for v in result.pop("_latency_cycles", []) if v >= 0]
    if latencies:
        result["avg_latency_cycles_first_output"] = sum(latencies) / len(latencies)
        result["min_latency_cycles_first_output"] = min(latencies)
        result["max_latency_cycles_first_output"] = max(latencies)
        result["avg_latency_us_first_output_at_100MHz"] = result["avg_latency_cycles_first_output"] / 100.0
    else:
        result["avg_latency_cycles_first_output"] = None
    if images and cycles:
        result["avg_cycles_per_image_window"] = cycles / images
        result["avg_image_window_us_at_100MHz"] = (cycles / images) / 100.0

    return result


def format_matrix(matrix: list[list[int]]) -> str:
    return "\n".join("| " + " | ".join(str(v) for v in row) + " |" for row in matrix)


def write_markdown(results: list[dict[str, Any]], out_path: Path) -> None:
    lines: list[str] = []
    lines.append("# Boardless RTL/xsim MNIST Accuracy Results")
    lines.append("")
    lines.append(
        "This report measures RTL simulation accuracy using generated `snn_top_hls.v`, "
        "the existing RTL `spike_router`, and the existing RTL `lif_neuron_array`. "
        "The harness replaces only board-only pieces: PS, DMA/DDR movement, a physical FPGA board, "
        "and `design_1_wrapper`."
    )
    lines.append("")
    lines.append("## Summary")
    lines.append("")
    lines.append(
        "| Target | Images | Events | Accuracy | Expected-match | HLS->RTL | Routed | No predictions | Throughput @100MHz | xsim elapsed |"
    )
    lines.append("|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|")
    for item in results:
        lines.append(
            f"| {item['target']} | {item.get('images', 0)} | {item.get('events', 0)} | "
            f"{item.get('accuracy_percent', 0):.2f}% | {item.get('expected_match_percent', 0):.2f}% | "
            f"{item.get('hls_to_rtl', 0)} | {item.get('routed', 0)} | {item.get('no_predictions', 0)} | "
            f"{item.get('throughput_images_per_s_at_100MHz', 0):.2f} img/s | {item.get('xsim_elapsed', 'n/a')} |"
        )
    lines.append("")
    lines.append("## Full 10k RTL Result")
    lines.append("")
    full = next((item for item in results if item.get("images") == 10000), None)
    if full:
        lines.append(f"- Accuracy: {full['accuracy_percent']:.2f}% ({full['correct']}/{full['total']})")
        lines.append(f"- RTL matched the author-side expected TTFS decision: {full['expected_match_percent']:.2f}%")
        lines.append(f"- Input events: {full['events']}")
        lines.append(f"- HLS-to-RTL events: {full['hls_to_rtl']}")
        lines.append(f"- Routed events: {full['routed']}")
        lines.append(f"- RTL output spikes: {full['rtl_output_spikes']}")
        lines.append(f"- Average input spikes/image: {full['avg_input_spikes_per_image']:.2f}")
        lines.append(f"- Average output spikes/image: {full['avg_output_spikes_per_image']:.2f}")
        lines.append(f"- Benchmark cycles: {full['benchmark_cycles']}")
        lines.append(f"- Average first-output latency: {full['avg_latency_cycles_first_output']:.2f} cycles ({full['avg_latency_us_first_output_at_100MHz']:.3f} us at 100 MHz)")
        lines.append(f"- First-output latency range: {full['min_latency_cycles_first_output']} to {full['max_latency_cycles_first_output']} cycles")
        lines.append(f"- Throughput estimate at 100 MHz: {full['throughput_images_per_s_at_100MHz']:.2f} images/s")
        lines.append(f"- Average image window: {full.get('avg_cycles_per_image_window', 0):.2f} cycles")
        lines.append("")
        lines.append("### Confusion Matrix")
        lines.append("")
        lines.append("| true\\pred | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |")
        lines.append("|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|")
        for idx, row in enumerate(full["confusion_matrix"]):
            lines.append("| " + str(idx) + " | " + " | ".join(str(v) for v in row) + " |")
        lines.append("")
        lines.append("### Per-Class Accuracy")
        lines.append("")
        lines.append("| Class | Accuracy |")
        lines.append("|---|---:|")
        for idx, value in enumerate(full["per_class_accuracy_percent"]):
            lines.append(f"| {idx} | {value:.2f}% |")
    else:
        lines.append("Full 10k RTL run was not found in the parsed logs.")
    lines.append("")
    lines.append("## Reproduce")
    lines.append("")
    lines.append("```powershell")
    lines.append("python software/python/generate_author_rtl_mnist_accuracy_data.py --images 10000")
    lines.append("vivado -mode batch -source hardware/scripts/run_boardless_hls_rtl_xsim.tcl -tclargs rtlacc10000")
    lines.append("python software/python/parse_boardless_rtl_mnist_accuracy.py")
    lines.append("```")
    lines.append("")
    lines.append("## Limits")
    lines.append("")
    lines.append(
        "- This is RTL/xsim accuracy, not physical FPGA board timing or power measurement."
    )
    lines.append(
        "- The testbench uses the author's deployment-time TTFS decision semantics and boardless host stimulus; it does not add a new learning/classifier architecture."
    )
    lines.append(
        "- `design_1_wrapper`, PS, DMA, DDR, and board drivers are intentionally not simulated here."
    )
    out_path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description="Parse boardless RTL MNIST accuracy xsim logs")
    parser.add_argument("--sim-root", default="hardware/sim_work_boardless_hls_rtl")
    parser.add_argument("--out-json", default="outputs/rtl_mnist_xsim_accuracy_results.json")
    parser.add_argument("--out-md", default="outputs/rtl_mnist_xsim_accuracy_results.md")
    args = parser.parse_args()

    sim_root = ROOT / args.sim_root
    targets = ["rtlacc10", "rtlacc100", "rtlacc1000", "rtlacc10000"]
    results = []
    for target in targets:
        log_path = sim_root / target / "xsim.log"
        if log_path.exists():
            results.append(parse_log(log_path))

    if not results:
        raise SystemExit(f"No RTL accuracy logs found under {sim_root}")

    out_json = ROOT / args.out_json
    out_md = ROOT / args.out_md
    out_json.parent.mkdir(parents=True, exist_ok=True)
    out_json.write_text(json.dumps({"results": results}, indent=2), encoding="utf-8")
    write_markdown(results, out_md)

    full = next((item for item in results if item.get("images") == 10000), results[-1])
    print(f"Parsed {len(results)} RTL accuracy logs")
    print(f"Best/full parsed target: {full['target']} accuracy={full.get('accuracy_percent', 0):.2f}%")
    print(f"Wrote {out_json}")
    print(f"Wrote {out_md}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
