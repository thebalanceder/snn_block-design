












set script_dir [file dirname [file normalize [info script]]]
set repo_root  [file normalize [file join $script_dir ../..]]
set sim_root   [file normalize [file join $repo_root hardware/sim_work_hls_encoder_mnist]]
set tb_dir     [file normalize [file join $repo_root hardware/hdl/tb]]
set data_dir   [file normalize [file join $tb_dir data]]

set target "all"
if {[llength $argv] > 0} {
    set target [lindex $argv 0]
}

proc target_info {target} {
    if {$target eq "baseline10"} {
        return [list baseline10 hardware/hls/hls_output_baseline_2024/solution1/impl/verilog 10]
    } elseif {$target eq "unroll10"} {
        return [list unroll10 hardware/hls/hls_output_encoder_unroll/solution1/impl/verilog 10]
    } elseif {$target eq "baseline100"} {
        return [list baseline100 hardware/hls/hls_output_baseline_2024/solution1/impl/verilog 100]
    } elseif {$target eq "unroll100"} {
        return [list unroll100 hardware/hls/hls_output_encoder_unroll/solution1/impl/verilog 100]
    }
    return ""
}

proc run_one {name hls_rel_dir images} {
    global repo_root sim_root tb_dir data_dir

    set hls_dir [file normalize [file join $repo_root $hls_rel_dir]]
    set sim_dir [file join $sim_root $name]
    set frame_src [file join $data_dir "hls_encoder_mnist_frames_${images}.mem"]
    set label_src [file join $data_dir "hls_encoder_mnist_labels_${images}.mem"]

    puts "============================================================"
    puts " HLS encoder MNIST xsim target: $name"
    puts " hls_dir : $hls_dir"
    puts " images  : $images"
    puts " sim_dir : $sim_dir"
    puts "============================================================"

    if {![file exists [file join $hls_dir snn_top_hls.v]]} {
        puts "ERROR: generated HLS RTL not found: $hls_dir"
        return 1
    }
    if {![file exists $frame_src] || ![file exists $label_src]} {
        puts "ERROR: stimulus files missing for $images images"
        puts "Run: python software/python/generate_hls_encoder_mnist_frames.py --images $images"
        return 1
    }

    file delete -force $sim_dir
    file mkdir $sim_dir
    cd $sim_dir

    foreach dat_file [glob -nocomplain [file join $hls_dir *.dat]] {
        file copy -force $dat_file $sim_dir
    }
    file copy -force $frame_src [file join $sim_dir hls_encoder_mnist_frames.mem]
    file copy -force $label_src [file join $sim_dir hls_encoder_mnist_labels.mem]

    set hls_sources [glob -nocomplain [file join $hls_dir *.v]]
    set tb_source [file join $tb_dir tb_hls_encoder_mnist_frames.v]

    puts "Compiling generated HLS RTL..."
    if {[catch {exec xvlog -sv -d BENCH_NUM_IMAGES=$images -d BENCH_TIME_STEPS=1 -i $hls_dir {*}$hls_sources} result]} {
        puts $result
        return 1
    }

    puts "Compiling benchmark testbench..."
    if {[catch {exec xvlog -sv -d BENCH_NUM_IMAGES=$images -d BENCH_TIME_STEPS=1 -i $hls_dir $tb_source} result]} {
        puts $result
        return 1
    }

    puts "Elaborating..."
    if {[catch {exec xelab tb_hls_encoder_mnist_frames -debug typical -s tb_hls_encoder_mnist_frames} result]} {
        puts $result
        return 1
    }

    puts "Running simulation..."
    if {[catch {exec xsim tb_hls_encoder_mnist_frames -runall} result]} {
        puts $result
    }

    set log_file [file join $sim_dir xsim.log]
    if {[file exists $log_file]} {
        set fh [open $log_file r]
        set log_text [read $fh]
        close $fh
        if {[string first "*** HLS ENCODER MNIST BENCHMARK COMPLETED ***" $log_text] >= 0} {
            puts "PASS: $name"
            return 0
        }
    }

    puts "FAILED: inspect $log_file"
    return 1
}

file mkdir $sim_root

set failed 0
if {$target eq "all"} {
    foreach t {baseline10 unroll10} {
        lassign [target_info $t] name hls_rel images
        set failed [expr {$failed | [run_one $name $hls_rel $images]}]
    }
} else {
    set info [target_info $target]
    if {$info eq ""} {
        puts "ERROR: unknown target '$target'. Use baseline10, unroll10, baseline100, unroll100, or all."
        exit 1
    }
    lassign $info name hls_rel images
    set failed [expr {$failed | [run_one $name $hls_rel $images]}]
}

if {$failed == 0} {
    puts "============================================================"
    puts " HLS ENCODER MNIST XSIM PASS ($target)"
    puts "============================================================"
    exit 0
}

puts "============================================================"
puts " HLS ENCODER MNIST XSIM FAILED ($target)"
puts "============================================================"
exit 1
