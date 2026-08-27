/*
 * SNN Top Driver for KV260 (Petalinux)
 * 
 * Memory-mapped register access to snn_top_hls IP
 * Base address: 0xA0000000 (configured in Block Design)
 * 
 * Register Map:
 *   0x0000  CTRL     - ap_start, ap_done, ap_idle, ap_ready
 *   0x0004  GIER     - Global Interrupt Enable
 *   0x0008  IP_IER   - IP Interrupt Enable
 *   0x000C  IP_ISR   - IP Interrupt Status
 *   0x0010  ctrl_reg
 *   0x0018  config_reg
 *   0x0020  mode_reg
 *   0x0028  time_steps_reg
 *   0x0030  learning_params_1
 *   0x0034  learning_params_2
 *   0x0038  learning_params_3
 *   0x003C  learning_params_4
 *   0x0040  learning_params_5
 *   0x0048  encoder_config_1
 *   0x004C  encoder_config_2
 *   0x0050  encoder_config_3
 *   0x0058  status_reg
 *   0x005C  status_reg_ctrl
 *   0x0068  spike_count_reg
 *   0x006C  spike_count_reg_ctrl
 *   0x0078  weight_sum_reg
 *   0x007C  weight_sum_reg_ctrl
 *   0x0088  version_reg
 *   0x008C  version_reg_ctrl
 *   0x0098  reward_signal
 */

#ifndef SNN_DRIVER_H
#define SNN_DRIVER_H

#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/mman.h>
#include <sys/ioctl.h>
#include <linux/ioctl.h>

/* ============================================================
   BASE ADDRESS - Set this to match your Block Design
   In the BD: SEG_snn_top_hls_0_Reg offset = 0x00A0000000
   The PS can access it at: 0xA0000000
   ============================================================ */
#define SNN_BASE_ADDR   0xA0000000
#define SNN_REG_SIZE    0x10000  /* 64KB register space */
#define SNN_DEV_PATH    "/dev/mem"

/* ============================================================
   REGISTER OFFSETS
   ============================================================ */
/* Control Register (0x0000) */
#define SNN_REG_CTRL        0x0000
#define   CTRL_AP_START     (1 << 0)
#define   CTRL_AP_DONE      (1 << 1)
#define   CTRL_AP_IDLE      (1 << 2)
#define   CTRL_AP_READY     (1 << 3)

/* Global Interrupt Enable (0x0004) */
#define SNN_REG_GIER        0x0004
#define   GIER_GLOBAL_EN    (1 << 31)

/* IP Interrupt Enable (0x0008) */
#define SNN_REG_IP_IER      0x0008
#define   IP_IER_EN         (1 << 0)

/* IP Interrupt Status (0x000C) */
#define SNN_REG_IP_ISR      0x000C
#define   IP_ISR_INT        (1 << 0)

/* User-defined Registers */
#define SNN_REG_CTRL_REG        0x0010
#define SNN_REG_CONFIG_REG      0x0018
#define SNN_REG_MODE_REG        0x0020
#define SNN_REG_TIME_STEPS      0x0028
#define SNN_REG_LEARN_P1        0x0030
#define SNN_REG_LEARN_P2        0x0034
#define SNN_REG_LEARN_P3        0x0038
#define SNN_REG_LEARN_P4        0x003C
#define SNN_REG_LEARN_P5        0x0040
#define SNN_REG_ENCODER_C1      0x0048
#define SNN_REG_ENCODER_C2      0x004C
#define SNN_REG_ENCODER_C3      0x0050
#define SNN_REG_STATUS          0x0058
#define SNN_REG_STATUS_CTRL     0x005C
#define SNN_REG_SPIKE_COUNT     0x0068
#define SNN_REG_SPIKE_COUNT_C   0x006C
#define SNN_REG_WEIGHT_SUM      0x0078
#define SNN_REG_WEIGHT_SUM_C    0x007C
#define SNN_REG_VERSION         0x0088
#define SNN_REG_VERSION_C       0x008C
#define SNN_REG_REWARD          0x0098

/* ============================================================
   DRIVER STRUCTURE
   ============================================================ */
typedef struct {
    void *mem_fd;
    void *base_addr;
    uint32_t reg_base;  /* Offset from mmap base to register start */
} snn_handle_t;

/* ============================================================
   INLINE REGISTER ACCESS (for kernel module or userspace)
   ============================================================ */
static inline void snn_write(void *base, uint32_t offset, uint32_t val)
{
    *(volatile uint32_t *)((uint8_t *)base + offset) = val;
}

static inline uint32_t snn_read(void *base, uint32_t offset)
{
    return *(volatile uint32_t *)((uint8_t *)base + offset);
}

/* ============================================================
   USERSPACE API
   ============================================================ */

/* Open the SNN device via /dev/mem */
static inline int snn_open(snn_handle_t *hdl, uint32_t base_addr)
{
    hdl->mem_fd = open(SNN_DEV_PATH, O_RDWR | O_SYNC);
    if (hdl->mem_fd < 0) {
        perror("Failed to open /dev/mem");
        return -1;
    }

    hdl->base_addr = mmap(NULL, SNN_REG_SIZE,
                          PROT_READ | PROT_WRITE,
                          MAP_SHARED, hdl->mem_fd, base_addr);
    if (hdl->base_addr == MAP_FAILED) {
        perror("Failed to mmap SNN registers");
        close(hdl->mem_fd);
        return -1;
    }

    hdl->reg_base = 0;
    printf("[SNN] Mapped SNN at 0x%08X -> %p\n", base_addr, hdl->base_addr);
    return 0;
}

static inline void snn_close(snn_handle_t *hdl)
{
    if (hdl->base_addr) {
        munmap(hdl->base_addr, SNN_REG_SIZE);
        hdl->base_addr = NULL;
    }
    if (hdl->mem_fd >= 0) {
        close(hdl->mem_fd);
        hdl->mem_fd = -1;
    }
}

/* Start the SNN (set AP_START) */
static inline void snn_start(snn_handle_t *hdl)
{
    uint32_t ctrl = snn_read(hdl->base_addr, SNN_REG_CTRL);
    snn_write(hdl->base_addr, SNN_REG_CTRL, ctrl | CTRL_AP_START);
    printf("[SNN] Started (AP_START=1)\n");
}

/* Wait for SNN to finish (poll AP_DONE) */
static inline int snn_wait_done(snn_handle_t *hdl, int timeout_ms)
{
    uint32_t ctrl;
    long start = 0;
    long now = 0;

#ifdef __linux__
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    start = ts.tv_sec * 1000 + ts.tv_nsec / 1000000;
#endif

    do {
        ctrl = snn_read(hdl->base_addr, SNN_REG_CTRL);
        if (ctrl & CTRL_AP_DONE) {
            printf("[SNN] Done (AP_DONE=1, idle=%d)\n",
                   (ctrl & CTRL_AP_IDLE) ? 1 : 0);
            return 0;
        }
#ifdef __linux__
        clock_gettime(CLOCK_MONOTONIC, &ts);
        now = ts.tv_sec * 1000 + ts.tv_nsec / 1000000;
#endif
        if (timeout_ms > 0 && (now - start) >= timeout_ms) {
            printf("[SNN] Timeout waiting for completion\n");
            return -1;
        }
        usleep(1000);  /* 1ms poll interval */
    } while (1);
}

/* Read a register */
static inline uint32_t snn_reg_read(snn_handle_t *hdl, uint32_t offset)
{
    return snn_read(hdl->base_addr, offset);
}

/* Write a register */
static inline void snn_reg_write(snn_handle_t *hdl, uint32_t offset, uint32_t val)
{
    snn_write(hdl->base_addr, offset, val);
}

/* Enable interrupts */
static inline void snn_irq_enable(snn_handle_t *hdl)
{
    snn_write(hdl->base_addr, SNN_REG_GIER, GIER_GLOBAL_EN);
    snn_write(hdl->base_addr, SNN_REG_IP_IER, IP_IER_EN);
}

/* Disable interrupts */
static inline void snn_irq_disable(snn_handle_t *hdl)
{
    snn_write(hdl->base_addr, SNN_REG_GIER, 0);
    snn_write(hdl->base_addr, SNN_REG_IP_IER, 0);
}

/* Check if interrupt fired */
static inline int snn_irq_pending(snn_handle_t *hdl)
{
    return (snn_read(hdl->base_addr, SNN_REG_IP_ISR) & IP_ISR_INT) ? 1 : 0;
}

/* Clear interrupt */
static inline void snn_irq_clear(snn_handle_t *hdl)
{
    snn_write(hdl->base_addr, SNN_REG_IP_ISR, IP_ISR_INT);
}

/* Read version */
static inline uint32_t snn_get_version(snn_handle_t *hdl)
{
    return snn_read(hdl->base_addr, SNN_REG_VERSION);
}

/* Read status */
static inline uint32_t snn_get_status(snn_handle_t *hdl)
{
    return snn_read(hdl->base_addr, SNN_REG_STATUS);
}

/* Read spike count */
static inline uint32_t snn_get_spike_count(snn_handle_t *hdl)
{
    return snn_read(hdl->base_addr, SNN_REG_SPIKE_COUNT);
}

/* Read weight sum */
static inline uint32_t snn_get_weight_sum(snn_handle_t *hdl)
{
    return snn_read(hdl->base_addr, SNN_REG_WEIGHT_SUM);
}

#endif /* SNN_DRIVER_H */
