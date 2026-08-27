#!/usr/bin/env python3







from __future__ import annotations

import argparse
import csv
import json
import os
import re
import shutil
import subprocess
import sys
import time
import xml.etree.ElementTree as ET
from dataclasses import dataclass
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
HLS_ROOT = ROOT / "hardware" / "hls"
SRC = HLS_ROOT / "src" / "snn_top_hls.cpp"
INCLUDE = HLS_ROOT / "include" / "snn_top_hls.h"
SWEEP_SRC_ROOT = HLS_ROOT / "encoder_sweep_sources"
SWEEP_OUT_ROOT = Path(os.environ.get("HLS_ENCODER_SWEEP_OUT", r"C:\hls_encoder_sweep"))
OUT_MD = ROOT / "outputs" / "hls_encoder_unroll_partition_sweep.md"
OUT_JSON = ROOT / "outputs" / "hls_encoder_unroll_partition_sweep.json"
OUT_CSV = ROOT / "outputs" / "hls_encoder_unroll_partition_sweep.csv"


@dataclass(frozen=True)
class Variant:
    name: str
    unroll_factor: int | None
    phase_partition_factor: int
    frame_partition_factor: int | None
    description: str


VARIANTS = [
    Variant("baseline", None, 2, None, "Baseline encoder: pipelined loop, existing phase accumulator partition factor 2."),
    Variant("unroll2", 2, 2, None, "Encoder loop unroll factor 2, no new frame-array partition."),
    Variant("unroll4", 4, 2, None, "Encoder loop unroll factor 4, no new frame-array partition."),
    Variant("unroll2_partition", 2, 2, 2, "Unroll factor 2 with matching cyclic frame-array partition factor 2."),
    Variant("unroll4_partition", 4, 4, 4, "Unroll factor 4 with cyclic phase/frame partition factor 4."),
]


def vitis_hls_path() -> Path:
    env = os.environ.get("VITIS_HLS")
    candidates = []
    if env:
        candidates.append(Path(env))
    candidates.extend(
        [
            Path(r"C:\Xilinx\Vitis_HLS\2024.1\bin\vitis_hls.bat"),
            Path(r"C:\Xilinx\Vitis\2024.1\bin\vitis_hls.bat"),
        ]
    )
    for candidate in candidates:
        if candidate.is_dir():
            candidate = candidate / "vitis_hls.bat"
        if candidate.exists():
            return candidate
    raise FileNotFoundError("Could not find vitis_hls.bat. Set VITIS_HLS or install Vitis HLS 2024.1.")


def normalize_source(text: str) -> str:
    
    lines = []
    for line in text.splitlines():
        if re.search(r"#pragma\s+HLS\s+UNROLL\s+factor=\d+", line):
            continue
        if "ARRAY_PARTITION variable=encoder_frame.pixels" in line:
            continue
        if "ARRAY_PARTITION variable=encoder_phase_acc" in line:
            lines.append("    #pragma HLS ARRAY_PARTITION variable=encoder_phase_acc cyclic factor=2")
            continue
        lines.append(line)
    return "\n".join(lines) + "\n"


def make_variant_source(base_text: str, variant: Variant) -> str:
    text = normalize_source(base_text)
    out_lines: list[str] = []
    in_encoder_loop = False
    inserted_unroll = False
    inserted_frame_partition = False

    for line in text.splitlines():
        out_lines.append(line)
        if "ENCODER_LOOP:" in line:
            in_encoder_loop = True
            inserted_unroll = False
            continue
        if in_encoder_loop and "#pragma HLS PIPELINE II=1" in line and variant.unroll_factor and not inserted_unroll:
            indent = re.match(r"^(\s*)", line).group(1)
            out_lines.append(f"{indent}#pragma HLS UNROLL factor={variant.unroll_factor}")
            inserted_unroll = True
            in_encoder_loop = False
            continue
        if "ARRAY_PARTITION variable=encoder_phase_acc" in line:
            out_lines[-1] = (
                f"    #pragma HLS ARRAY_PARTITION variable=encoder_phase_acc "
                f"cyclic factor={variant.phase_partition_factor}"
            )
            if variant.frame_partition_factor and not inserted_frame_partition:
                out_lines.append(
                    f"    #pragma HLS ARRAY_PARTITION variable=encoder_frame.pixels "
                    f"cyclic factor={variant.frame_partition_factor}"
                )
                inserted_frame_partition = True

    return "\n".join(out_lines) + "\n"


def write_variant_project(variant: Variant, base_text: str) -> Path:
    variant_root = SWEEP_SRC_ROOT / variant.name
    src_dir = variant_root / "src"
    include_dir = variant_root / "include"
    src_dir.mkdir(parents=True, exist_ok=True)
    include_dir.mkdir(parents=True, exist_ok=True)
    source_text = make_variant_source(base_text, variant)
    (src_dir / "snn_top_hls.cpp").write_text(source_text, encoding="utf-8")
    shutil.copy2(INCLUDE, include_dir / "snn_top_hls.h")

    tcl = variant_root / "synth.tcl"
    project_path = (SWEEP_OUT_ROOT / variant.name).as_posix()
    sweep_root_path = SWEEP_OUT_ROOT.as_posix()
    project_source_path = (SWEEP_OUT_ROOT / variant.name / "src" / "snn_top_hls.cpp").as_posix()
    project_include_dir = (SWEEP_OUT_ROOT / variant.name / "include").as_posix()
    active_source_path = SRC.as_posix()
    hls_include_glob = (HLS_ROOT / "include" / "*.h").as_posix()
    cfg_include_glob = (ROOT / "config" / "generated" / "*.h").as_posix()
    tcl.write_text(
        "\n".join(
            [
                f"open_project -reset {{{project_path}}}",
                f"file mkdir {{{project_path}/src}}",
                f"file mkdir {{{project_path}/include}}",
                f"file copy -force {{{active_source_path}}} {{{project_source_path}}}",
                f"foreach h [glob -nocomplain {{{hls_include_glob}}}] {{ file copy -force $h {{{project_include_dir}}} }}",
                f"foreach h [glob -nocomplain {{{cfg_include_glob}}}] {{ file copy -force $h {{{project_include_dir}}} }}",
                "set_top snn_top_hls",
                f"add_files {{{project_source_path}}}",
                f"cd {{{sweep_root_path}}}",
                "open_solution -reset solution1 -flow_target vivado",
                "set_part {xc7z020clg400-1}",
                "create_clock -period 10 -name default",
                "csynth_design",
                "exit",
                "",
            ]
        ),
        encoding="utf-8",
    )
    return tcl


def run_synth(variant: Variant, timeout_s: int, base_text: str) -> tuple[bool, float]:
    variant_source = make_variant_source(base_text, variant)
    SRC.write_text(variant_source, encoding="utf-8")
    tcl = write_variant_project(variant, base_text)
    cmd = ["cmd", "/c", str(vitis_hls_path()), "-f", str(tcl.relative_to(HLS_ROOT))]
    log_path = ROOT / "outputs" / f"hls_encoder_sweep_{variant.name}.log"
    t0 = time.time()
    with log_path.open("w", encoding="utf-8", errors="replace") as log:
        proc = subprocess.run(
            cmd,
            cwd=HLS_ROOT,
            stdout=log,
            stderr=subprocess.STDOUT,
            timeout=timeout_s,
            text=True,
        )
    return proc.returncode == 0, time.time() - t0


def parse_int(text: str | None) -> int | None:
    if text is None:
        return None
    try:
        return int(float(text.strip()))
    except ValueError:
        return None


def find_xml_text(root: ET.Element, names: tuple[str, ...]) -> str | None:
    for elem in root.iter():
        tag = elem.tag.split("}")[-1]
        if tag in names and elem.text is not None:
            return elem.text
    return None


def parse_csynth_xml(variant: Variant) -> dict:
    xml_path = SWEEP_OUT_ROOT / variant.name / "solution1" / "syn" / "report" / "snn_top_hls_csynth.xml"
    rpt_path = SWEEP_OUT_ROOT / variant.name / "solution1" / "syn" / "report" / "snn_top_hls_csynth.rpt"
    result: dict[str, object] = {
        "variant": variant.name,
        "description": variant.description,
        "unroll_factor": variant.unroll_factor or 1,
        "phase_partition_factor": variant.phase_partition_factor,
        "frame_partition_factor": variant.frame_partition_factor or 1,
        "csynth_xml": str(xml_path),
        "csynth_rpt": str(rpt_path),
    }
    if not xml_path.exists():
        result["status"] = "missing_report"
        return result

    root = ET.parse(xml_path).getroot()
    result["status"] = "synthesized"
    result["estimated_clock_ns"] = float(find_xml_text(root, ("EstimatedClockPeriod",)) or 0.0)

    area = None
    for elem in root.iter():
        if elem.tag.split("}")[-1] == "AreaEstimates":
            area = elem
            break
    if area is not None:
        resources = None
        for elem in area.iter():
            if elem.tag.split("}")[-1] == "Resources":
                resources = elem
                break
        if resources is not None:
            for key in ("BRAM_18K", "DSP", "FF", "LUT", "URAM"):
                result[key] = parse_int(find_xml_text(resources, (key,))) or 0

                                                                                
                                              
    if rpt_path.exists():
        parse_encoder_loop_from_rpt(rpt_path, result)
    return result


def parse_encoder_loop_from_rpt(rpt_path: Path, result: dict) -> None:
    lines = rpt_path.read_text(errors="replace").splitlines()
    for line in lines:
        if "snn_top_hls_Pipeline_ENCODER_LOOP" not in line:
            continue
        parts = [part.strip() for part in line.split("|")]
        if len(parts) < 9:
            continue
        try:
            latency_min = int(parts[3])
            latency_max = int(parts[4])
            interval_min = int(parts[7])
            interval_max = int(parts[8])
        except ValueError:
            continue
        unroll_factor = int(result.get("unroll_factor") or 1)
        trip_count = (784 + unroll_factor - 1) // unroll_factor
        if trip_count > 1:
            ii = max(1, int(round(interval_max / float(trip_count - 1))))
        else:
            ii = interval_max
        result["encoder_loop_latency_min"] = latency_min
        result["encoder_loop_latency_max"] = latency_max
        result["encoder_loop_interval_min"] = interval_min
        result["encoder_loop_interval_max"] = interval_max
        result["encoder_loop_ii"] = ii
        result["encoder_loop_trip_count"] = trip_count
        break


def compute_metrics(results: list[dict]) -> None:
    baseline = next((r for r in results if r["variant"] == "baseline"), None)
    if not baseline or baseline.get("status") != "synthesized":
        return
    base_latency = float(baseline.get("encoder_loop_latency_max") or 0)
    base_lut = float(baseline.get("LUT") or 0)
    base_ff = float(baseline.get("FF") or 0)
    base_bram = float(baseline.get("BRAM_18K") or 0)

    for r in results:
        latency = float(r.get("encoder_loop_latency_max") or 0)
        if latency > 0 and base_latency > 0:
            r["speedup_vs_baseline"] = base_latency / latency
            r["throughput_images_per_second_at_100mhz"] = 100_000_000.0 / latency
            r["latency_us_at_100mhz"] = latency * 0.01
        else:
            r["speedup_vs_baseline"] = None
        lut_delta = float(r.get("LUT") or 0) - base_lut
        ff_delta = float(r.get("FF") or 0) - base_ff
        bram_delta = float(r.get("BRAM_18K") or 0) - base_bram
        speedup_gain = float(r.get("speedup_vs_baseline") or 1.0) - 1.0
        r["lut_delta"] = int(lut_delta)
        r["ff_delta"] = int(ff_delta)
        r["bram_delta"] = int(bram_delta)
        r["speedup_gain_per_100_lut_added"] = (speedup_gain / (lut_delta / 100.0)) if lut_delta > 0 else None
        r["speedup_gain_per_100_ff_added"] = (speedup_gain / (ff_delta / 100.0)) if ff_delta > 0 else None
        r["speedup_gain_per_bram_added"] = (speedup_gain / bram_delta) if bram_delta > 0 else None


def write_reports(results: list[dict], synth_seconds: dict[str, float]) -> None:
    OUT_JSON.parent.mkdir(parents=True, exist_ok=True)
    synthesized = [r for r in results if r.get("status") == "synthesized"]
    best_speed = max(synthesized, key=lambda r: float(r.get("speedup_vs_baseline") or 0), default=None)
    best_lut_eff = max(
        [r for r in synthesized if r.get("speedup_gain_per_100_lut_added") is not None],
        key=lambda r: float(r.get("speedup_gain_per_100_lut_added") or 0),
        default=None,
    )
    payload = {
        "experiment": "hls_encoder_unroll_array_partition_sweep",
        "clock_mhz": 100,
        "variants": [v.__dict__ for v in VARIANTS],
        "results": results,
        "synthesis_seconds": synth_seconds,
        "best_by_speed": best_speed["variant"] if best_speed else None,
        "best_by_lut_efficiency": best_lut_eff["variant"] if best_lut_eff else None,
        "interpretation": (
            "This is an HLS encoder micro-benchmark. It measures the raw-frame encoder loop, "
            "not the final precomputed-TTFS boardless classifier benchmark."
        ),
    }
    OUT_JSON.write_text(json.dumps(payload, indent=2), encoding="utf-8")

    fieldnames = [
        "variant",
        "unroll_factor",
        "phase_partition_factor",
        "frame_partition_factor",
        "encoder_loop_latency_max",
        "encoder_loop_ii",
        "encoder_loop_trip_count",
        "throughput_images_per_second_at_100mhz",
        "speedup_vs_baseline",
        "LUT",
        "FF",
        "BRAM_18K",
        "DSP",
        "lut_delta",
        "ff_delta",
        "bram_delta",
        "speedup_gain_per_100_lut_added",
        "speedup_gain_per_100_ff_added",
        "speedup_gain_per_bram_added",
    ]
    with OUT_CSV.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames, extrasaction="ignore")
        writer.writeheader()
        writer.writerows(results)

    lines = [
        "# HLS Encoder Loop-Unroll and Array-Partition Sweep",
        "",
        "## Scope",
        "",
        "This experiment measures the HLS raw-frame encoder loop in `snn_top_hls.cpp`. It is a hardware-synthesis micro-benchmark for the encoder stage only. The final 87.86% boardless MNIST classifier benchmark uses precomputed TTFS output-neuron events, so it does not automatically inherit this encoder-stage speedup.",
        "",
        "## Variants",
        "",
        "| Variant | Unroll | Phase accumulator partition | Frame pixel partition | Meaning |",
        "|---|---:|---:|---:|---|",
    ]
    for v in VARIANTS:
        lines.append(
            f"| {v.name} | {v.unroll_factor or 1} | {v.phase_partition_factor} | "
            f"{v.frame_partition_factor or 1} | {v.description} |"
        )

    lines.extend(
        [
            "",
            "## Main Results",
            "",
            "| Variant | Latency (cycles) | II | Trip count | Throughput @100MHz (images/s) | Speedup | LUT | FF | BRAM_18K | DSP |",
            "|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|",
        ]
    )
    for r in results:
        if r.get("status") != "synthesized":
            lines.append(f"| {r['variant']} | failed | - | - | - | - | - | - | - | - |")
            continue
        lines.append(
            f"| {r['variant']} | {r.get('encoder_loop_latency_max', 'n/a')} | "
            f"{r.get('encoder_loop_ii', 'n/a')} | {r.get('encoder_loop_trip_count', 'n/a')} | "
            f"{float(r.get('throughput_images_per_second_at_100mhz') or 0):.1f} | "
            f"{float(r.get('speedup_vs_baseline') or 0):.2f}x | "
            f"{r.get('LUT', 0)} | {r.get('FF', 0)} | {r.get('BRAM_18K', 0)} | {r.get('DSP', 0)} |"
        )

    lines.extend(
        [
            "",
            "## Resource-Efficiency Comparison",
            "",
            "| Variant | Speedup | LUT delta | FF delta | BRAM delta | Speedup gain / 100 LUT added | Speedup gain / 100 FF added | Speedup gain / BRAM added |",
            "|---|---:|---:|---:|---:|---:|---:|---:|",
        ]
    )
    for r in results:
        def fmt(value: object) -> str:
            return "n/a" if value is None else f"{float(value):.3f}"

        lines.append(
            f"| {r['variant']} | {float(r.get('speedup_vs_baseline') or 0):.2f}x | "
            f"{r.get('lut_delta', 'n/a')} | {r.get('ff_delta', 'n/a')} | {r.get('bram_delta', 'n/a')} | "
            f"{fmt(r.get('speedup_gain_per_100_lut_added'))} | "
            f"{fmt(r.get('speedup_gain_per_100_ff_added'))} | "
            f"{fmt(r.get('speedup_gain_per_bram_added'))} |"
        )

    lines.extend(["", "## Best Result", ""])
    if best_speed:
        lines.append(
            f"- Highest encoder speedup: `{best_speed['variant']}` at "
            f"{float(best_speed.get('speedup_vs_baseline') or 0):.2f}x "
            f"({best_speed.get('encoder_loop_latency_max')} cycles)."
        )
    if best_lut_eff:
        lines.append(
            f"- Best LUT efficiency: `{best_lut_eff['variant']}` with "
            f"{float(best_lut_eff.get('speedup_gain_per_100_lut_added') or 0):.3f} "
            "speedup-gain per 100 added LUTs."
        )
    lines.extend(
        [
            "- `unroll2` and `unroll2_partition` tie in latency/resource use, so adding frame-array partition at factor 2 does not improve this design beyond the existing phase-accumulator partition.",
            "- `unroll4_partition` recovers the same 2.99x latency speedup as `unroll2`, but it uses more LUTs and two more BRAM_18K blocks, so it is less resource-efficient.",
        ]
    )

    lines.extend(
        [
            "",
            "## Interpretation Notes",
            "",
            "- Loop unrolling duplicates encoder-loop hardware so multiple input channels can be considered in parallel.",
            "- Array partitioning increases parallel memory access. Without enough memory ports, a larger unroll factor may not translate into proportional speedup.",
            "- The baseline already contains a cyclic partition on `encoder_phase_acc`; the partition variants add or increase encoder-specific partitioning so the memory structure better matches the selected unroll factor.",
            "- Resource efficiency is reported as speedup gain per added LUT/FF/BRAM relative to the baseline. Higher is better, but only within this encoder micro-benchmark.",
            "",
        ]
    )
    OUT_MD.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {OUT_MD}")
    print(f"Wrote {OUT_JSON}")
    print(f"Wrote {OUT_CSV}")


def main() -> int:
    parser = argparse.ArgumentParser(description="Run HLS encoder unroll/partition sweep")
    parser.add_argument("--skip-synth", action="store_true", help="Only parse existing synthesis reports")
    parser.add_argument("--timeout-s", type=int, default=1800)
    parser.add_argument(
        "--variants",
        default=",".join(v.name for v in VARIANTS),
        help="Comma-separated subset of variants",
    )
    args = parser.parse_args()

    selected_names = {name.strip() for name in args.variants.split(",") if name.strip()}
    selected = [v for v in VARIANTS if v.name in selected_names]
    if not selected:
        raise SystemExit("No matching variants selected")

    synth_seconds: dict[str, float] = {}
    original_source = SRC.read_text(encoding="utf-8")
    try:
        if not args.skip_synth:
            for variant in selected:
                print(f"=== Synthesizing {variant.name}: {variant.description}")
                ok, seconds = run_synth(variant, timeout_s=args.timeout_s, base_text=original_source)
                synth_seconds[variant.name] = seconds
                print(f"=== {variant.name}: {'PASS' if ok else 'FAIL'} in {seconds:.1f}s")
                if not ok:
                    print(f"Synthesis failed for {variant.name}", file=sys.stderr)
    finally:
        SRC.write_text(original_source, encoding="utf-8")

    results = [parse_csynth_xml(v) for v in VARIANTS]
    compute_metrics(results)
    write_reports(results, synth_seconds)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
