# HLS Encoder Loop-Unroll and Array-Partition Sweep

## Scope

This experiment measures the HLS raw-frame encoder loop in `snn_top_hls.cpp`. It is a hardware-synthesis micro-benchmark for the encoder stage only. The final 87.86% boardless MNIST classifier benchmark uses precomputed TTFS output-neuron events, so it does not automatically inherit this encoder-stage speedup.

## Variants

| Variant | Unroll | Phase accumulator partition | Frame pixel partition | Meaning |
|---|---:|---:|---:|---|
| baseline | 1 | 2 | 1 | Baseline encoder: pipelined loop, existing phase accumulator partition factor 2. |
| unroll2 | 2 | 2 | 1 | Encoder loop unroll factor 2, no new frame-array partition. |
| unroll4 | 4 | 2 | 1 | Encoder loop unroll factor 4, no new frame-array partition. |
| unroll2_partition | 2 | 2 | 2 | Unroll factor 2 with matching cyclic frame-array partition factor 2. |
| unroll4_partition | 4 | 4 | 4 | Unroll factor 4 with cyclic phase/frame partition factor 4. |

## Main Results

| Variant | Latency (cycles) | II | Trip count | Throughput @100MHz (images/s) | Speedup | LUT | FF | BRAM_18K | DSP |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| baseline | 2358 | 3 | 784 | 42408.8 | 1.00x | 9441 | 3599 | 69 | 5 |
| unroll2 | 789 | 2 | 392 | 126742.7 | 2.99x | 9690 | 3719 | 69 | 5 |
| unroll4 | 984 | 5 | 196 | 101626.0 | 2.40x | 10347 | 4002 | 69 | 5 |
| unroll2_partition | 789 | 2 | 392 | 126742.7 | 2.99x | 9690 | 3719 | 69 | 5 |
| unroll4_partition | 789 | 4 | 196 | 126742.7 | 2.99x | 10448 | 3925 | 71 | 5 |

## Resource-Efficiency Comparison

| Variant | Speedup | LUT delta | FF delta | BRAM delta | Speedup gain / 100 LUT added | Speedup gain / 100 FF added | Speedup gain / BRAM added |
|---|---:|---:|---:|---:|---:|---:|---:|
| baseline | 1.00x | 0 | 0 | 0 | n/a | n/a | n/a |
| unroll2 | 2.99x | 249 | 120 | 0 | 0.799 | 1.657 | n/a |
| unroll4 | 2.40x | 906 | 403 | 0 | 0.154 | 0.346 | n/a |
| unroll2_partition | 2.99x | 249 | 120 | 0 | 0.799 | 1.657 | n/a |
| unroll4_partition | 2.99x | 1007 | 326 | 2 | 0.197 | 0.610 | 0.994 |

## Python Encoder Software Baseline

This section records a software-side encoder baseline for thesis comparison. It uses the same raw MNIST frame shape and the same one-timestep delta-sigma threshold used by the HLS encoder benchmark: 784 input pixels, 196 packed 32-bit frame words per image, threshold 64, zero decay, and one encoder timestep. This is not the HLS baseline and should not be mixed with FPGA cycle counts as the same measurement type; it is CPU/software wall-clock timing.

| Images | Frame words/image | Encoder spikes/image | NumPy encode latency (us/image) | Pack + NumPy latency (us/image) | NumPy throughput (images/s) | Pack + NumPy throughput (images/s) | Scalar loop latency (us/image) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 10 | 196.0 | 215.30 | 32.270 | 375.070 | 30988.5 | 2666.2 | 403.440 |
| 100 | 196.0 | 276.54 | 28.021 | 358.728 | 35687.5 | 2787.6 | 450.327 |
| 1000 | 196.0 | 285.57 | 38.611 | 509.827 | 25899.2 | 1961.5 | 488.819 |
| 10000 | 196.0 | 294.21 | 35.778 | 378.080 | 27950.0 | 2644.9 | 439.801 |

For the 10,000-image timing, the practical NumPy encoder alone reaches about 27,950 images/s, while frame packing plus NumPy encoding reaches about 2,645 images/s. The scalar loop is slower because it follows the channel-by-channel structure more literally. The HLS baseline and optimized HLS variants above are still the hardware measurements; this table is a software reference point.

## Best Result

- Highest encoder speedup: `unroll2` at 2.99x (789 cycles).
- Best LUT efficiency: `unroll2` with 0.799 speedup-gain per 100 added LUTs.
- `unroll2` and `unroll2_partition` tie in latency/resource use, so adding frame-array partition at factor 2 does not improve this design beyond the existing phase-accumulator partition.
- `unroll4_partition` recovers the same 2.99x latency speedup as `unroll2`, but it uses more LUTs and two more BRAM_18K blocks, so it is less resource-efficient.

## Interpretation Notes

- Loop unrolling duplicates encoder-loop hardware so multiple input channels can be considered in parallel.
- Array partitioning increases parallel memory access. Without enough memory ports, a larger unroll factor may not translate into proportional speedup.
- The baseline already contains a cyclic partition on `encoder_phase_acc`; the partition variants add or increase encoder-specific partitioning so the memory structure better matches the selected unroll factor.
- Resource efficiency is reported as speedup gain per added LUT/FF/BRAM relative to the baseline. Higher is better, but only within this encoder micro-benchmark.
