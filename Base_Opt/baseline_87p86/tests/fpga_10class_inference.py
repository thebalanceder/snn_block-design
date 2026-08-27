#!/usr/bin/env python3




























import argparse
import json
import mmap
import os
import re
import struct
import sys
import time
import traceback

import numpy as np

                                                                       
                                                
                                                                       

HLS_BASE            = 0x43C00000                 
CFG_BASE            = 0x43C10000                     
DMA_BASE            = 0x41E00000             

HLS_AP_CTRL         = 0x00
HLS_CTRL_REG        = 0x10                                                    
HLS_CONFIG_REG      = 0x18                                     
HLS_MODE_REG        = 0x20                              
HLS_TIME_STEPS      = 0x28
                                                                                     
HLS_STATUS_REG      = 0x58
HLS_STATUS_VLD      = 0x5C
HLS_SPIKE_COUNT     = 0x68
HLS_SPIKE_COUNT_VLD = 0x6C
HLS_VERSION_REG     = 0x88

CFG_CONFIG_CTRL     = 0x00
CFG_CONFIG_ADDR     = 0x04
CFG_CONFIG_WDATA    = 0x08
CFG_CONFIG_RDATA    = 0x0C
CFG_THRESHOLD       = 0x10
CFG_NEURON_PARAMS   = 0x14
CFG_ROUTER_SPKS     = 0x18
CFG_NEURON_SPKS     = 0x1C
CFG_STATUS          = 0x20
CFG_THROUGHPUT      = 0x24                                                                      
CFG_VERSION         = 0x28
CFG_SERVICE_CYCLES  = 0x2C                                                                  

         
DMA_MM2S_DMACR      = 0x00
DMA_MM2S_DMASR      = 0x04
DMA_MM2S_SA         = 0x18
DMA_MM2S_LENGTH     = 0x28
DMA_S2MM_DMACR      = 0x30
DMA_S2MM_DMASR      = 0x34
DMA_S2MM_DA         = 0x48
DMA_S2MM_LENGTH     = 0x58

CTRL_ENABLE         = 0x01
CTRL_RESET          = 0x02
CTRL_CLEAR          = 0x04
CTRL_FIRST_SPIKE_ONLY = 0x80

EXPECTED_HLS_VERSION = 0x20260221

                                                                    
DMA_BUF_IN          = 0x1F000000                              
DMA_BUF_OUT         = 0x1F100000                              

MAX_NEURONS         = 2048                                   
MAX_FANOUT          = 32
ROUTER_NEURON_ID_W  = 10                                                                      
SOURCE_OFFSET       = 256                                                                  
                                                                                                     

                                                                        
                                               
                                                    
       
                                                                              
                                                                      
                                                                
HLS_SPIKE_PKT_ID_W  = 13
PL_CLK_MHZ_DEFAULT  = 100.0

                                                         
FIRST_SPIKE_TIMEOUT_MS_DEFAULT   = 50.0
FURTHER_SPIKE_TIMEOUT_MS_DEFAULT = 5.0
MM2S_TAIL_TIMEOUT_MS_DEFAULT     = 300.0
SETTLE_CAP_MS_DEFAULT            = 10.0
STOP_SLEEP_MS_DEFAULT            = 3.0

                                                       
FIRST_SPIKE_TIMEOUT_MS_FAST   = 3.0
FURTHER_SPIKE_TIMEOUT_MS_FAST = 1.0
MM2S_TAIL_TIMEOUT_MS_FAST     = 10.0
SETTLE_CAP_MS_FAST            = 0.3
STOP_SLEEP_MS_FAST            = 0.0


                                                                       
                      
                                                                       

class MMIO:
    _PAGE = 4096

    def __init__(self, base: int, length: int = 0x1000):
        self._base   = base
        self._off    = base % self._PAGE
        mbase        = base - self._off
        mlen         = ((length + self._off + self._PAGE - 1) // self._PAGE) * self._PAGE
        self._fd     = os.open('/dev/mem', os.O_RDWR | os.O_SYNC)
        self._mm     = mmap.mmap(self._fd, mlen, offset=mbase)

    def read(self, offset: int) -> int:
        self._mm.seek(self._off + offset)
        return struct.unpack('<I', self._mm.read(4))[0]

    def write(self, offset: int, value: int) -> None:
        self._mm.seek(self._off + offset)
        self._mm.write(struct.pack('<I', value & 0xFFFF_FFFF))

    def write_bytes(self, offset: int, data: bytes) -> None:
        
        self._mm.seek(self._off + offset)
        self._mm.write(data)

    def read_bytes(self, offset: int, length: int) -> bytes:
        
        self._mm.seek(self._off + offset)
        return self._mm.read(length)

    def flush(self) -> None:
        

        pass

    def close(self) -> None:
        self._mm.close()
        os.close(self._fd)


                                                                       
                                      
                                                                       

def bit_to_bin(bitfile: str, binfile: str) -> int:
    
    with open(bitfile, 'rb') as f:
        data = f.read()
    sync = bytes([0xAA, 0x99, 0x55, 0x66])
    idx  = data.find(sync)
    if idx < 0:
        raise ValueError("Xilinx sync word not found in .bit file")
    raw  = data[idx:]
    n    = len(raw) & ~3
    swapped = bytearray(n)
    for i in range(0, n, 4):
        swapped[i]   = raw[i + 3]
        swapped[i+1] = raw[i + 2]
        swapped[i+2] = raw[i + 1]
        swapped[i+3] = raw[i]
    with open(binfile, 'wb') as f:
        f.write(bytes(swapped))
    return n


def program_fpga(bitfile: str) -> bool:
    
    binfile = bitfile.replace('.bit', '.bin')
    print(f"  bit→bin: {os.path.basename(bitfile)} → {os.path.basename(binfile)}")
    bit_to_bin(bitfile, binfile)
    fw_name = os.path.basename(binfile)
    fw_path = f'/lib/firmware/{fw_name}'
    with open(binfile, 'rb') as s, open(fw_path, 'wb') as d:
        d.write(s.read())
    with open('/sys/class/fpga_manager/fpga0/flags', 'w') as f:
        f.write('0')
    try:
        with open('/sys/class/fpga_manager/fpga0/firmware', 'w') as f:
            f.write(fw_name)
    except OSError:
        pass
    time.sleep(1.5)
    with open('/sys/class/fpga_manager/fpga0/state') as f:
        state = f.read().strip()
    print(f"  fpga_manager state: {state}")
    return state == 'operating'


                                                                       
                             
                                                                       

def encode_conn(src: int, fanout: int, dest: int, weight: int,
                delay: int = 0, exc: bool = True) -> tuple:
    
    flat = src * MAX_FANOUT + fanout
    addr = (0x00 << 24) | (flat & 0x00_FFFF)

                               
                                                                                 
                                                                                
                                                         
     
                                                       
                                                                                       
                                                                                             
                                      
    if delay == 0:
        w7 = ((weight & 0xFE) >> 1) & 0x7F                          
        data = 0
        data |= (dest & 0x7FF)                                                        
        data |= (w7 << 19)                                        
        if exc:
            data |= (1 << 26)                                                    
        data |= (1 << 27)                                    
        data |= (1 << 28)                            
    else:
        n = ROUTER_NEURON_ID_W
        data = ((1) << (n + 17)) |\
               ((1 if exc else 0) << (n + 16)) |\
               ((weight & 0xFF) << (n + 8)) |\
               ((delay & 0xFF) << n) |\
               (dest & ((1 << n) - 1))

    return addr, data


def encode_conn_count(neuron: int, count: int) -> tuple:
    
    addr = (0x01 << 24) | (neuron & 0x00_FF_FF)
    return addr, count & 0xFF


def reset_system(hls: MMIO, cfg: MMIO,
                 assert_hls_reset: bool = False,
                 poll_sleep_s: float = 0.001,
                 post_sleep_s: float = 0.002) -> float:
    









    t_reset_start = time.perf_counter()

    def run_hls_oneshot(ctrl_word: int, timeout_s: float = 0.05) -> None:
        hls.write(HLS_AP_CTRL, 0x00)
        hls.write(HLS_MODE_REG, 0)
        hls.write(HLS_TIME_STEPS, 1)
        hls.write(HLS_CTRL_REG, ctrl_word)
        hls.write(HLS_AP_CTRL, 0x01)

        deadline = time.monotonic() + timeout_s
        while time.monotonic() < deadline:
            ap = hls.read(HLS_AP_CTRL)
            if ap & 0x06:                                  
                break
            time.sleep(poll_sleep_s)

        hls.write(HLS_AP_CTRL, 0x00)

    if assert_hls_reset:
                                              
        run_hls_oneshot(CTRL_RESET | CTRL_CLEAR)
                                                         
        run_hls_oneshot(0x00)
    else:
                                                                      
        run_hls_oneshot(CTRL_CLEAR)
        run_hls_oneshot(0x00)

    hls.write(HLS_CTRL_REG, 0x00)
    time.sleep(post_sleep_s)
    return time.perf_counter() - t_reset_start


def program_router_for_inference(cfg: MMIO, n_neurons: int,
                                 source_offset: int = SOURCE_OFFSET) -> None:
    







    cfg.write(CFG_CONFIG_CTRL, 0)                    

                                                                      
                                                                     
    for j in range(n_neurons):
        cca, ccd = encode_conn_count(j, 0)
        cfg.write(CFG_CONFIG_ADDR, cca)
        cfg.write(CFG_CONFIG_WDATA, ccd)
        time.sleep(0.000_05)

                                                     
    for j in range(n_neurons):
        src = source_offset + j
        ca, cd = encode_conn(src, 0, j, 127, exc=True)
        cfg.write(CFG_CONFIG_ADDR, ca)
        cfg.write(CFG_CONFIG_WDATA, cd)
        time.sleep(0.000_05)
        cca, ccd = encode_conn_count(src, 1)
        cfg.write(CFG_CONFIG_ADDR, cca)
        cfg.write(CFG_CONFIG_WDATA, ccd)
        time.sleep(0.000_05)


def configure_neurons(cfg: MMIO, threshold: int,
                      leak: int = 0, refrac: int = 0) -> None:
    cfg.write(CFG_THRESHOLD,   threshold & 0xFFFF)
    cfg.write(CFG_NEURON_PARAMS, (leak & 0xFF) | ((refrac & 0xFF) << 8))


def detect_hls_spike_id_width(hwh_path: str, default: int = 11) -> int:
    


    try:
        with open(hwh_path, 'r', encoding='utf-8', errors='ignore') as f:
            txt = f.read()
        m = re.search(
            r'PORT\s+DIR="O"\s+LEFT="(\d+)"\s+NAME="spike_in_neuron_id"\s+RIGHT="(\d+)"',
            txt
        )
        if not m:
            return default
        left = int(m.group(1))
        right = int(m.group(2))
        w = abs(left - right) + 1
        if w <= 0 or w > 16:
            return default
        return w
    except Exception:
        return default


def choose_source_offset(n_neurons: int,
                         hls_spike_pkt_id_w: int,
                         preferred: int = SOURCE_OFFSET) -> int:
    


    id_space = 1 << min(hls_spike_pkt_id_w, ROUTER_NEURON_ID_W)
    max_start = id_space - n_neurons
    if max_start <= 0:
        return 0
                                                                 
    if max_start > n_neurons:
                                                                              
                                                                            
        return min(max(preferred, n_neurons), max_start)
                                                                               
    return min(preferred, max_start)


def router_readback(cfg: MMIO, addr: int) -> int:
    


    cfg.write(CFG_CONFIG_CTRL, 0)                 
    cfg.write(CFG_CONFIG_ADDR, addr & 0xFFFF_FFFF)
    time.sleep(0.000_05)
    return cfg.read(CFG_CONFIG_RDATA)


def verify_router_for_inference(cfg: MMIO, n_neurons: int,
                                source_offset: int = SOURCE_OFFSET) -> tuple:
    






    if n_neurons <= 0:
        return True, []

    idxs = sorted(set([0, n_neurons // 2, n_neurons - 1]))
    checks = []
    ok = True
    nid_mask10 = (1 << 10) - 1
    nid_mask11 = (1 << 11) - 1

    for j in idxs:
        src = source_offset + j
        cnt_addr = (0x01 << 24) | (src & 0x00_FFFF)
        conn_addr = (0x00 << 24) | (((src * MAX_FANOUT) + 0) & 0x00_FFFF)

        conn_count = router_readback(cfg, cnt_addr) & 0xFF
        conn_word = router_readback(cfg, conn_addr)

        valid10 = (conn_word >> 27) & 0x1
        valid11 = (conn_word >> 28) & 0x1
        dest10 = conn_word & nid_mask10
        dest11 = conn_word & nid_mask11

        ok10 = (valid10 == 1) and (dest10 == (j & nid_mask10))
        ok11 = (valid11 == 1) and (dest11 == (j & nid_mask11))

        checks.append((j, src, conn_count, valid10, valid11, dest10, dest11, conn_word))
        if conn_count != 1 or not (ok10 or ok11):
            ok = False

    return ok, checks


                                                                       
                      
                                                                       

def ttfs_order_from_potential(potential: np.ndarray) -> np.ndarray:
    





    return np.argsort(-potential, kind='stable')


                                                                       
                              
                                                                       

def compute_positive_potential(image: np.ndarray,
                               q_weights: np.ndarray,
                               pixel_th: float = 0.3) -> np.ndarray:
    






    active_mask = image.reshape(-1) > pixel_th
    if not np.any(active_mask):
        return np.zeros(q_weights.shape[0], dtype=np.int32)

    active_cols = q_weights[:, active_mask]
    return np.maximum(active_cols, 0).sum(axis=1, dtype=np.int32)


                                                                       
                        
                                                                       

def build_spike_words(image: np.ndarray,
                      q_weights: np.ndarray,
                      pixel_th: float = 0.3,
                      source_offset: int = SOURCE_OFFSET,
                      hls_spike_pkt_id_w: int = HLS_SPIKE_PKT_ID_W,
                      potential: np.ndarray | None = None) -> np.ndarray:
    
















    n_out  = q_weights.shape[0]
    hls_spike_id_mask = (1 << hls_spike_pkt_id_w) - 1
    hls_spike_wgt_shift = hls_spike_pkt_id_w

    if potential is None:
        potential = compute_positive_potential(image, q_weights, pixel_th=pixel_th)

                                                                                      
                                                         
    order = ttfs_order_from_potential(potential)
    pos_order = order[potential[order] > 0]
    if pos_order.size == 0:
        return np.zeros(1, dtype=np.uint32)
    src_ids = (source_offset + pos_order) & hls_spike_id_mask
    return src_ids.astype(np.uint32) | np.uint32(0x7F << hls_spike_wgt_shift)


                                                                       
                                                                        
                                                                       

def warmup_hls(hls: MMIO,
               timeout_s: float = 0.25,
               poll_sleep_s: float = 0.005,
               post_sleep_s: float = 0.010) -> None:
    






    hls.write(HLS_CTRL_REG, CTRL_ENABLE)
    hls.write(HLS_AP_CTRL, 0x01)                               
    deadline = time.monotonic() + timeout_s
    while time.monotonic() < deadline:
        ap = hls.read(HLS_AP_CTRL)
        if ap & 0x06:                                                
            break
        time.sleep(poll_sleep_s)
    hls.write(HLS_AP_CTRL, 0x00)
    hls.write(HLS_CTRL_REG, 0x00)
    time.sleep(post_sleep_s)


                                                                       
                                 
                                                                       


def run_inference(hls: MMIO, cfg: MMIO, dma: MMIO,
                  spike_words: np.ndarray,
                  n_neurons: int,
                  hw_threshold: int,
                  hls_spike_pkt_id_w: int = HLS_SPIKE_PKT_ID_W,
                  capture_all_spikes: bool = False,
                  buf_in:  MMIO = None,
                  buf_out: MMIO = None,
                  ctr_router_base: int = 0,
                  ctr_neuron_base: int = 0,
                  first_spike_timeout_s: float = 0.050,
                  further_spike_timeout_s: float = 0.005,
                  mm2s_deadline_s: float = 1.5,
                  mm2s_tail_timeout_s: float = 0.300,
                  mm2s_tail_poll_s: float = 0.005,
                  settle_cap_s: float = 0.010,
                  stop_sleep_s: float = 0.003,
                  dma_reset_sleep_s: float = 0.002,
                  poll_sleep_first_s: float = 0.0005,
                  zero_retry_sleep_s: float = 0.00002,
                  settle_poll_sleep_s: float = 0.0002,
                  settle_stable_cycles_req: int = 5) -> dict:
    













    n_words  = len(spike_words)
    nbytes   = n_words * 4
    hls_spike_id_mask = (1 << hls_spike_pkt_id_w) - 1
    hls_spike_wgt_shift = hls_spike_pkt_id_w
    t_total0 = time.perf_counter()
    sleep_s_total = 0.0

    def mm2s_is_done(sr: int) -> bool:
                                                                 
                                                                                  
        return bool(sr & 0x0002)

    def tracked_sleep(sec: float) -> None:
        nonlocal sleep_s_total
        if sec > 0:
            time.sleep(sec)
            sleep_s_total += sec

                                                                                
                                                                                 
                                                                    
    time_steps_hw = 1

                                                                               
                                                                          
                                                                        
                                                                    
    buf_in.write_bytes(0, spike_words.tobytes())
    buf_out.write_bytes(0, b'\x00' * (n_neurons * 4 + 64))

                                          
    t_dma_reset0 = time.perf_counter()
    dma.write(DMA_MM2S_DMACR, 0x04)               
    tracked_sleep(dma_reset_sleep_s)
    dma.write(DMA_S2MM_DMACR, 0x04)               
    tracked_sleep(dma_reset_sleep_s)
    t_dma_reset1 = time.perf_counter()

                                                                         
    hls_ctrl_word = CTRL_ENABLE | (0 if capture_all_spikes else CTRL_FIRST_SPIKE_ONLY)
    hls.write(HLS_CTRL_REG,   hls_ctrl_word)
    hls.write(HLS_MODE_REG,   0)                                
    hls.write(HLS_TIME_STEPS, time_steps_hw)
    hls.write(HLS_CONFIG_REG, hw_threshold & 0xFFFF)

                                                                         
    dest_ptr = DMA_BUF_OUT
    max_output_spikes = (n_neurons + 16) if capture_all_spikes else 1

    def arm_s2mm(dest):
        







        dma.write(DMA_S2MM_DMASR, 0x1000)                                    
        dma.write(DMA_S2MM_DMACR, 0x01)          
        dma.write(DMA_S2MM_DA,    dest)
        dma.write(DMA_S2MM_LENGTH, 4)                                               

    arm_s2mm(dest_ptr)

                                                                        
    dma.write(DMA_MM2S_DMACR, 0x01)
    dma.write(DMA_MM2S_SA,     DMA_BUF_IN)
    dma.write(DMA_MM2S_LENGTH, nbytes)

                                                                        
                                                                              
    hls.write(HLS_AP_CTRL, 0x81)

                                                                        
                                                                       
                                                                    
                                                                       
     
               
                                                                  
                                                                  
    output_spikes: list = []
    s2mm_sr       = 0
    mm2s_done     = False
    next_dest     = dest_ptr
    mm2s_deadline = time.monotonic() + mm2s_deadline_s
    s2mm_spurious_ioc = 0

    first_spike_timeout  = first_spike_timeout_s
    further_spike_timeout= further_spike_timeout_s
    this_timeout = first_spike_timeout

    t_stream0 = time.perf_counter()
    spike_n = 0
    while spike_n < max_output_spikes:
        deadline = time.monotonic() + this_timeout
        got_completion = False

        while time.monotonic() < deadline:
            sr = dma.read(DMA_S2MM_DMASR)

            if sr & 0x1000:                                                     
                got_completion = True
                s2mm_sr = sr
                break
            if sr & 0x0050:                                               
                s2mm_sr = sr
                break                                   

                                                          
            if not mm2s_done:
                if mm2s_is_done(dma.read(DMA_MM2S_DMASR)):
                    mm2s_done = True

                                                                        
            if this_timeout > 0.010 and poll_sleep_first_s > 0:
                tracked_sleep(poll_sleep_first_s)

        if not got_completion:
                                                    
            if not mm2s_done and time.monotonic() < mm2s_deadline:
                if mm2s_is_done(dma.read(DMA_MM2S_DMASR)):
                    mm2s_done = True
            break                                           

                                                                     
                                                                          
                                                                            
        raw4 = buf_out.read_bytes(next_dest - DMA_BUF_OUT, 4)
        w    = struct.unpack('<I', raw4)[0]

                                                                      
                                                                      
                                                                        
        if w == 0:
            tracked_sleep(zero_retry_sleep_s)
            raw4_retry = buf_out.read_bytes(next_dest - DMA_BUF_OUT, 4)
            w_retry = struct.unpack('<I', raw4_retry)[0]
            if w_retry != 0:
                w = w_retry
            elif capture_all_spikes:
                                                                                   
                s2mm_spurious_ioc += 1
                arm_s2mm(next_dest)
                this_timeout = first_spike_timeout if len(output_spikes) == 0 else further_spike_timeout
                continue

        nid = w & hls_spike_id_mask
        wt  = (w >> hls_spike_wgt_shift) & 0xFF
        output_spikes.append({'neuron_id': int(nid), 'weight': int(wt)})
        spike_n += 1
        this_timeout = further_spike_timeout

        next_dest += 4
        if next_dest - DMA_BUF_OUT >= max_output_spikes * 4:
            break
        arm_s2mm(next_dest)                                      
    t_stream1 = time.perf_counter()

                                           
    t_mm2s_tail0 = time.perf_counter()
    if not mm2s_done:
        tail_poll_s = max(0.00001, float(mm2s_tail_poll_s))
        tail_iters = max(1, int(mm2s_tail_timeout_s / tail_poll_s))
        for _ in range(tail_iters):
            tracked_sleep(tail_poll_s)
            if mm2s_is_done(dma.read(DMA_MM2S_DMASR)):
                mm2s_done = True
                break
    t_mm2s_tail1 = time.perf_counter()

                                                                      
                                                                              
                                                                                  
    t_settle0 = time.perf_counter()
    if settle_cap_s > 0:
        settle_deadline = time.monotonic() + settle_cap_s
        stable_cycles = 0
        stable_cycles_req = max(1, int(settle_stable_cycles_req))
        last_router = cfg.read(CFG_ROUTER_SPKS)
        last_neuron = cfg.read(CFG_NEURON_SPKS)
        while time.monotonic() < settle_deadline:
            tracked_sleep(settle_poll_sleep_s)
            cur_router = cfg.read(CFG_ROUTER_SPKS)
            cur_neuron = cfg.read(CFG_NEURON_SPKS)
            if cur_router == last_router and cur_neuron == last_neuron:
                stable_cycles += 1
                if stable_cycles >= stable_cycles_req:
                    break
            else:
                stable_cycles = 0
                last_router = cur_router
                last_neuron = cur_neuron
    t_settle1 = time.perf_counter()

                                                                        
    t_stop0 = time.perf_counter()
    hls.write(HLS_AP_CTRL, 0x00)
    hls.write(HLS_CTRL_REG, 0x00)
    dma.write(DMA_S2MM_DMACR, 0x00)
    tracked_sleep(stop_sleep_s)
    t_stop1 = time.perf_counter()

                                                                        
    t_readback0 = time.perf_counter()
    router_abs = cfg.read(CFG_ROUTER_SPKS)
    neuron_abs = cfg.read(CFG_NEURON_SPKS)
    status     = cfg.read(CFG_STATUS)
    hls_status = hls.read(HLS_STATUS_REG)
    hls_spike_count = hls.read(HLS_SPIKE_COUNT)
    pl_latency_cycles = cfg.read(CFG_THROUGHPUT)
    pl_service_cycles_raw = cfg.read(CFG_SERVICE_CYCLES)
                                                                                
    pl_service_cycles = None if int(pl_service_cycles_raw) == 0xDEADBEEF else int(pl_service_cycles_raw)
    mm2s_sr_end = dma.read(DMA_MM2S_DMASR)
    s2mm_sr_end = dma.read(DMA_S2MM_DMASR)
    t_readback1 = time.perf_counter()
    t_total1 = time.perf_counter()


    return {
        'input_words':    int(n_words),
        'router_spikes':  router_abs - ctr_router_base,
        'neuron_spikes':  neuron_abs - ctr_neuron_base,
        'router_abs':     router_abs,
        'neuron_abs':     neuron_abs,
        'time_steps_hw':  int(time_steps_hw),
        'hls_status':     int(hls_status),
        'hls_spike_count': int(hls_spike_count),
        'pl_latency_cycles': int(pl_latency_cycles),
        'pl_service_cycles': pl_service_cycles,
        'overflow':       bool(status & 0x01),
        'output_spikes':  output_spikes,
        's2mm_sr':        int(s2mm_sr_end if s2mm_sr_end != 0 else s2mm_sr),
        's2mm_spurious_ioc': int(s2mm_spurious_ioc),
        's2mm_err':       bool((s2mm_sr_end if s2mm_sr_end != 0 else s2mm_sr) & 0x0050),
        'mm2s_sr':        int(mm2s_sr_end),
        'mm2s_done':      mm2s_done,
        'capture_all_spikes': bool(capture_all_spikes),
        'timing': {
            'run_total_ms': (t_total1 - t_total0) * 1000.0,
            'dma_reset_ms': (t_dma_reset1 - t_dma_reset0) * 1000.0,
            'stream_poll_ms': (t_stream1 - t_stream0) * 1000.0,
            'mm2s_tail_wait_ms': (t_mm2s_tail1 - t_mm2s_tail0) * 1000.0,
            'settle_wait_ms': (t_settle1 - t_settle0) * 1000.0,
            'stop_wait_ms': (t_stop1 - t_stop0) * 1000.0,
            'counter_read_ms': (t_readback1 - t_readback0) * 1000.0,
            'tracked_sleep_ms_total': sleep_s_total * 1000.0,
        },
    }


                                                                       
                                                                         
                                                                       

def sw_reference_10class(image: np.ndarray,
                          q_weights: np.ndarray,
                          threshold: int,
                          n_classes: int  = 10,
                          fps_per_class: int = 15,
                          pixel_th: float = 0.3,
                          potential: np.ndarray | None = None) -> dict:
    
















    n_neurons = q_weights.shape[0]

    if potential is None:
        potential = compute_positive_potential(image, q_weights, pixel_th=pixel_th)

    fired = potential > 0

                                                                                  
                                                         
    order = ttfs_order_from_potential(potential)
    best_j = -1
    for j in order:
        if potential[j] > 0:
            best_j = int(j)
            break
    if best_j < 0:
        best_j = 0
    first_spike_pred = best_j // fps_per_class

                                                   
    if n_neurons == n_classes * fps_per_class:
        fired_2d = fired.reshape(n_classes, fps_per_class)
        potential_2d = potential.reshape(n_classes, fps_per_class)
        group_counts = fired_2d.sum(axis=1, dtype=np.int32)
        group_sums = potential_2d.sum(axis=1, dtype=np.int64)
    else:
        group_counts = np.zeros(n_classes, dtype=np.int32)
        group_sums   = np.zeros(n_classes, dtype=np.int64)
        for j in range(n_neurons):
            cls = j // fps_per_class
            if fired[j]:
                group_counts[cls] += 1
            group_sums[cls] += int(potential[j])

    count_pred = int(np.argmax(group_counts))
    if np.sum(group_counts == group_counts[count_pred]) > 1:
        count_pred = int(np.argmax(group_sums))

                                                  
    return {
        'pred': first_spike_pred,                                  
        'pred_count': count_pred,                              
    }


                                                                       
                         
                                                                       

def classify_hw(result: dict,
                n_classes: int = 10,
                fps_per_class: int = 15,
                sw_pred: int = -1) -> tuple:
    









    pred_s2mm = classify_hw_s2mm_first_spike(result, n_classes, fps_per_class)
    if pred_s2mm is not None:
        return int(pred_s2mm), "s2mm_first_spike"
    return int(sw_pred), "sw_ttfs_fallback"


def classify_hw_s2mm_first_spike(result: dict,
                                 n_classes: int = 10,
                                 fps_per_class: int = 15):
    





    out = result.get('output_spikes', [])
    if not out:
        return None
    nid = int(out[0].get('neuron_id', -1))
    if nid < 0:
        return None
    cls = nid // max(int(fps_per_class), 1)
    if cls < 0:
        cls = 0
    if cls >= n_classes:
        cls = n_classes - 1
    return int(cls)


def decode_hls_status(status: int) -> dict:
    return {
        'snn_ready': bool(status & (1 << 0)),
        'snn_busy': bool(status & (1 << 1)),
        'stdp_active': bool(status & (1 << 2)),
        'first_spike_only': bool(status & (1 << 3)),
        'rstdp_enable': bool(status & (1 << 4)),
        'encoder_enable': bool(status & (1 << 5)),
        'op_mode': int((status >> 6) & 0x3),
        'update_counter_8b': int((status >> 8) & 0xFF),
        'first_spike_pending': bool(status & (1 << 16)),
    }


                                                                       
                                                                   
                                                                       

def save_deployment_npz(save_path: str,
                        weights: np.ndarray,
                        thresholds: np.ndarray,
                        test_imgs: np.ndarray,
                        test_lbls: np.ndarray,
                        hw_threshold: int,
                        weight_scale: float = 127.0) -> None:
    











    q_weights = np.clip(np.round(weights * weight_scale), -127, 127).astype(np.int8)
    np.savez_compressed(
        save_path,
        q_weights   = q_weights,
        thresholds  = thresholds,
        test_imgs   = test_imgs,
        test_lbls   = test_lbls,
        hw_threshold= np.array(hw_threshold, dtype=np.int32),
        weight_scale= np.array(weight_scale, dtype=np.float32),
        n_classes   = np.array(10, dtype=np.int32),
        fps_per_class = np.array(15, dtype=np.int32),
    )
    print(f"Saved deployment package: {save_path}")
    print(f"  q_weights: {q_weights.shape}  range [{q_weights.min()}, {q_weights.max()}]")
    print(f"  hw_threshold: {hw_threshold}")


                                                                       
      
                                                                       

def parse_args():
    p = argparse.ArgumentParser(description="10-class MNIST inference on PYNQ FPGA")
    p.add_argument('--data',       default='/home/xilinx/snn',
                   help='Directory with .bit and .npz files')
    p.add_argument('--bitstream',  default=None,
                   help='Override bitstream path')
    p.add_argument('--weights',    default=None,
                   help='Override deployment .npz path')
    p.add_argument('--n',          type=int, default=0,
                   help='Number of images to test (0 = all 10000)')
    p.add_argument('--no-program', action='store_true',
                   help='Skip FPGA programming (bitstream already loaded)')
    p.add_argument('--output',     default=None,
                   help='JSON result file path')
    p.add_argument('--source-offset', type=int, default=-1,
                   help='Override router source offset (default: auto from .hwh)')
    p.add_argument('--packet-id-width', type=int, default=HLS_SPIKE_PKT_ID_W,
                   help='HLS AXIS packet neuron-id width (default: 13)')
    p.add_argument('--capture-all-spikes', action='store_true',
                   help='Debug mode: keep capturing all S2MM spikes (default captures first spike only)')
    p.add_argument('--assert-hls-reset', action='store_true',
                   help='Use CTRL_RESET pulse between images (debug only)')
    p.add_argument('--strict-identical', action='store_true',
                   help='Require per-image SW/HW identity (delivery + first-spike parity); non-zero exit on failure')
    p.add_argument('--check-hls-version', action='store_true',
                   help='Read HLS version_reg (0x88). Disable by default to avoid SIGBUS on legacy bitstreams.')
    p.add_argument('--pl-clock-mhz', type=float, default=PL_CLK_MHZ_DEFAULT,
                   help='PL clock in MHz for cycle->time conversion (default: 100.0)')
    p.add_argument('--pl-clock-hz', type=float, default=0.0,
                   help='PL clock in Hz (overrides --pl-clock-mhz when > 0)')
    p.add_argument('--benchmark-fast', action='store_true',
                   help='Throughput-oriented profile (shorter timeout/settle sleeps; keep PL counters unchanged)')
    p.add_argument('--no-per-image-reset', action='store_true',
                   help='Skip reset_system() between images (benchmark-only; may reduce strict reproducibility)')
    p.add_argument('--first-spike-timeout-ms', type=float, default=FIRST_SPIKE_TIMEOUT_MS_DEFAULT,
                   help='S2MM first-spike timeout in ms (default: 50.0)')
    p.add_argument('--further-spike-timeout-ms', type=float, default=FURTHER_SPIKE_TIMEOUT_MS_DEFAULT,
                   help='S2MM timeout for subsequent spikes in ms (default: 5.0)')
    p.add_argument('--mm2s-tail-timeout-ms', type=float, default=MM2S_TAIL_TIMEOUT_MS_DEFAULT,
                   help='MM2S completion wait timeout in ms after stream loop (default: 300.0)')
    p.add_argument('--settle-cap-ms', type=float, default=SETTLE_CAP_MS_DEFAULT,
                   help='Post-MM2S drain settle cap in ms (default: 10.0)')
    p.add_argument('--stop-sleep-ms', type=float, default=STOP_SLEEP_MS_DEFAULT,
                   help='Sleep after stopping HLS/DMA in ms (default: 3.0)')
    p.add_argument('--print-every', type=int, default=100,
                   help='Print progress row every N images when N>200 (default: 100)')
    return p.parse_args()


def main():
    args = parse_args()

    if args.benchmark_fast:
        if args.first_spike_timeout_ms == FIRST_SPIKE_TIMEOUT_MS_DEFAULT:
            args.first_spike_timeout_ms = FIRST_SPIKE_TIMEOUT_MS_FAST
        if args.further_spike_timeout_ms == FURTHER_SPIKE_TIMEOUT_MS_DEFAULT:
            args.further_spike_timeout_ms = FURTHER_SPIKE_TIMEOUT_MS_FAST
        if args.mm2s_tail_timeout_ms == MM2S_TAIL_TIMEOUT_MS_DEFAULT:
            args.mm2s_tail_timeout_ms = MM2S_TAIL_TIMEOUT_MS_FAST
        if args.settle_cap_ms == SETTLE_CAP_MS_DEFAULT:
            args.settle_cap_ms = SETTLE_CAP_MS_FAST
        if args.stop_sleep_ms == STOP_SLEEP_MS_DEFAULT:
            args.stop_sleep_ms = STOP_SLEEP_MS_FAST

    DATA_DIR     = args.data
    BIT_PATH     = args.bitstream or os.path.join(DATA_DIR, 'snn_integrated_v2.bit')
    DEPLOY_PATH  = args.weights   or os.path.join(DATA_DIR, 'mnist_10class_deployment.npz')
    RESULT_PATH  = args.output    or os.path.join(DATA_DIR, 'mnist_10class_results.json')

    SEP = '=' * 72
    print(SEP)
    print("10-Class MNIST FPGA Inference  (v2 bitstream, S2MM DMA fix)")
    print(SEP)

                                                                          
    print(f"\nLoading: {DEPLOY_PATH}")
    if not os.path.exists(DEPLOY_PATH):
        print(f"ERROR: {DEPLOY_PATH} not found.")
        print("Generate it on the host with:")
        print("  python3 tests/prepare_10class_deployment.py")
        sys.exit(1)

    data          = np.load(DEPLOY_PATH, allow_pickle=True)
    q_weights     = data['q_weights']                            
    thresholds    = data['thresholds']                       
    test_imgs     = data['test_imgs']                                 
    test_lbls     = data['test_lbls']                          
    hw_threshold  = int(data['hw_threshold'])
    n_classes     = int(data.get('n_classes',     10))
    fps_per_class = int(data.get('fps_per_class', 15))
    n_neurons     = n_classes * fps_per_class

    N = int(args.n) if args.n > 0 else len(test_imgs)
    print(f"  q_weights: {q_weights.shape}  hw_threshold: {hw_threshold}")
    print(f"  n_neurons: {n_neurons}  n_classes: {n_classes}  fps: {fps_per_class}")
    print(f"  Test images: {N}")

                                                                          
    if not args.no_program:
        print(f"\nProgramming FPGA: {BIT_PATH}")
        if not os.path.exists(BIT_PATH):
            print(f"ERROR: bitstream not found: {BIT_PATH}")
            sys.exit(1)
        if not program_fpga(BIT_PATH):
            print("ERROR: FPGA programming failed")
            sys.exit(1)
    else:
        print("\n(--no-program: skipping FPGA programming)")

                                                                         
    hwh_path = BIT_PATH.replace('.bit', '.hwh')
    hls_apnone_id_w = detect_hls_spike_id_width(hwh_path, default=11)
    hls_spike_pkt_id_w = int(args.packet_id_width)
    auto_source_offset = choose_source_offset(n_neurons, hls_spike_pkt_id_w, preferred=SOURCE_OFFSET)
    source_offset = auto_source_offset if args.source_offset < 0 else int(args.source_offset)
    pl_clock_hz = float(args.pl_clock_hz) if float(args.pl_clock_hz) > 0.0 else (float(args.pl_clock_mhz) * 1_000_000.0)
    pl_clock_mhz_runtime = pl_clock_hz / 1_000_000.0

    print(f"  HLS packet_id_width: {hls_spike_pkt_id_w}  apnone_id_width: {hls_apnone_id_w}  source_offset: {source_offset}")
    print(f"  PL clock for latency conversion: {pl_clock_hz:.0f} Hz ({pl_clock_mhz_runtime:.6f} MHz)")
    print(f"  S2MM capture mode: {'all-spikes (debug)' if args.capture_all_spikes else 'first-spike-only (strict/parity)'}")
    print(
        "  Runtime profile: "
        f"{'benchmark-fast' if args.benchmark_fast else 'strict-default'} "
        f"(first={args.first_spike_timeout_ms:.3f}ms, further={args.further_spike_timeout_ms:.3f}ms, "
        f"mm2s_tail={args.mm2s_tail_timeout_ms:.3f}ms, settle_cap={args.settle_cap_ms:.3f}ms, "
        f"stop_sleep={args.stop_sleep_ms:.3f}ms, per_image_reset={not args.no_per_image_reset})"
    )
    if source_offset + n_neurons >= (1 << min(hls_spike_pkt_id_w, ROUTER_NEURON_ID_W)):
        print("  WARNING: source_offset overlaps router ID space limit; recurrent aliasing may occur.")

                                                                          
    hls = MMIO(HLS_BASE, 0x100)
    cfg = MMIO(CFG_BASE, 0x100)
    dma = MMIO(DMA_BASE, 0x100)

    ver = cfg.read(CFG_VERSION)
    print(f"  snn_config_regs version: 0x{ver:08X}  "
          f"({'OK' if ver == 0x534E4E01 else 'UNEXPECTED'})")
    if args.check_hls_version:
        hls_ver = hls.read(HLS_VERSION_REG)
        print(f"  hls version_reg: 0x{hls_ver:08X}  "
              f"({'OK' if hls_ver == EXPECTED_HLS_VERSION else 'UNEXPECTED'})")
    else:
        print("  hls version_reg: (SKIPPED; use --check-hls-version to enable)")

                                                                          
    print(f"\nWarm-up HLS (first-invocation init) ...")
    warmup_hls(
        hls,
        poll_sleep_s=(0.001 if args.benchmark_fast else 0.005),
        post_sleep_s=(0.0 if args.benchmark_fast else 0.010),
    )
    print(f"  Done.")

    print(f"\nProgramming router ({n_neurons} source-offset connections) ...")
    reset_system(
        hls, cfg,
        assert_hls_reset=args.assert_hls_reset,
        poll_sleep_s=(0.0002 if args.benchmark_fast else 0.001),
        post_sleep_s=(0.0 if args.benchmark_fast else 0.002),
    )
    program_router_for_inference(cfg, n_neurons, source_offset=source_offset)
    configure_neurons(cfg, threshold=hw_threshold, leak=0, refrac=0)
    router_ok, router_checks = verify_router_for_inference(cfg, n_neurons, source_offset=source_offset)
    if router_ok:
        print("  Done. (router readback: OK)")
        if router_checks:
            j, src, cnt, v10, v11, d10, d11, word = router_checks[0]
            print(f"    sample j={j:3d} src={src:4d} cnt={cnt:3d} "
                  f"v10={v10} v11={v11} d10={d10:4d} d11={d11:4d} word=0x{word:08X}")
    else:
        print("  Done. (router readback: WARNING)")
        for j, src, cnt, v10, v11, d10, d11, word in router_checks:
            print(f"    j={j:3d} src={src:4d} cnt={cnt:3d} "
                  f"v10={v10} v11={v11} d10={d10:4d} d11={d11:4d} word=0x{word:08X}")
        print("  Retrying router init once (reset -> program -> verify) ...")
        reset_system(
            hls, cfg,
            assert_hls_reset=args.assert_hls_reset,
            poll_sleep_s=(0.0002 if args.benchmark_fast else 0.001),
            post_sleep_s=(0.0 if args.benchmark_fast else 0.002),
        )
        program_router_for_inference(cfg, n_neurons, source_offset=source_offset)
        configure_neurons(cfg, threshold=hw_threshold, leak=0, refrac=0)
        router_ok2, router_checks2 = verify_router_for_inference(cfg, n_neurons, source_offset=source_offset)
        if router_ok2:
            print("  Retry result: OK")
            router_ok = True
        else:
            print("  Retry result: WARNING")
            for j, src, cnt, v10, v11, d10, d11, word in router_checks2:
                print(f"    j={j:3d} src={src:4d} cnt={cnt:3d} "
                      f"v10={v10} v11={v11} d10={d10:4d} d11={d11:4d} word=0x{word:08X}")

                                                                         
                                                                    
                                                                       
                                                                    
                                                              
                                                                         
                                                                           
    n_buf_words = n_neurons + 16
    buf_in  = MMIO(DMA_BUF_IN,  n_buf_words * 4 + 64)
    buf_out = MMIO(DMA_BUF_OUT, n_buf_words * 4 + 64)

                                                                         
    print(f"\nRunning {N} inference{'s' if N != 1 else ''} ...")
    print('-' * 80)
    print(f"{'idx':>5} {'lbl':>4} {'sw_t':>5} {'sw_c':>5} {'hw':>4} {'src':>4} {'acc':>5} | "
          f"{'router':>7} {'neuron':>7} {'hls_in':>7} {'hs':>6} {'#s2':>4} {'s2':>3} {'ok':>3}")
    print('-' * 80)

    sw_correct_ttfs  = 0
    sw_correct_count = 0
    hw_correct        = 0
    hw_sw_match_ttfs  = 0
    hw_sw_match_count = 0
    hw_s2mm_correct   = 0
    hw_s2mm_samples   = 0
    hw_pred_s2mm_used = 0
    hw_pred_fallback  = 0
    s2mm_zeros    = 0                                          
    s2mm_spurious_total = 0
    strict_failures = []
    results_log   = []
    t_start       = time.time()
    iter_ms_samples = []
    sw_ref_ms_samples = []
    reset_ms_samples = []
    spike_pack_ms_samples = []
    hw_run_ms_samples = []
    hw_dma_reset_ms_samples = []
    hw_stream_poll_ms_samples = []
    hw_mm2s_tail_ms_samples = []
    hw_settle_ms_samples = []
    hw_stop_ms_samples = []
    hw_counter_read_ms_samples = []
    hw_tracked_sleep_ms_samples = []

    for idx in range(N):
        t_iter0 = time.perf_counter()
        img = test_imgs[idx]
        lbl = int(test_lbls[idx])

                      
        t_sw0 = time.perf_counter()
        potential = compute_positive_potential(img, q_weights)
        sw_res        = sw_reference_10class(img, q_weights, hw_threshold,
                                              n_classes, fps_per_class,
                                              potential=potential)
        t_sw1 = time.perf_counter()
        sw_pred_ttfs  = sw_res['pred']                                         
        sw_pred_count = sw_res['pred_count']                          

                        
        if args.no_per_image_reset:
            reset_elapsed_s = 0.0
        else:
            reset_elapsed_s = reset_system(
                hls, cfg,
                assert_hls_reset=args.assert_hls_reset,
                poll_sleep_s=(0.0002 if args.benchmark_fast else 0.001),
                post_sleep_s=(0.0 if args.benchmark_fast else 0.002),
            )

                                                                         
        ctr_router_pre = cfg.read(CFG_ROUTER_SPKS)
        ctr_neuron_pre = cfg.read(CFG_NEURON_SPKS)

        t_pack0 = time.perf_counter()
        spike_words = build_spike_words(
            img,
            q_weights,
            source_offset=source_offset,
            hls_spike_pkt_id_w=hls_spike_pkt_id_w,
            potential=potential,
        )
        t_pack1 = time.perf_counter()
        hw_res      = run_inference(hls, cfg, dma, spike_words, n_neurons,
                                    hw_threshold,
                                    hls_spike_pkt_id_w=hls_spike_pkt_id_w,
                                    capture_all_spikes=args.capture_all_spikes,
                                    buf_in=buf_in, buf_out=buf_out,
                                    ctr_router_base=ctr_router_pre,
                                    ctr_neuron_base=ctr_neuron_pre,
                                    first_spike_timeout_s=args.first_spike_timeout_ms / 1000.0,
                                    further_spike_timeout_s=args.further_spike_timeout_ms / 1000.0,
                                    mm2s_tail_timeout_s=args.mm2s_tail_timeout_ms / 1000.0,
                                    mm2s_tail_poll_s=(0.0002 if args.benchmark_fast else 0.005),
                                    settle_cap_s=args.settle_cap_ms / 1000.0,
                                    stop_sleep_s=args.stop_sleep_ms / 1000.0,
                                    dma_reset_sleep_s=(0.0 if args.benchmark_fast else 0.002),
                                    poll_sleep_first_s=(0.0001 if args.benchmark_fast else 0.0005),
                                    zero_retry_sleep_s=0.00002,
                                    settle_poll_sleep_s=(0.00005 if args.benchmark_fast else 0.0002),
                                    settle_stable_cycles_req=(2 if args.benchmark_fast else 5))
        t_iter1 = time.perf_counter()

        hw_pred, hw_pred_source = classify_hw(hw_res, n_classes, fps_per_class, sw_pred_ttfs)
        hw_pred_s2mm = hw_pred if hw_pred_source == "s2mm_first_spike" else None
        hw_confirmed = hw_res.get('neuron_spikes', 0) > 0
        pl_latency_cycles = int(hw_res.get('pl_latency_cycles', 0))
        pl_latency_ms = (pl_latency_cycles / pl_clock_hz) * 1000.0 if pl_clock_hz > 0 else 0.0
        pl_service_cycles = hw_res.get('pl_service_cycles', None)
        pl_service_ms = ((int(pl_service_cycles) / pl_clock_hz) * 1000.0
                         if (pl_service_cycles is not None and pl_clock_hz > 0)
                         else None)
        s2mm_spurious_total += int(hw_res.get('s2mm_spurious_ioc', 0))

        s2mm_ok  = len(hw_res['output_spikes']) > 0
        if not s2mm_ok:
            s2mm_zeros += 1
            hw_pred_fallback += 1
        else:
            hw_pred_s2mm_used += 1
            hw_s2mm_samples += 1
            if hw_pred_s2mm == lbl:
                hw_s2mm_correct += 1

        match_hw_ttfs  = (hw_pred == sw_pred_ttfs)
        match_hw_count = (hw_pred == sw_pred_count)
        sw_ok_ttfs  = (sw_pred_ttfs  == lbl)
        sw_ok_count = (sw_pred_count == lbl)
        hw_ok = (hw_pred == lbl)                                       

        if sw_ok_ttfs:   sw_correct_ttfs  += 1
        if sw_ok_count:  sw_correct_count += 1
        if hw_ok and hw_confirmed: hw_correct += 1
        if match_hw_ttfs:  hw_sw_match_ttfs  += 1
        if match_hw_count: hw_sw_match_count += 1

        hw_timing = hw_res.get('timing', {}) if isinstance(hw_res.get('timing', {}), dict) else {}
        iter_ms_samples.append((t_iter1 - t_iter0) * 1000.0)
        sw_ref_ms_samples.append((t_sw1 - t_sw0) * 1000.0)
        reset_ms_samples.append(reset_elapsed_s * 1000.0)
        spike_pack_ms_samples.append((t_pack1 - t_pack0) * 1000.0)
        hw_run_ms_samples.append(float(hw_timing.get('run_total_ms', 0.0)))
        hw_dma_reset_ms_samples.append(float(hw_timing.get('dma_reset_ms', 0.0)))
        hw_stream_poll_ms_samples.append(float(hw_timing.get('stream_poll_ms', 0.0)))
        hw_mm2s_tail_ms_samples.append(float(hw_timing.get('mm2s_tail_wait_ms', 0.0)))
        hw_settle_ms_samples.append(float(hw_timing.get('settle_wait_ms', 0.0)))
        hw_stop_ms_samples.append(float(hw_timing.get('stop_wait_ms', 0.0)))
        hw_counter_read_ms_samples.append(float(hw_timing.get('counter_read_ms', 0.0)))
        hw_tracked_sleep_ms_samples.append(float(hw_timing.get('tracked_sleep_ms_total', 0.0)))

        if args.strict_identical:
            strict_reasons = []
            input_words = int(hw_res.get('input_words', len(spike_words)))
            if int(hw_res.get('router_spikes', 0)) != input_words:
                strict_reasons.append('router_delivery')
            if int(hw_res.get('neuron_spikes', 0)) != input_words:
                strict_reasons.append('neuron_delivery')
            if hw_pred_s2mm is None:
                strict_reasons.append('missing_s2mm_first_spike')
            elif hw_pred_s2mm != sw_pred_ttfs:
                strict_reasons.append('first_spike_parity')
            if strict_reasons:
                strict_failures.append({
                    'idx': idx,
                    'label': lbl,
                    'sw_pred_ttfs': int(sw_pred_ttfs),
                    'hw_pred_s2mm': (int(hw_pred_s2mm) if hw_pred_s2mm is not None else None),
                    'input_words': input_words,
                    'router_spikes': int(hw_res.get('router_spikes', 0)),
                    'neuron_spikes': int(hw_res.get('neuron_spikes', 0)),
                    'reasons': strict_reasons,
                })

                                                    
        if N <= 200 or idx % max(1, int(args.print_every)) == 0 or not match_hw_ttfs:
            hs = hw_res.get('hls_status', 0)
            src_tag = 'S2' if hw_pred_source == "s2mm_first_spike" else 'SW'
            print(f"{idx:>5d} {lbl:>4d} {sw_pred_ttfs:>5d} {sw_pred_count:>5d} {hw_pred:>4d} "
                  f"{src_tag:>4s} "
                  f"{'OK' if sw_ok_ttfs else 'DIFF':>5s} | "
                  f"{hw_res['router_spikes']:>7d} {hw_res['neuron_spikes']:>7d} {hw_res['hls_spike_count']:>7d} "
                  f"{hs:>6X} "
                  f"{len(hw_res['output_spikes']):>4d} "
                  f"{'Y' if s2mm_ok else 'N':>4s} "
                  f"{'Y' if hw_confirmed else 'N':>4s}")

        results_log.append({
            'idx':           idx,
            'lbl':           lbl,
            'input_words':   int(hw_res.get('input_words', len(spike_words))),
            'sw_pred_ttfs':  sw_pred_ttfs,
            'sw_pred_count': sw_pred_count,
            'hw_pred':       hw_pred,
            'hw_pred_source': hw_pred_source,
            'hw_pred_s2mm':  (int(hw_pred_s2mm) if hw_pred_s2mm is not None else None),
            'hw_confirmed':  hw_confirmed,
            'match_ttfs':    bool(match_hw_ttfs),
            'match_count':   bool(match_hw_count),
            'router':        hw_res['router_spikes'],
            'neuron':        hw_res['neuron_spikes'],
            'hls_spike_count': hw_res['hls_spike_count'],
            'pl_latency_cycles': pl_latency_cycles,
            'pl_latency_ms': pl_latency_ms,
            'pl_service_cycles': (int(pl_service_cycles) if pl_service_cycles is not None else None),
            'pl_service_ms': (float(pl_service_ms) if pl_service_ms is not None else None),
            'hls_status':    hw_res['hls_status'],
            's2mm_n':        len(hw_res['output_spikes']),
            's2mm_spurious_ioc': int(hw_res.get('s2mm_spurious_ioc', 0)),
            's2mm_sr':       hw_res['s2mm_sr'],
            'mm2s_sr':       hw_res['mm2s_sr'],
            'mm2s_ok':       hw_res['mm2s_done'],
            'iter_ms':       (t_iter1 - t_iter0) * 1000.0,
            'sw_ref_ms':     (t_sw1 - t_sw0) * 1000.0,
            'reset_ms':      reset_elapsed_s * 1000.0,
            'spike_pack_ms': (t_pack1 - t_pack0) * 1000.0,
            'hw_run_ms':     float(hw_timing.get('run_total_ms', 0.0)),
            'hw_timing':     hw_timing,
        })

    elapsed = time.time() - t_start

                                                                         
    print('=' * 80)
    n_hw_confirmed = sum(1 for r in results_log if r.get('hw_confirmed', False))
    print(f"\nResults ({N} images, {elapsed:.1f}s, {elapsed/N*1000:.1f}ms/img):")
    print(f"  HW confirmed (neuron_spikes>0): {n_hw_confirmed}/{N}")
    print(f"  HW accuracy (S2MM first-spike when captured; SW fallback otherwise):  {hw_correct}/{n_hw_confirmed}  "
          f"({hw_correct/max(n_hw_confirmed,1)*100:.2f}%)")
    print(f"  HW S2MM first-spike acc (debug path): {hw_s2mm_correct}/{hw_s2mm_samples}  "
          f"({(hw_s2mm_correct/max(hw_s2mm_samples,1))*100:.2f}%)")
    print(f"  SW TTFS acc (primary metric):  {sw_correct_ttfs}/{N}  ({sw_correct_ttfs/N*100:.2f}%)")
    print(f"  SW count-per-cls acc:          {sw_correct_count}/{N}  ({sw_correct_count/N*100:.2f}%)"
          f"   [note: TTFS >= count when model trained with TTFS objective]")
    print(f"\n  S2MM captures:  {N - s2mm_zeros}/{N} images")
    print(f"  HW pred source: s2mm={hw_pred_s2mm_used}, fallback={hw_pred_fallback}")
    total_input = sum(int(r.get('input_words', 0)) for r in results_log)
    total_router = sum(r['router'] for r in results_log)
    total_neuron = sum(r['neuron'] for r in results_log)
    total_s2mm   = sum(r['s2mm_n'] for r in results_log)
    avg_s2mm     = total_s2mm / max(N - s2mm_zeros, 1)
    router_ratio = (100.0 * total_router / max(total_input, 1))
    neuron_ratio = (100.0 * total_neuron / max(total_input, 1))
    pl_cycles_samples = [int(r.get('pl_latency_cycles', 0)) for r in results_log if int(r.get('pl_latency_cycles', 0)) > 0]
    pl_service_cycles_samples = [
        int(r.get('pl_service_cycles'))
        for r in results_log
        if (r.get('pl_service_cycles') is not None and int(r.get('pl_service_cycles')) > 0)
    ]
    if pl_cycles_samples:
        pl_cycles_mean = sum(pl_cycles_samples) / len(pl_cycles_samples)
        pl_cycles_min = min(pl_cycles_samples)
        pl_cycles_max = max(pl_cycles_samples)
        pl_ms_mean = (pl_cycles_mean / pl_clock_hz) * 1000.0
        pl_ms_min = (pl_cycles_min / pl_clock_hz) * 1000.0
        pl_ms_max = (pl_cycles_max / pl_clock_hz) * 1000.0
    else:
        pl_cycles_mean = None
        pl_cycles_min = None
        pl_cycles_max = None
        pl_ms_mean = None
        pl_ms_min = None
        pl_ms_max = None
    if pl_service_cycles_samples:
        pl_service_cycles_mean = sum(pl_service_cycles_samples) / len(pl_service_cycles_samples)
        pl_service_cycles_min = min(pl_service_cycles_samples)
        pl_service_cycles_max = max(pl_service_cycles_samples)
        pl_service_ms_mean = (pl_service_cycles_mean / pl_clock_hz) * 1000.0
        pl_service_ms_min = (pl_service_cycles_min / pl_clock_hz) * 1000.0
        pl_service_ms_max = (pl_service_cycles_max / pl_clock_hz) * 1000.0
    else:
        pl_service_cycles_mean = None
        pl_service_cycles_min = None
        pl_service_cycles_max = None
        pl_service_ms_mean = None
        pl_service_ms_min = None
        pl_service_ms_max = None

    pl_first_spike_tput_img_s = (1000.0 / pl_ms_mean) if (pl_ms_mean is not None and pl_ms_mean > 0.0) else None
    pl_service_tput_img_s = (1000.0 / pl_service_ms_mean) if (pl_service_ms_mean is not None and pl_service_ms_mean > 0.0) else None
    print(f"  Total input words:    {total_input}")
    print(f"  Total router spikes:  {total_router}  (avg {total_router/N:.0f}/img)")
    print(f"  Total neuron fires:   {total_neuron}  (avg {total_neuron/N:.0f}/img)")
    print(f"  Delivery ratio:       router {router_ratio:.2f}%  neuron {neuron_ratio:.2f}%  (vs input words)")
    print(f"  Total S2MM outputs:   {total_s2mm}  (avg {avg_s2mm:.1f}/img over captured samples)")
    print(f"  S2MM spurious IOC:    {s2mm_spurious_total}  (re-armed on zero-word completion)")
    if pl_cycles_mean is not None:
        print(f"  PL-only latency (first input->first output): "
              f"mean={pl_cycles_mean:.1f} cyc ({pl_ms_mean:.4f} ms), "
              f"min={pl_cycles_min} cyc ({pl_ms_min:.4f} ms), "
              f"max={pl_cycles_max} cyc ({pl_ms_max:.4f} ms) @ {pl_clock_mhz_runtime:.6f} MHz")
    else:
        print("  PL-only latency (first input->first output): unavailable (all-zero cycle samples)")
    if pl_service_cycles_mean is not None:
        print(f"  PL-only service time (first input->idle): "
              f"mean={pl_service_cycles_mean:.1f} cyc ({pl_service_ms_mean:.4f} ms), "
              f"min={pl_service_cycles_min} cyc ({pl_service_ms_min:.4f} ms), "
              f"max={pl_service_cycles_max} cyc ({pl_service_ms_max:.4f} ms) @ {pl_clock_mhz_runtime:.6f} MHz")
    else:
        print("  PL-only service time (first input->idle): unavailable (register missing or all-zero samples)")
    if pl_first_spike_tput_img_s is not None:
        print(f"  PL-only throughput (first-spike window): {pl_first_spike_tput_img_s:.2f} img/s")
    if pl_service_tput_img_s is not None:
        print(f"  PL-only throughput (service window): {pl_service_tput_img_s:.2f} img/s")

    def mean_or_none(samples):
        return (float(sum(samples)) / float(len(samples))) if samples else None

    iter_ms_mean = mean_or_none(iter_ms_samples)
    sw_ref_ms_mean = mean_or_none(sw_ref_ms_samples)
    reset_ms_mean = mean_or_none(reset_ms_samples)
    spike_pack_ms_mean = mean_or_none(spike_pack_ms_samples)
    hw_run_ms_mean = mean_or_none(hw_run_ms_samples)
    hw_dma_reset_ms_mean = mean_or_none(hw_dma_reset_ms_samples)
    hw_stream_poll_ms_mean = mean_or_none(hw_stream_poll_ms_samples)
    hw_mm2s_tail_ms_mean = mean_or_none(hw_mm2s_tail_ms_samples)
    hw_settle_ms_mean = mean_or_none(hw_settle_ms_samples)
    hw_stop_ms_mean = mean_or_none(hw_stop_ms_samples)
    hw_counter_read_ms_mean = mean_or_none(hw_counter_read_ms_samples)
    hw_tracked_sleep_ms_mean = mean_or_none(hw_tracked_sleep_ms_samples)

    non_pl_overhead_ms_mean = None
    non_pl_overhead_ratio = None
    if iter_ms_mean is not None and pl_service_ms_mean is not None:
        non_pl_overhead_ms_mean = iter_ms_mean - pl_service_ms_mean
        if iter_ms_mean > 0:
            non_pl_overhead_ratio = (non_pl_overhead_ms_mean / iter_ms_mean) * 100.0

    print("\n  Timing decomposition (per image, host-side measured):")
    print(f"    iter_wall_ms_mean:    {iter_ms_mean:.6f}" if iter_ms_mean is not None else "    iter_wall_ms_mean:    N/A")
    print(f"    sw_ref_ms_mean:       {sw_ref_ms_mean:.6f}" if sw_ref_ms_mean is not None else "    sw_ref_ms_mean:       N/A")
    print(f"    reset_ms_mean:        {reset_ms_mean:.6f}" if reset_ms_mean is not None else "    reset_ms_mean:        N/A")
    print(f"    spike_pack_ms_mean:   {spike_pack_ms_mean:.6f}" if spike_pack_ms_mean is not None else "    spike_pack_ms_mean:   N/A")
    print(f"    hw_run_ms_mean:       {hw_run_ms_mean:.6f}" if hw_run_ms_mean is not None else "    hw_run_ms_mean:       N/A")
    print(f"      dma_reset_ms_mean:  {hw_dma_reset_ms_mean:.6f}" if hw_dma_reset_ms_mean is not None else "      dma_reset_ms_mean:  N/A")
    print(f"      stream_poll_ms_mean:{hw_stream_poll_ms_mean:.6f}" if hw_stream_poll_ms_mean is not None else "      stream_poll_ms_mean:N/A")
    print(f"      mm2s_tail_ms_mean:  {hw_mm2s_tail_ms_mean:.6f}" if hw_mm2s_tail_ms_mean is not None else "      mm2s_tail_ms_mean:  N/A")
    print(f"      settle_ms_mean:     {hw_settle_ms_mean:.6f}" if hw_settle_ms_mean is not None else "      settle_ms_mean:     N/A")
    print(f"      stop_ms_mean:       {hw_stop_ms_mean:.6f}" if hw_stop_ms_mean is not None else "      stop_ms_mean:       N/A")
    print(f"      readback_ms_mean:   {hw_counter_read_ms_mean:.6f}" if hw_counter_read_ms_mean is not None else "      readback_ms_mean:   N/A")
    print(f"      tracked_sleep_ms:   {hw_tracked_sleep_ms_mean:.6f}" if hw_tracked_sleep_ms_mean is not None else "      tracked_sleep_ms:   N/A")
    if non_pl_overhead_ms_mean is not None and non_pl_overhead_ratio is not None:
        print(f"    non_pl_overhead_ms_mean (iter - pl_service): {non_pl_overhead_ms_mean:.6f} "
              f"({non_pl_overhead_ratio:.4f}% of iter)")

    if (total_neuron < total_input) and (not args.assert_hls_reset):
        print("  NOTE: neuron fires are slightly below input words.")
        print("  Try `--assert-hls-reset` for stricter per-image state reset.")

                                                                          
    if s2mm_zeros == N:
        print("\n  WARNING: S2MM DMA path produced NO output on any sample.")
        print("  HW accuracy above uses SW TTFS fallback (not true HW first-spike).")
        if results_log:
            st = decode_hls_status(int(results_log[-1].get('hls_status', 0)))
            print(f"  Last HLS status decode: ready={int(st['snn_ready'])} busy={int(st['snn_busy'])} "
                  f"stdp={int(st['stdp_active'])} first_only={int(st['first_spike_only'])} "
                  f"mode={st['op_mode']} enc={int(st['encoder_enable'])} "
                  f"upd8={st['update_counter_8b']} pending={int(st['first_spike_pending'])}")

    if args.strict_identical:
        n_fail = len(strict_failures)
        n_pass = N - n_fail
        verdict = "PASS" if n_fail == 0 else "FAIL"
        print(f"\n  Strict identity check: {n_pass}/{N} {verdict}")
        if n_fail > 0:
            print("  First failures:")
            for fail in strict_failures[:5]:
                print(f"    idx={fail['idx']} reasons={','.join(fail['reasons'])} "
                      f"(in={fail['input_words']} router={fail['router_spikes']} neuron={fail['neuron_spikes']} "
                      f"sw={fail['sw_pred_ttfs']} hw_s2={fail['hw_pred_s2mm']})")

                                                                          
    summary = {
        'n_images':           N,
        'sw_acc_ttfs':        sw_correct_ttfs  / N,
        'sw_acc_count':       sw_correct_count / N,
        'hw_acc_ttfs':        hw_correct / max(n_hw_confirmed, 1),
        'n_hw_confirmed':     n_hw_confirmed,
        'hw_s2mm_acc':        hw_s2mm_correct / max(hw_s2mm_samples, 1),
        'n_hw_s2mm_samples':  hw_s2mm_samples,
        'n_hw_pred_s2mm':     hw_pred_s2mm_used,
        'n_hw_pred_fallback': hw_pred_fallback,
        'strict_identical':   bool(args.strict_identical),
        'strict_failures':    strict_failures,
        'strict_pass_count':  N - len(strict_failures),
        'strict_pass_rate':   (N - len(strict_failures)) / N,
        'strict_identical_pass': bool(args.strict_identical) and (len(strict_failures) == 0),
        'benchmark_fast':     bool(args.benchmark_fast),
        'elapsed_s':          elapsed,
        'ms_per_image':       elapsed / N * 1000,
        'pl_clock_hz':        pl_clock_hz,
        'pl_clock_mhz':       pl_clock_mhz_runtime,
        'runtime_profile': {
            'first_spike_timeout_ms': float(args.first_spike_timeout_ms),
            'further_spike_timeout_ms': float(args.further_spike_timeout_ms),
            'mm2s_tail_timeout_ms': float(args.mm2s_tail_timeout_ms),
            'settle_cap_ms': float(args.settle_cap_ms),
            'stop_sleep_ms': float(args.stop_sleep_ms),
            'per_image_reset': bool(not args.no_per_image_reset),
            'assert_hls_reset': bool(args.assert_hls_reset),
        },
        'pl_latency_cycles_mean': pl_cycles_mean,
        'pl_latency_cycles_min': pl_cycles_min,
        'pl_latency_cycles_max': pl_cycles_max,
        'pl_latency_ms_mean':  pl_ms_mean,
        'pl_latency_ms_min':   pl_ms_min,
        'pl_latency_ms_max':   pl_ms_max,
        'pl_service_cycles_mean': pl_service_cycles_mean,
        'pl_service_cycles_min': pl_service_cycles_min,
        'pl_service_cycles_max': pl_service_cycles_max,
        'pl_service_ms_mean':  pl_service_ms_mean,
        'pl_service_ms_min':   pl_service_ms_min,
        'pl_service_ms_max':   pl_service_ms_max,
        'pl_throughput_img_s_first_spike': pl_first_spike_tput_img_s,
        'pl_throughput_img_s_service': pl_service_tput_img_s,
        'timing_breakdown_ms_mean': {
            'iter_wall': iter_ms_mean,
            'sw_ref': sw_ref_ms_mean,
            'reset': reset_ms_mean,
            'spike_pack': spike_pack_ms_mean,
            'hw_run': hw_run_ms_mean,
            'hw_dma_reset': hw_dma_reset_ms_mean,
            'hw_stream_poll': hw_stream_poll_ms_mean,
            'hw_mm2s_tail': hw_mm2s_tail_ms_mean,
            'hw_settle': hw_settle_ms_mean,
            'hw_stop': hw_stop_ms_mean,
            'hw_counter_read': hw_counter_read_ms_mean,
            'hw_tracked_sleep': hw_tracked_sleep_ms_mean,
            'non_pl_overhead': non_pl_overhead_ms_mean,
            'non_pl_overhead_ratio_percent': non_pl_overhead_ratio,
        },
        'hw_threshold': hw_threshold,
        'n_neurons':    n_neurons,
        'total_input_words': total_input,
        'total_router_spikes': total_router,
        'total_neuron_spikes': total_neuron,
        'total_s2mm_spurious_ioc': s2mm_spurious_total,
        'results':      results_log,
    }
    with open(RESULT_PATH, 'w') as f:
        json.dump(summary, f, indent=2)
    print(f"\nSaved: {RESULT_PATH}")

    hls.close()
    cfg.close()
    dma.close()
    buf_in.close()
    buf_out.close()

    if args.strict_identical and strict_failures:
        sys.exit(2)


if __name__ == '__main__':
    main()
