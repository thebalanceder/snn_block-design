# Boardless RTL/xsim MNIST Accuracy Results

This report measures RTL simulation accuracy using generated `snn_top_hls.v`, the existing RTL `spike_router`, and the existing RTL `lif_neuron_array`. The harness replaces only board-only pieces: PS, DMA/DDR movement, a physical FPGA board, and `design_1_wrapper`.

## Summary

| Target | Images | Events | Accuracy | Expected-match | HLS->RTL | Routed | No predictions | Throughput @100MHz | xsim elapsed |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| rtlacc10 | 10 | 1000 | 100.00% | 100.00% | 1000 | 1000 | 0 | 10751.53 img/s | n/a |
| rtlacc100 | 100 | 10000 | 91.00% | 100.00% | 10000 | 10000 | 0 | 10750.49 img/s | 00:00:18 |
| rtlacc1000 | 1000 | 100000 | 86.80% | 100.00% | 100000 | 100000 | 0 | 10750.39 img/s | 00:02:51 |
| rtlacc10000 | 10000 | 1000000 | 87.86% | 100.00% | 1000000 | 1000000 | 0 | 10750.38 img/s | 00:28:55 |

## Full 10k RTL Result

- Accuracy: 87.86% (8786/10000)
- RTL matched the author-side expected TTFS decision: 100.00%
- Input events: 1000000
- HLS-to-RTL events: 1000000
- Routed events: 1000000
- RTL output spikes: 1000000
- Average input spikes/image: 100.00
- Average output spikes/image: 100.00
- Benchmark cycles: 93019990
- Average first-output latency: 48.48 cycles (0.485 us at 100 MHz)
- First-output latency range: 38 to 49 cycles
- Throughput estimate at 100 MHz: 10750.38 images/s
- Average image window: 9302.00 cycles

### Confusion Matrix

| true\pred | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 962 | 0 | 1 | 1 | 1 | 4 | 3 | 1 | 7 | 0 |
| 1 | 0 | 1089 | 9 | 3 | 0 | 2 | 6 | 1 | 25 | 0 |
| 2 | 27 | 21 | 890 | 15 | 6 | 4 | 12 | 16 | 41 | 0 |
| 3 | 7 | 15 | 30 | 881 | 1 | 28 | 3 | 19 | 20 | 6 |
| 4 | 4 | 2 | 12 | 9 | 849 | 10 | 19 | 6 | 24 | 47 |
| 5 | 39 | 12 | 8 | 46 | 10 | 695 | 16 | 11 | 51 | 4 |
| 6 | 23 | 10 | 22 | 0 | 4 | 20 | 866 | 0 | 13 | 0 |
| 7 | 2 | 19 | 20 | 6 | 4 | 0 | 0 | 946 | 14 | 17 |
| 8 | 9 | 41 | 16 | 26 | 21 | 31 | 8 | 23 | 787 | 12 |
| 9 | 15 | 12 | 8 | 13 | 54 | 10 | 1 | 53 | 22 | 821 |

### Per-Class Accuracy

| Class | Accuracy |
|---|---:|
| 0 | 98.16% |
| 1 | 95.95% |
| 2 | 86.24% |
| 3 | 87.23% |
| 4 | 86.46% |
| 5 | 77.91% |
| 6 | 90.40% |
| 7 | 92.02% |
| 8 | 80.80% |
| 9 | 81.37% |

## Reproduce

```powershell
python software/python/generate_author_rtl_mnist_accuracy_data.py --images 10000
vivado -mode batch -source hardware/scripts/run_boardless_hls_rtl_xsim.tcl -tclargs rtlacc10000
python software/python/parse_boardless_rtl_mnist_accuracy.py
```

## Limits

- This is RTL/xsim accuracy, not physical FPGA board timing or power measurement.
- The testbench uses the author's deployment-time TTFS decision semantics and boardless host stimulus; it does not add a new learning/classifier architecture.
- `design_1_wrapper`, PS, DMA, DDR, and board drivers are intentionally not simulated here.
