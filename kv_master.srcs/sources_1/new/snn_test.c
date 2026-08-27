/*
 * snn_test.c - Userspace SNN test application for KV260
 * 
 * Compile: gcc -o snn_test snn_test.c
 * Run:     sudo ./snn_test
 *
 * This program:
 *   1. Opens /dev/mem and maps the SNN registers at 0xA0000000
 *   2. Reads the version register to verify the IP is alive
 *   3. Configures the SNN (time steps, mode, learning params)
 *   4. Loads initial weights via control register
 *   5. Starts the SNN and waits for completion
 *   6. Reads results (spike count, weight sum, status)
 */

#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/mman.h>
#include <sys/time.h>
#include <signal.h>
#include "snn_driver.h"

#define SNN_BASE  0xA0000000
#define PAGE_SIZE 4096

snn_handle_t snn;
volatile int running = 1;

void sigint_handler(int sig) {
    running = 0;
    printf("\n[SNN] Received signal, stopping...\n");
}

void print_usage(const char *prog) {
    printf("\nUsage: %s [options]\n", prog);
    printf("\nOptions:\n");
    printf("  -h, --help        Show this help\n");
    printf("  -v, --version     Read and print version\n");
    printf("  -s, --status      Read status register\n");
    printf("  -c, --config      Configure SNN with defaults\n");
    printf("  -r, --run         Run SNN (start, wait, read results)\n");
    printf("  -t, --time-steps  Set time steps (default: 100)\n");
    printf("  -m, --mode        Set mode (default: 0)\n");
    printf("  -w, --weights     Load weights from file\n");
    printf("  -i, --interrupt   Use interrupt-driven mode\n");
    printf("  --base-addr       Override base address (default: 0xA0000000)\n");
    printf("\nExamples:\n");
    printf("  %s -v                  # Read version\n", prog);
    printf("  %s -c                  # Configure with defaults\n", prog);
    printf("  %s -r                  # Run inference\n", prog);
    printf("  %s -r -t 500 -m 1     # Run with custom params\n", prog);
    printf("  %s -w weights.bin     # Load weights from file\n", prog);
    printf("\n");
}

int test_version(void) {
    uint32_t ver = snn_get_version(&snn);
    printf("[SNN] Version: 0x%08X\n", ver);
    return 0;
}

int test_status(void) {
    uint32_t status = snn_get_status(&snn);
    uint32_t ctrl = snn_reg_read(&snn, SNN_REG_CTRL);
    uint32_t spikes = snn_get_spike_count(&snn);
    uint32_t wsum = snn_get_weight_sum(&snn);
    
    printf("[SNN] Status:    0x%08X\n", status);
    printf("[SNN] CTRL:      0x%08X (start=%d done=%d idle=%d ready=%d)\n",
           ctrl,
           (ctrl >> 0) & 1, (ctrl >> 1) & 1,
           (ctrl >> 2) & 1, (ctrl >> 3) & 1);
    printf("[SNN] Spikes:    %u\n", spikes);
    printf("[SNN] WeightSum: %u\n", wsum);
    return 0;
}

int configure_snn(int time_steps, int mode) {
    printf("[SNN] Configuring...\n");
    
    /* Set mode */
    snn_reg_write(&snn, SNN_REG_MODE_REG, mode);
    printf("  Mode: %d\n", mode);
    
    /* Set time steps */
    snn_reg_write(&snn, SNN_REG_TIME_STEPS, time_steps);
    printf("  Time steps: %d\n", time_steps);
    
    /* Default learning parameters (tunable per application) */
    snn_reg_write(&snn, SNN_REG_LEARN_P1, 0x00000001);
    snn_reg_write(&snn, SNN_REG_LEARN_P2, 0x00000000);
    snn_reg_write(&snn, SNN_REG_LEARN_P3, 0x00000000);
    snn_reg_write(&snn, SNN_REG_LEARN_P4, 0x00000000);
    snn_reg_write(&snn, SNN_REG_LEARN_P5, 0x00000000);
    printf("  Learning params: loaded defaults\n");
    
    /* Encoder config */
    snn_reg_write(&snn, SNN_REG_ENCODER_C1, 0x00000000);
    snn_reg_write(&snn, SNN_REG_ENCODER_C2, 0x00000000);
    snn_reg_write(&snn, SNN_REG_ENCODER_C3, 0x00000000);
    printf("  Encoder config: defaults\n");
    
    /* Control register */
    snn_reg_write(&snn, SNN_REG_CTRL_REG, 0x00000000);
    snn_reg_write(&snn, SNN_REG_CONFIG_REG, 0x00000000);
    printf("  Ctrl/Config: defaults\n");
    
    printf("[SNN] Configuration complete\n");
    return 0;
}

int run_snn(int time_steps, int mode, int use_interrupt) {
    struct timeval t_start, t_end;
    
    /* Reset spike count */
    snn_reg_write(&snn, SNN_REG_SPIKE_COUNT_C, 0x00000001);
    snn_reg_write(&snn, SNN_REG_SPIKE_COUNT_C, 0x00000000);
    
    /* Reset weight sum */
    snn_reg_write(&snn, SNN_REG_WEIGHT_SUM_C, 0x00000001);
    snn_reg_write(&snn, SNN_REG_WEIGHT_SUM_C, 0x00000000);
    
    printf("[SNN] Running inference (time_steps=%d, mode=%d)...\n", time_steps, mode);
    
    gettimeofday(&t_start, NULL);
    
    /* Start the SNN */
    snn_start(&snn);
    
    if (use_interrupt) {
        /* Interrupt-driven: wait for IRQ */
        printf("[SNN] Waiting for interrupt...\n");
        snn_irq_enable(&snn);
        
        while (running) {
            if (snn_irq_pending(&snn)) {
                snn_irq_clear(&snn);
                break;
            }
            usleep(1000);
        }
        
        snn_irq_disable(&snn);
    } else {
        /* Polling: wait for AP_DONE */
        int ret = snn_wait_done(&snn, 30000);  /* 30 second timeout */
        if (ret != 0) {
            printf("[SNN] ERROR: Timeout waiting for completion\n");
            return -1;
        }
    }
    
    gettimeofday(&t_end, NULL);
    long elapsed_ms = (t_end.tv_sec - t_start.tv_sec) * 1000 +
                      (t_end.tv_usec - t_start.tv_usec) / 1000;
    
    /* Print results */
    printf("\n[SNN] === RESULTS ===\n");
    test_status();
    printf("[SNN] Inference completed in %ld ms\n", elapsed_ms);
    
    return 0;
}

int load_weights(const char *filename) {
    FILE *fp = fopen(filename, "rb");
    if (!fp) {
        printf("[SNN] ERROR: Cannot open weights file: %s\n", filename);
        return -1;
    }
    
    /* Get file size */
    fseek(fp, 0, SEEK_END);
    long size = ftell(fp);
    fseek(fp, 0, SEEK_SET);
    
    printf("[SNN] Loading %ld bytes of weights...\n", size);
    
    /* Weights are loaded via the s_axis_weights AXI stream or 
       via memory-mapped registers depending on your HLS design */
    
    /* For register-based weight loading, write in 4-byte chunks */
    uint32_t val;
    int reg = SNN_REG_CTRL_REG;  /* Start writing at ctrl_reg */
    int bytes_read = 0;
    
    while (bytes_read + 4 <= size && fread(&val, 1, 4, fp) == 4) {
        snn_reg_write(&snn, reg, val);
        reg += 4;
        bytes_read += 4;
    }
    
    printf("[SNN] Loaded %d bytes of weights\n", bytes_read);
    fclose(fp);
    return 0;
}

int main(int argc, char *argv[]) {
    int time_steps = 100;
    int mode = 0;
    int use_interrupt = 0;
    const char *weight_file = NULL;
    int action = -1;  /* -1 = run everything */
    
    signal(SIGINT, sigint_handler);
    
    /* Parse arguments */
    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "-h") == 0 || strcmp(argv[i], "--help") == 0) {
            print_usage(argv[0]);
            return 0;
        } else if (strcmp(argv[i], "-v") == 0 || strcmp(argv[i], "--version") == 0) {
            action = 0;
        } else if (strcmp(argv[i], "-s") == 0 || strcmp(argv[i], "--status") == 0) {
            action = 1;
        } else if (strcmp(argv[i], "-c") == 0 || strcmp(argv[i], "--config") == 0) {
            action = 2;
        } else if (strcmp(argv[i], "-r") == 0 || strcmp(argv[i], "--run") == 0) {
            action = 3;
        } else if (strcmp(argv[i], "-t") == 0 && i+1 < argc) {
            time_steps = atoi(argv[++i]);
        } else if (strcmp(argv[i], "-m") == 0 && i+1 < argc) {
            mode = atoi(argv[++i]);
        } else if (strcmp(argv[i], "-w") == 0 && i+1 < argc) {
            weight_file = argv[++i];
        } else if (strcmp(argv[i], "-i") == 0 || strcmp(argv[i], "--interrupt") == 0) {
            use_interrupt = 1;
        } else if (strcmp(argv[i], "--base-addr") == 0 && i+1 < argc) {
            /* Override base address */
            sscanf(argv[++i], "%x", &SNN_BASE);
        } else {
            fprintf(stderr, "Unknown option: %s\n", argv[i]);
            print_usage(argv[0]);
            return 1;
        }
    }
    
    /* Open SNN registers */
    if (snn_open(&snn, SNN_BASE) != 0) {
        return 1;
    }
    
    printf("[SNN] SNN Test Application for KV260\n");
    printf("[SNN] Base address: 0x%08X\n", SNN_BASE);
    
    /* Read version first to verify connection */
    uint32_t ver = snn_get_version(&snn);
    printf("[SNN] Hardware version: 0x%08X\n", ver);
    
    if (ver == 0) {
        printf("[SNN] ERROR: No response from SNN IP. Check hardware connection.\n");
        snn_close(&snn);
        return 1;
    }
    
    /* Execute requested action */
    int ret = 0;
    if (action == 0) {
        ret = test_version();
    } else if (action == 1) {
        ret = test_status();
    } else if (action == 2) {
        ret = configure_snn(time_steps, mode);
    } else if (action == 3) {
        if (weight_file) {
            load_weights(weight_file);
        }
        configure_snn(time_steps, mode);
        ret = run_snn(time_steps, mode, use_interrupt);
    } else {
        /* Default: full test */
        printf("\n[SNN] Full test sequence:\n");
        test_version();
        configure_snn(time_steps, mode);
        if (weight_file) {
            load_weights(weight_file);
        }
        ret = run_snn(time_steps, mode, use_interrupt);
    }
    
    snn_close(&snn);
    printf("[SNN] Done.\n");
    return ret;
}
