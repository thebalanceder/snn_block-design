# Base_Opt Thesis Bundle

This folder contains the two implementation tracks documented in Chapters 3 and 4.

## Folder Structure

`baseline_87p86` contains the exact boardless RTL/xsim inference workflow associated with the fixed deployment model and the 87.86% result on 10,000 MNIST test images.

`encoder_optimization` contains the HLS C++ encoder baseline, loop-unroll variants, array-partition variants, synthesis reports, software encoder measurements, and the final comparison tables.

`thesis_assets` contains the architecture figures and the Chapter 3 and Chapter 4 PDF references used to determine the bundle scope.

## Source Versions

The inference baseline was exported from Git tag `workflow1-rtl-mnist-87p86`, commit `8eb25e24021c53d1f53063e7d021466f2ed63a7e`.

The later state of the `Baseline` worktree was preserved separately at commit `2c13b1a0a4f64e77d7b771eb43d8a7ef9706fff4`. It was not substituted for the tagged 87.86% implementation in this bundle.

The encoder optimization track was exported from branch `unroll-array-partition`, commit `a0db2a349e5c5da74127ec245d271fc21a34a63e`.

## Baseline Reproduction

Run these commands from `baseline_87p86`:

```powershell
python software/python/generate_author_rtl_mnist_accuracy_data.py --images 10000
vivado -mode batch -source hardware/scripts/run_boardless_hls_rtl_xsim.tcl -tclargs rtlacc10000
python software/python/parse_boardless_rtl_mnist_accuracy.py
```

The preserved raw 10,000-image simulation log is:

`baseline_87p86/outputs/evidence/rtlacc10000_xsim.log`

The measured result is 8,786 correct predictions from 10,000 images, giving 87.86% accuracy and 100% agreement with the TTFS software reference.

## Encoder Optimization Reproduction

Run these commands from `encoder_optimization`:

```powershell
python software/python/run_hls_encoder_unroll_partition_sweep.py
python software/python/benchmark_python_encoder_baseline.py
```

Vitis HLS 2024.1 is required for fresh synthesis. Exact source variants and the previously generated synthesis reports are included.

The five hardware configurations are baseline, unroll factor 2, unroll factor 4, unroll factor 2 with array partitioning, and unroll factor 4 with array partitioning.

The best measured encoder latency is 789 cycles compared with 2,358 baseline cycles, corresponding to 2.99 times speedup.

## Comment-Free Copy

Programming-language comments and Python documentation strings were removed from the copied source files. Executable directives, HLS pragmas, preprocessor directives, shebangs, result reports, datasets, model files, images, and PDFs were preserved.

The original Git worktrees were not modified by this comment-removal operation.
