













set script_dir [file dirname [file normalize [info script]]]
set repo_root  [file normalize [file join $script_dir ../..]]
set sim_root   [file normalize [file join $repo_root hardware/sim_work_boardless_hls_rtl]]



set hls_dir    [file normalize [file join $repo_root hardware/hls/hls_csim_output/hls/impl/verilog]]
set hls_monitor_dir $hls_dir
set rtl_dir    [file normalize [file join $repo_root hardware/hdl/rtl]]
set tb_dir     [file normalize [file join $repo_root hardware/hdl/tb]]
set cfg_dir    [file normalize [file join $repo_root config/generated]]
set data_dir   [file normalize [file join $repo_root hardware/hdl/tb/data]]

set target "small"
if {[llength $argv] > 0} {
    set target [lindex $argv 0]
}

puts "============================================================"
puts " Boardless HLS + RTL xsim"
puts " repo_root: $repo_root"
puts " hls_dir  : $hls_dir"
puts " sim_root : $sim_root"
puts " target   : $target"
puts "============================================================"

if {![file exists [file join $hls_dir snn_top_hls.v]]} {
    puts "ERROR: generated HLS Verilog not found at $hls_dir"
    puts "Run the author's HLS build first, or restore hardware/hls/hls_output."
    exit 1
}

proc run_one {name top_name tb_file pass_marker {stimulus_file ""}} {
    global repo_root sim_root hls_dir hls_monitor_dir rtl_dir tb_dir cfg_dir data_dir

    set sim_dir [file join $sim_root $name]
    puts "============================================================"
    puts " Running target $name"
    puts " sim_dir: $sim_dir"
    puts "============================================================"

    file delete -force $sim_dir
    file mkdir $sim_dir
    cd $sim_dir




    foreach dat_file [glob -nocomplain [file join $hls_dir *.dat]] {
        file copy -force $dat_file $sim_dir
    }
    foreach data_file [glob -nocomplain [file join $data_dir boardless_*]] {
        file copy -force $data_file $sim_dir
    }
    if {$stimulus_file ne ""} {
        set src_stim [file join $data_dir $stimulus_file]
        if {![file exists $src_stim]} {
            puts "ERROR: stimulus file not found: $src_stim"
            return 1
        }
        file copy -force $src_stim [file join $sim_dir boardless_mnist_rtl_accuracy.mem]
    }

    set hls_sources [glob -nocomplain [file join $hls_dir *.v]]
    set rtl_sources [list \
        [file join $rtl_dir common/fifo.v] \
        [file join $rtl_dir router/spike_router.v] \
        [file join $rtl_dir neurons/lif_neuron_array.v] \
        [file join $rtl_dir top/snn_boardless_hls_rtl_sim_top.v] \
    ]
    set tb_sources [list [file join $tb_dir $tb_file]]

    puts "Compiling generated HLS RTL..."
    if {[catch {exec xvlog -sv -i $cfg_dir -i $hls_dir -i $hls_monitor_dir {*}$hls_sources} result]} {
        puts $result
        return 1
    }

    puts "Compiling author RTL + boardless sim top..."
    if {[catch {exec xvlog -sv -i $cfg_dir -i $hls_dir -i $hls_monitor_dir {*}$rtl_sources {*}$tb_sources} result]} {
        puts $result
        return 1
    }

    puts "Elaborating..."
    if {[catch {exec xelab $top_name -debug typical -s $top_name} result]} {
        puts $result
        return 1
    }

    puts "Running simulation..."
    if {[catch {exec xsim $top_name -runall} result]} {
        puts $result


    }

    set log_file [file join $sim_dir xsim.log]
    if {[file exists $log_file]} {
        set fh [open $log_file r]
        set log_text [read $fh]
        close $fh
        if {[string first $pass_marker $log_text] >= 0} {
            puts "PASS: $name"
            return 0
        }
    }

    puts "FAILED: inspect $log_file"
    return 1
}

file mkdir $sim_root

set failed 0
if {$target eq "small"} {
    set failed [expr {$failed | [run_one small tb_snn_boardless_hls_rtl_sim tb_snn_boardless_hls_rtl_sim.v "*** BOARDLESS HLS+RTL SIM PASSED ***"]}]
} elseif {$target eq "mnist"} {
    set failed [expr {$failed | [run_one mnist tb_snn_boardless_mnist_stream tb_snn_boardless_mnist_stream.v "*** BOARDLESS MNIST STREAM SIM PASSED ***"]}]
} elseif {$target eq "rtlacc10"} {
    set failed [expr {$failed | [run_one rtlacc10 tb_snn_boardless_mnist_rtl_accuracy tb_snn_boardless_mnist_rtl_accuracy.v "*** BOARDLESS RTL MNIST ACCURACY SIM COMPLETED ***" "boardless_mnist_rtl_accuracy_10.mem"]}]
} elseif {$target eq "rtlacc100"} {
    set failed [expr {$failed | [run_one rtlacc100 tb_snn_boardless_mnist_rtl_accuracy tb_snn_boardless_mnist_rtl_accuracy.v "*** BOARDLESS RTL MNIST ACCURACY SIM COMPLETED ***" "boardless_mnist_rtl_accuracy_100.mem"]}]
} elseif {$target eq "rtlacc1000"} {
    set failed [expr {$failed | [run_one rtlacc1000 tb_snn_boardless_mnist_rtl_accuracy tb_snn_boardless_mnist_rtl_accuracy.v "*** BOARDLESS RTL MNIST ACCURACY SIM COMPLETED ***" "boardless_mnist_rtl_accuracy_1000.mem"]}]
} elseif {$target eq "rtlacc10000"} {
    set failed [expr {$failed | [run_one rtlacc10000 tb_snn_boardless_mnist_rtl_accuracy tb_snn_boardless_mnist_rtl_accuracy.v "*** BOARDLESS RTL MNIST ACCURACY SIM COMPLETED ***" "boardless_mnist_rtl_accuracy_10000.mem"]}]
} elseif {$target eq "all"} {
    set failed [expr {$failed | [run_one small tb_snn_boardless_hls_rtl_sim tb_snn_boardless_hls_rtl_sim.v "*** BOARDLESS HLS+RTL SIM PASSED ***"]}]
    set failed [expr {$failed | [run_one mnist tb_snn_boardless_mnist_stream tb_snn_boardless_mnist_stream.v "*** BOARDLESS MNIST STREAM SIM PASSED ***"]}]
} else {
    puts "ERROR: unknown target '$target'. Use small, mnist, rtlacc10, rtlacc100, rtlacc1000, rtlacc10000, or all."
    exit 1
}

if {$failed == 0} {
    puts "============================================================"
    puts " BOARDLESS HLS+RTL XSIM PASS ($target)"
    puts "============================================================"
    exit 0
}

puts "============================================================"
puts " BOARDLESS HLS+RTL XSIM FAILED ($target)"
puts "============================================================"
exit 1
