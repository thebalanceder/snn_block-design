# Author MNIST Boardless Benchmark

Run date: 2026-05-19 08:52:56

This benchmark uses the author's saved 10-class deployment package and the software reference functions from `tests/fpga_10class_inference.py`. It is boardless: no `design_1_wrapper`, DMA, DDR, or physical FPGA board is used.

## Classification Accuracy

- Primary TTFS/first-spike accuracy: 87.86% (8786/10000)
- Group-count reference accuracy: 82.00% (8200/10000)

## Per-Class Accuracy

| Class | Correct | Total | Accuracy |
|---:|---:|---:|---:|
| 0 | 962 | 980 | 98.16% |
| 1 | 1089 | 1135 | 95.95% |
| 2 | 890 | 1032 | 86.24% |
| 3 | 881 | 1010 | 87.23% |
| 4 | 849 | 982 | 86.46% |
| 5 | 695 | 892 | 77.91% |
| 6 | 866 | 958 | 90.40% |
| 7 | 946 | 1028 | 92.02% |
| 8 | 787 | 974 | 80.80% |
| 9 | 821 | 1009 | 81.37% |

## Confusion Matrix

Rows are true labels and columns are predicted labels.

| true\pred | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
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

## Full MNIST Benchmark

- Test images: 10000
- Total active pixels: 1198341
- Average active pixels/image: 119.83
- Total TTFS spike words: 1000000
- Average TTFS spike words/image: 100.00
- Host benchmark time: 1.623 s
- Host throughput: 6160.62 images/s
- Model outputs: 100
- Features per class: 10
- Quantized threshold: 15166

## Training Convergence

- Source: `C:\Users\96898\Desktop\Event-Driven-Spiking-Neural-Network-Accelerator-for-FPGA-hls-rtl-sim\logs\analysis_existing.txt`
- Epochs recorded: 41
- Best SW validation: 87.10% at epoch 2
- Best faithful-on-chip validation: 87.10% at epoch 2
- Best pure-int8 validation: 87.50% at epoch 35

First/selected epoch rows:

| Epoch | SW Val | Faithful On-Chip Val | Pure Int8 Val |
|---:|---:|---:|---:|
| 0 | 82.50% | 81.40% | 85.90% |
| 1 | 84.40% | 84.40% | 85.20% |
| 2 | 87.10% | 87.10% | 86.50% |
| 3 | 82.40% | 84.40% | 84.60% |
| 4 | 85.70% | 84.90% | 83.20% |
| 36 | 85.00% | 84.60% | 87.30% |
| 37 | 82.30% | 84.60% | 77.10% |
| 38 | 77.20% | 84.60% | 78.20% |
| 39 | 76.80% | 84.60% | 83.10% |
| 40 | 82.40% | 84.60% | 84.70% |

Note: Parsed from the author's existing full-scale comparison log. That log uses 784 inputs and 15 features/class; the deployment benchmarked here uses the saved 100-output deployment package.

## Boardless Boundary

- Full classification metrics above are from the author's board inference software reference path, not a physical PYNQ run.
- The HLS+RTL xsim flow was separately verified on small and MNIST-style streams in `outputs/boardless_hls_rtl_sim_results.json`.
- Full 10,000-image xsim classification was not run because the complete checked-in HLS RTL artifact is the older `hls_csim_output` export with 8-bit sideband IDs and no newer `learn_weight_*` ports.
