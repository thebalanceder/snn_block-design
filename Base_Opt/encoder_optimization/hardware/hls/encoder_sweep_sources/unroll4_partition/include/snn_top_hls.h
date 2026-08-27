









#ifndef SNN_TOP_HLS_H
#define SNN_TOP_HLS_H

#include <ap_int.h>
#include <ap_fixed.h>
#include <ap_axi_sdata.h>
#include <hls_stream.h>


#include "snn_params.h"




const int MAX_NEURONS    = SNN_MAX_NEURONS;                  




const int MAX_WEIGHT_BUFFER_SIZE = SNN_MAX_WEIGHT_BUFFER_SIZE;
const int NUM_CONNECTIONS        = SNN_NUM_CONNECTIONS;
const int NUM_NEURON_GROUPS      = SNN_NUM_NEURON_GROUPS;
const int TOTAL_LOGICAL_NEURONS  = SNN_TOTAL_LOGICAL_NEURONS;



struct SynapticConnection {
    int src_group;        
    int dst_group;        
    int src_size;         
    int dst_size;         
    int weight_offset;    
    int num_weights;      
    int src_id_start;     
    int dst_id_start;     
};



static const SynapticConnection CONNECTION_TABLE[NUM_CONNECTIONS] = {
#if SNN_NUM_CONNECTIONS_PP >= 1
    { SNN_CONN_0_SRC_GROUP, SNN_CONN_0_DST_GROUP,
      SNN_CONN_0_SRC_SIZE,  SNN_CONN_0_DST_SIZE,
      SNN_CONN_0_WEIGHT_OFFSET, SNN_CONN_0_NUM_WEIGHTS,
      SNN_CONN_0_SRC_ID_START, SNN_CONN_0_DST_ID_START },
#endif
#if SNN_NUM_CONNECTIONS_PP >= 2
    { SNN_CONN_1_SRC_GROUP, SNN_CONN_1_DST_GROUP,
      SNN_CONN_1_SRC_SIZE,  SNN_CONN_1_DST_SIZE,
      SNN_CONN_1_WEIGHT_OFFSET, SNN_CONN_1_NUM_WEIGHTS,
      SNN_CONN_1_SRC_ID_START, SNN_CONN_1_DST_ID_START },
#endif
#if SNN_NUM_CONNECTIONS_PP >= 3
    { SNN_CONN_2_SRC_GROUP, SNN_CONN_2_DST_GROUP,
      SNN_CONN_2_SRC_SIZE,  SNN_CONN_2_DST_SIZE,
      SNN_CONN_2_WEIGHT_OFFSET, SNN_CONN_2_NUM_WEIGHTS,
      SNN_CONN_2_SRC_ID_START, SNN_CONN_2_DST_ID_START },
#endif
#if SNN_NUM_CONNECTIONS_PP >= 4
    { SNN_CONN_3_SRC_GROUP, SNN_CONN_3_DST_GROUP,
      SNN_CONN_3_SRC_SIZE,  SNN_CONN_3_DST_SIZE,
      SNN_CONN_3_WEIGHT_OFFSET, SNN_CONN_3_NUM_WEIGHTS,
      SNN_CONN_3_SRC_ID_START, SNN_CONN_3_DST_ID_START },
#endif
#if SNN_NUM_CONNECTIONS_PP >= 5
    { SNN_CONN_4_SRC_GROUP, SNN_CONN_4_DST_GROUP,
      SNN_CONN_4_SRC_SIZE,  SNN_CONN_4_DST_SIZE,
      SNN_CONN_4_WEIGHT_OFFSET, SNN_CONN_4_NUM_WEIGHTS,
      SNN_CONN_4_SRC_ID_START, SNN_CONN_4_DST_ID_START },
#endif
#if SNN_NUM_CONNECTIONS_PP >= 6
    { SNN_CONN_5_SRC_GROUP, SNN_CONN_5_DST_GROUP,
      SNN_CONN_5_SRC_SIZE,  SNN_CONN_5_DST_SIZE,
      SNN_CONN_5_WEIGHT_OFFSET, SNN_CONN_5_NUM_WEIGHTS,
      SNN_CONN_5_SRC_ID_START, SNN_CONN_5_DST_ID_START },
#endif
#if SNN_NUM_CONNECTIONS_PP >= 7
    { SNN_CONN_6_SRC_GROUP, SNN_CONN_6_DST_GROUP,
      SNN_CONN_6_SRC_SIZE,  SNN_CONN_6_DST_SIZE,
      SNN_CONN_6_WEIGHT_OFFSET, SNN_CONN_6_NUM_WEIGHTS,
      SNN_CONN_6_SRC_ID_START, SNN_CONN_6_DST_ID_START },
#endif
#if SNN_NUM_CONNECTIONS_PP >= 8
    { SNN_CONN_7_SRC_GROUP, SNN_CONN_7_DST_GROUP,
      SNN_CONN_7_SRC_SIZE,  SNN_CONN_7_DST_SIZE,
      SNN_CONN_7_WEIGHT_OFFSET, SNN_CONN_7_NUM_WEIGHTS,
      SNN_CONN_7_SRC_ID_START, SNN_CONN_7_DST_ID_START },
#endif
};



static const int NG_ID_START[NUM_NEURON_GROUPS + 1] = {
    SNN_NG_ID_START_0,
    SNN_NG_ID_START_1,
    SNN_NG_ID_START_2,
#if SNN_NUM_NEURON_GROUPS_PP >= 4
    SNN_NG_ID_START_3,
#endif
#if SNN_NUM_NEURON_GROUPS_PP >= 5
    SNN_NG_ID_START_4,
#endif
#if SNN_NUM_NEURON_GROUPS_PP >= 6
    SNN_NG_ID_START_5,
#endif
#if SNN_NUM_NEURON_GROUPS_PP >= 7
    SNN_NG_ID_START_6,
#endif
#if SNN_NUM_NEURON_GROUPS_PP >= 8
    SNN_NG_ID_START_7,
#endif
#if SNN_NUM_NEURON_GROUPS_PP >= 9
    SNN_NG_ID_START_8,
#endif
#if SNN_NUM_NEURON_GROUPS_PP >= 10
    SNN_NG_ID_START_9,
#endif
    
    SNN_TOTAL_LOGICAL_NEURONS,
};

const int WEIGHT_WIDTH   = SNN_WEIGHT_WIDTH;                 
const int RTL_NEURON_ID_WIDTH = SNN_NEURON_ID_WIDTH;         
const int NEURON_ID_WIDTH = SNN_HLS_NEURON_ID_WIDTH;         
const int TIMESTAMP_WIDTH = 32;





const int SPIKE_PKT_ID_LO  = 0;
const int SPIKE_PKT_ID_HI  = NEURON_ID_WIDTH - 1;
const int SPIKE_PKT_WGT_LO = NEURON_ID_WIDTH;
const int SPIKE_PKT_WGT_HI = NEURON_ID_WIDTH + 7;
const int SPIKE_PKT_TS_LO  = NEURON_ID_WIDTH + 8;
const int SPIKE_PKT_TS_HI  = 31;




















const int WEIGHT_BITS    = SNN_WEIGHT_BITS;                  
const int PACKED_BUFFER_SIZE = SNN_MAX_WEIGHT_BUFFER_SIZE;   


typedef ap_int<SNN_WEIGHT_BITS> packed_weight_t;


#if SNN_WEIGHT_BITS == 2
const packed_weight_t PACKED_MAX_WEIGHT = 1;     
const packed_weight_t PACKED_MIN_WEIGHT = -2;
#elif SNN_WEIGHT_BITS == 4
const packed_weight_t PACKED_MAX_WEIGHT = 7;     
const packed_weight_t PACKED_MIN_WEIGHT = -8;
#else  
const packed_weight_t PACKED_MAX_WEIGHT = 127;   
const packed_weight_t PACKED_MIN_WEIGHT = -128;
#endif

const int WEIGHT_SCALE   = 128;
const int VERSION_ID     = 0x20260221;




#define MODE_INFERENCE 0       
#define MODE_TRAIN_STDP 1      
#define MODE_CHECKPOINT 2      







typedef ap_uint<NEURON_ID_WIDTH> neuron_id_t;      
typedef ap_uint<RTL_NEURON_ID_WIDTH> rtl_nid_t;    
typedef ap_uint<SNN_GROUP_ID_WIDTH> group_id_t;
typedef ap_uint<SNN_LOCAL_ID_WIDTH> local_id_t;
typedef ap_uint<SNN_FANOUT_IDX_WIDTH> fanout_idx_t;
typedef ap_int<WEIGHT_WIDTH> weight_t;              
typedef ap_int<16> weight_delta_t;
typedef ap_uint<TIMESTAMP_WIDTH> spike_time_t;




const packed_weight_t MAX_WEIGHT = PACKED_MAX_WEIGHT;
const packed_weight_t MIN_WEIGHT = PACKED_MIN_WEIGHT;








typedef ap_axiu<32, 1, 1, 1> axis_spike_t;


typedef ap_axiu<32, 1, 1, 1> axis_weight_t;


typedef ap_axiu<32, 1, 1, 1> axis_data_t;




struct learning_params_t {
    
    ap_fixed<16,8> a_plus;          
    ap_fixed<16,8> a_minus;         
    ap_uint<16> tau_plus;           
    ap_uint<16> tau_minus;          
    ap_uint<16> stdp_window;        
    ap_fixed<16,8> learning_rate;   
    
    
    bool rstdp_enable;              
    ap_fixed<16,8> trace_decay;     
    ap_fixed<16,8> reward_scale;    
};




struct weight_update_t {
    neuron_id_t pre_id;
    neuron_id_t post_id;
    weight_delta_t delta;
    spike_time_t timestamp;
};




const int MAX_INPUT_CHANNELS = 784;  
const int FRAME_LOAD_BEATS = (MAX_INPUT_CHANNELS + 3) / 4;  

typedef ap_uint<8> pixel_t;          

struct input_data_t {
    pixel_t pixels[MAX_INPUT_CHANNELS];  
};


#define ENC_NONE           0  
#define ENC_DELTA_SIGMA    1  


struct encoder_config_t {
    ap_uint<4> encoding_type;        
    ap_uint<16> delta_threshold;     
    ap_uint<16> delta_decay;         
    ap_uint<16> num_channels;        
    weight_t default_weight;         
};




void snn_top_hls(
    
    ap_uint<32> ctrl_reg,
    ap_uint<32> config_reg,
    ap_uint<32> mode_reg,
    ap_uint<32> time_steps_reg,
    learning_params_t learning_params,
    encoder_config_t encoder_config,
    ap_uint<32> &status_reg,
    ap_uint<32> &spike_count_reg,
    ap_uint<32> &weight_sum_reg,
    ap_uint<32> &version_reg,
    
    
    hls::stream<axis_spike_t> &s_axis_spikes,
    
    
    hls::stream<axis_data_t> &s_axis_data,
    
    
    hls::stream<axis_weight_t> &s_axis_weights,
    
    
    hls::stream<axis_spike_t> &m_axis_spikes,
    
    
    hls::stream<axis_weight_t> &m_axis_weights,
    
    
    ap_int<8> reward_signal,
    
    
    ap_uint<1> &spike_in_valid,
    rtl_nid_t &spike_in_neuron_id,
    ap_int<8> &spike_in_weight,
    ap_uint<1> spike_in_ready,
    
    
    ap_uint<1> spike_out_valid,
    rtl_nid_t spike_out_neuron_id,
    ap_int<8> spike_out_weight,
    ap_uint<1> &spike_out_ready,

    
    ap_uint<1> &learn_weight_valid,
    group_id_t &learn_weight_group,
    local_id_t &learn_weight_src,
    local_id_t &learn_weight_dst,
    ap_uint<8> &learn_weight_data,
    ap_uint<1> &learn_weight_exc,
    ap_uint<1> &learn_weight_is_inter,
    group_id_t &learn_weight_dst_group,
    fanout_idx_t &learn_weight_fanout_idx,
    ap_uint<1> learn_weight_ready,
    
    
    ap_uint<1> &snn_enable,
    ap_uint<1> &snn_reset,
    ap_uint<16> &threshold_out,
    ap_uint<16> &leak_rate_out,
    
    
    ap_uint<1> snn_ready,
    ap_uint<1> snn_busy
);




void write_weight(neuron_id_t pre_id, neuron_id_t post_id, packed_weight_t weight);
packed_weight_t read_weight(neuron_id_t pre_id, neuron_id_t post_id);
void load_weights_from_stream(hls::stream<axis_weight_t> &weight_stream, ap_uint<32> num_weights);








static inline int find_neuron_group(neuron_id_t nid) {
    #pragma HLS INLINE
    for (int g = 0; g < NUM_NEURON_GROUPS; g++) {
        #pragma HLS UNROLL
        if ((int)nid >= NG_ID_START[g] && (int)nid < NG_ID_START[g + 1]) {
            return g;
        }
    }
    return -1;
}



static inline int find_connection(int src_group, int dst_group) {
    #pragma HLS INLINE
    for (int c = 0; c < NUM_CONNECTIONS; c++) {
        #pragma HLS UNROLL
        if (CONNECTION_TABLE[c].src_group == src_group &&
            CONNECTION_TABLE[c].dst_group == dst_group) {
            return c;
        }
    }
    return -1;
}



static inline int weight_index(neuron_id_t pre_id, neuron_id_t post_id) {
    #pragma HLS INLINE
    int src_g = find_neuron_group(pre_id);
    int dst_g = find_neuron_group(post_id);
    if (src_g < 0 || dst_g < 0) return -1;

    int conn_idx = find_connection(src_g, dst_g);
    if (conn_idx < 0) return -1;

    const SynapticConnection &conn = CONNECTION_TABLE[conn_idx];
    int local_src = (int)pre_id - conn.src_id_start;
    int local_dst = (int)post_id - conn.dst_id_start;
    return conn.weight_offset + local_src * conn.dst_size + local_dst;
}

#endif 
