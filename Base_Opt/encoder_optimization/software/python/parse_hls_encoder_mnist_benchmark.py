#!/usr/bin/env python3


from __future__ import annotations

import json
import re
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
SIM_ROOT = ROOT / "hardware/sim_work_hls_encoder_mnist"
OUT_MD = ROOT / "outputs/hls_encoder_mnist_benchmark.md"
OUT_JSON = ROOT / "outputs/hls_encoder_mnist_benchmark.json"


SUMMARY_RE = re.compile(
    r"ENC_SUMMARY images=(?P<images>\d+) time_steps=(?P<time_steps>\d+) "
    r"total_cycles=(?P<total_cycles>\d+) avg_cycles_x100=(?P<avg_cycles_x100>\d+) "
    r"min_cycles=(?P<min_cycles>\d+) max_cycles=(?P<max_cycles>\d+) "
    r"total_frame_accept_cycles=(?P<total_frame_accept_cycles>\d+) "
    r"avg_frame_accept_x100=(?P<avg_frame_accept_x100>\d+) "
    r"total_valid_cycles=(?P<total_valid_cycles>\d+) total_unique_spikes=(?P<total_unique_spikes>\d+) "
    r"avg_unique_spikes_x100=(?P<avg_unique_spikes_x100>\d+) fail_count=(?P<fail_count>\d+)"
)


def parse_log(name: str) -> dict:
    log_path = SIM_ROOT / name / "xsim.log"
    if not log_path.exists():
        return {"target": name, "status": "missing", "log": str(log_path)}

    text = log_path.read_text(errors="replace")
    match = SUMMARY_RE.search(text)
    if not match:
        return {"target": name, "status": "no_summary", "log": str(log_path)}

    values = {k: int(v) for k, v in match.groupdict().items()}
    images = values["images"]
    avg_cycles = values["avg_cycles_x100"] / 100.0
    avg_frame_accept = values["avg_frame_accept_x100"] / 100.0
    avg_unique_spikes = values["avg_unique_spikes_x100"] / 100.0

    return {
        "target": name,
        "status": "pass" if "*** HLS ENCODER MNIST BENCHMARK COMPLETED ***" in text else "unknown",
        "log": str(log_path),
        **values,
        "avg_cycles": avg_cycles,
        "avg_frame_accept_cycles": avg_frame_accept,
        "avg_unique_spikes": avg_unique_spikes,
        "latency_us_at_100mhz": avg_cycles * 0.01,
        "throughput_images_per_second_at_100mhz": 100_000_000.0 / avg_cycles if avg_cycles else 0.0,
    }


def speedup(base: dict, opt: dict, key: str) -> float | None:
    if base.get("status") != "pass" or opt.get("status") != "pass":
        return None
    opt_value = float(opt.get(key, 0.0))
    if opt_value == 0.0:
        return None
    return float(base.get(key, 0.0)) / opt_value


def main() -> int:
    results = {
        "baseline10": parse_log("baseline10"),
        "unroll10": parse_log("unroll10"),
        "baseline100": parse_log("baseline100"),
        "unroll100": parse_log("unroll100"),
    }

    comparisons = {}
    for size in ("10", "100"):
        base = results[f"baseline{size}"]
        opt = results[f"unroll{size}"]
        if base.get("status") == "pass" and opt.get("status") == "pass":
            comparisons[f"mnist{size}"] = {
                "avg_cycle_speedup": speedup(base, opt, "avg_cycles"),
                "avg_frame_accept_speedup": speedup(base, opt, "avg_frame_accept_cycles"),
                "baseline_avg_cycles": base["avg_cycles"],
                "unroll_avg_cycles": opt["avg_cycles"],
                "baseline_avg_frame_accept_cycles": base["avg_frame_accept_cycles"],
                "unroll_avg_frame_accept_cycles": opt["avg_frame_accept_cycles"],
            }

    OUT_JSON.parent.mkdir(parents=True, exist_ok=True)
    OUT_JSON.write_text(json.dumps({"results": results, "comparisons": comparisons}, indent=2), encoding="utf-8")

    lines = [
        "# HLS Encoder MNIST Benchmark",
        "",
        "This benchmark feeds raw MNIST 28x28 frame words into the generated HLS `s_axis_data` encoder path. It is separate from the 87.86% boardless classifier benchmark, which uses host-generated TTFS output-neuron events and therefore bypasses this raw-frame encoder path.",
        "",
        "## Results",
        "",
        "| Target | Status | Images | Avg cycles/image | Avg frame-accept cycles/image | Avg encoder spikes/image | Latency at 100 MHz (us) | Throughput at 100 MHz (images/s) |",
        "|---|---:|---:|---:|---:|---:|---:|---:|",
    ]
    for name in ("baseline10", "unroll10", "baseline100", "unroll100"):
        r = results[name]
        if r.get("status") == "pass":
            lines.append(
                f"| {name} | {r['status']} | {r['images']} | {r['avg_cycles']:.2f} | "
                f"{r['avg_frame_accept_cycles']:.2f} | {r['avg_unique_spikes']:.2f} | "
                f"{r['latency_us_at_100mhz']:.2f} | {r['throughput_images_per_second_at_100mhz']:.1f} |"
            )
        else:
            lines.append(f"| {name} | {r.get('status')} | - | - | - | - | - | - |")

    lines.extend(["", "## Comparison", ""])
    if comparisons:
        lines.extend([
            "| Dataset | Avg total-cycle speedup | Avg frame-accept speedup |",
            "|---|---:|---:|",
        ])
        for name, c in comparisons.items():
            lines.append(
                f"| {name} | {c['avg_cycle_speedup']:.2f}x | {c['avg_frame_accept_speedup']:.2f}x |"
            )
    else:
        lines.append("No complete baseline/unroll pair was found.")

    lines.extend([
        "",
        "## Interpretation",
        "",
        "- The measurement is an HLS encoder-stage RTL/xsim benchmark, not a full classifier-accuracy benchmark.",
        "- The existing full MNIST classifier benchmark keeps the same 87.86% accuracy because it feeds precomputed TTFS events rather than raw image frames.",
        "- To make encoder unrolling affect end-to-end classification, a raw-pixel-to-output-weighted-spike mapping path would have to be part of the deployed hardware data path.",
        "",
    ])
    OUT_MD.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {OUT_MD}")
    print(f"Wrote {OUT_JSON}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
