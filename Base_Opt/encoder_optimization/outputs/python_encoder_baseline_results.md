# Python Encoder Software Baseline

This benchmark measures the software-side equivalent of the raw-frame delta-sigma encoder. It is separate from the final RTL MNIST classifier accuracy benchmark.

| Images | Frame words/img | Encoder spikes/img | NumPy encode us/img | Pack+NumPy us/img | NumPy throughput img/s | Pack+NumPy throughput img/s | Scalar encode us/img |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 10 | 196.0 | 215.30 | 32.270 | 375.070 | 30988.5 | 2666.2 | 403.440 |
| 100 | 196.0 | 276.54 | 28.021 | 358.728 | 35687.5 | 2787.6 | 450.327 |
| 1000 | 196.0 | 285.57 | 38.611 | 509.827 | 25899.2 | 1961.5 | 488.819 |
| 10000 | 196.0 | 294.21 | 35.778 | 378.080 | 27950.0 | 2644.9 | 439.801 |

## Interpretation

- The NumPy encoder is the practical software baseline because it uses vectorized array operations.
- The scalar loop is included only to show the direct channel-by-channel algorithmic equivalent of the HLS loop.
- These timings are CPU/software wall-clock measurements, so they should not be mixed with HLS cycle latency as if they were the same unit.
