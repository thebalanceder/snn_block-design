# Boardless HLS + RTL Simulation Results

Run date: 2026-05-18

Final command:

```powershell
vivado -mode batch -source hardware/scripts/run_boardless_hls_rtl_xsim.tcl -tclargs all
```

Overall status: PASS

## Small Learned-Weight Test

```text
Boardless HLS+RTL Results: 18 PASS, 0 FAIL
HLS->RTL spikes=3 RTL->HLS spikes=2 host_spikes=5091
Checkpoint column 0 weight=0 data=0x00000000
Checkpoint column 1 weight=119 data=0x00770100
Baseline weak RTL weight does not fire output neuron
Learned RTL weight fires output neuron
Checkpointed HLS learned weight changes RTL spike behavior
*** BOARDLESS HLS+RTL SIM PASSED ***
```

Meaning:

- Generated HLS RTL starts and runs through AXI-Lite.
- HLS AXI-Stream input reaches the generated HLS RTL.
- HLS forwards input spikes into the RTL datapath.
- RTL `spike_router` routes the spike.
- RTL `lif_neuron_array` emits a natural output spike.
- The output spike returns to HLS.
- HLS STDP/checkpoint output changes a weight to `119`.
- Applying that learned checkpoint weight to the RTL router changes spike behavior.

## MNIST-Style Stream Benchmark

```text
Boardless MNIST Stream Results: 9 PASS, 0 FAIL
images=10 input_events=215 hls_to_rtl=215 routed=215 natural_output_spikes=9 host_spikes=947
benchmark_cycles=41278 throughput_images_per_s_at_100MHz=24225.979941
*** BOARDLESS MNIST STREAM SIM PASSED ***
```

Per-image summary:

| Image | Label | Input Spikes | Output Spikes | Latency Cycles |
|---:|---:|---:|---:|---:|
| 0 | 7 | 21 | 0 | -1 |
| 1 | 2 | 24 | 1 | 333 |
| 2 | 1 | 12 | 1 | 333 |
| 3 | 0 | 24 | 1 | 332 |
| 4 | 4 | 24 | 1 | 332 |
| 5 | 1 | 14 | 1 | 332 |
| 6 | 4 | 24 | 1 | 333 |
| 7 | 9 | 24 | 1 | 333 |
| 8 | 5 | 24 | 1 | 333 |
| 9 | 9 | 24 | 1 | 332 |

This MNIST run is a boardless datapath/benchmark demo, not a classifier accuracy measurement.

## RTL/xsim MNIST Accuracy Benchmark

Additional command run on 2026-05-19:

```powershell
python software/python/generate_author_rtl_mnist_accuracy_data.py --images 10000
vivado -mode batch -source hardware/scripts/run_boardless_hls_rtl_xsim.tcl -tclargs rtlacc10000
python software/python/parse_boardless_rtl_mnist_accuracy.py
```

Full 10k RTL/xsim result:

```text
Boardless RTL MNIST Accuracy Results: 9 PASS, 0 FAIL
images=10000 events=1000000 hls_to_rtl=1000000 routed=1000000 rtl_output_spikes=1000000 host_spikes=2139999 no_predictions=0
correct=8786 total=10000 accuracy_percent=87.860000 expected_match=10000 expected_match_percent=100.000000
benchmark_cycles=93019990 throughput_images_per_s_at_100MHz=10750.377419 avg_input_spikes_per_image=100.000000 avg_output_spikes_per_image=100.000000
```

Detailed accuracy, confusion matrix, per-class accuracy, latency, and throughput are in `outputs/rtl_mnist_xsim_accuracy_results.md`.

## Integrated Blocks

- Generated HLS RTL: `hardware/hls/hls_csim_output/hls/impl/verilog/snn_top_hls.v`
- RTL router: `hardware/hdl/rtl/router/spike_router.v`
- RTL LIF array: `hardware/hdl/rtl/neurons/lif_neuron_array.v`
- Boardless simulation top: `hardware/hdl/rtl/top/snn_boardless_hls_rtl_sim_top.v`
- Small testbench: `hardware/hdl/tb/tb_snn_boardless_hls_rtl_sim.v`
- MNIST-style testbench: `hardware/hdl/tb/tb_snn_boardless_mnist_stream.v`

## Board-Only Pieces Replaced

- Zynq PS
- AXI DMA
- DDR
- `design_1_wrapper`
- board constraints and bitstream programming

## Boundary

The complete checked-in generated HLS RTL is the `hls_csim_output` artifact. It is older than the current HLS C++ header and does not expose the newer `learn_weight_*` ports. The simulation therefore verifies the available generated HLS STDP/checkpoint path and applies the checkpointed learned weight to the RTL router through the testbench/host path.
