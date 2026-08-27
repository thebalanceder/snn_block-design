# HLS Encoder MNIST Benchmark

This benchmark feeds raw MNIST 28x28 frame words into the generated HLS `s_axis_data` encoder path. It is separate from the 87.86% boardless classifier benchmark, which uses host-generated TTFS output-neuron events and therefore bypasses this raw-frame encoder path.

## Results

| Target | Status | Images | Avg cycles/image | Avg frame-accept cycles/image | Avg encoder spikes/image | Latency at 100 MHz (us) | Throughput at 100 MHz (images/s) |
|---|---:|---:|---:|---:|---:|---:|---:|
| baseline10 | pass | 10 | 2641.00 | 202.00 | 1.90 | 26.41 | 37864.4 |
| unroll10 | pass | 10 | 1073.00 | 202.00 | 1.90 | 10.73 | 93196.6 |
| baseline100 | pass | 100 | 2641.00 | 202.00 | 1.75 | 26.41 | 37864.4 |
| unroll100 | pass | 100 | 1073.00 | 202.00 | 1.75 | 10.73 | 93196.6 |

## Comparison

| Dataset | Avg total-cycle speedup | Avg frame-accept speedup |
|---|---:|---:|
| mnist10 | 2.46x | 1.00x |
| mnist100 | 2.46x | 1.00x |

## Interpretation

- The measurement is an HLS encoder-stage RTL/xsim benchmark, not a full classifier-accuracy benchmark.
- The existing full MNIST classifier benchmark keeps the same 87.86% accuracy because it feeds precomputed TTFS events rather than raw image frames.
- To make encoder unrolling affect end-to-end classification, a raw-pixel-to-output-weighted-spike mapping path would have to be part of the deployed hardware data path.
