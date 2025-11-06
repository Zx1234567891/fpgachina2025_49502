module upsample_top (
    input          clk              ,
    input          rst              ,
    input          start            ,
    input  [5:0]   row_num          ,
    input  [7:0]   channel_num      ,
    input  [11:0]  len              ,
    input  [31:0]  s_addr           ,
    input  [31:0]  m_addr           ,

    input  [127:0] s_data           ,
    input          s_data_valid     ,
    input          s_data_last      ,
    output         s_data_ready     ,

    output [127:0] m_data           ,
    output         m_data_valid     ,
    output         m_data_last      ,
    input          m_data_ready     ,

    output [31:0]  s_cmd_addr       ,
    output [31:0]  s_cmd_len        ,
    output         s_cmd_valid      ,
    input          s_cmd_ready      , 

    output [31:0]  m_cmd_addr       ,
    output [31:0]  m_cmd_len        ,
    output         m_cmd_valid      ,
    input          m_cmd_ready      ,

    output         calc_end           
);

wire [127:0] ping_s_data      ;
wire         ping_s_data_valid;
wire         ping_s_data_last ;
wire         ping_s_data_ready;

wire [127:0] pang_s_data      ;
wire         pang_s_data_valid;
wire         pang_s_data_last ;
wire         pang_s_data_ready;

wire [127:0] ping_m_data      ;
wire         ping_m_data_valid;
wire         ping_m_data_last ;
wire         ping_m_data_ready;

wire [127:0] pang_m_data      ;
wire         pang_m_data_valid;
wire         pang_m_data_last ;
wire         pang_m_data_ready;
wire         ping_m_req       ;
wire         pang_m_req       ;

upsample_in_ctrl upsample_in_ctrl_inst(
    .clk              (clk              ),
    .rst              (rst              ),
    .start            (start            ),
    .row_num          (row_num          ),
    .len              (len              ),
    .addr             (s_addr           ),

    .s_data           (s_data           ),
    .s_data_valid     (s_data_valid     ),
    .s_data_last      (s_data_last      ),
    .s_data_ready     (s_data_ready     ),

    .ping_s_data      (ping_s_data      ),
    .ping_s_data_valid(ping_s_data_valid),
    .ping_s_data_last (ping_s_data_last ),
    .ping_s_data_ready(ping_s_data_ready),

    .pang_s_data      (pang_s_data      ),
    .pang_s_data_valid(pang_s_data_valid),
    .pang_s_data_last (pang_s_data_last ),
    .pang_s_data_ready(pang_s_data_ready),

    .m_cmd_addr       (s_cmd_addr       ),
    .m_cmd_len        (s_cmd_len        ),
    .m_cmd_valid      (s_cmd_valid      ),
    .m_cmd_ready      (s_cmd_ready      ) 
);

upsample_out_ctrl upsample_out_ctrl_inst(
    .clk              (clk              ),
    .rst              (rst              ),
    .start            (start            ),
    .row_num          (row_num          ),
    .len              (len              ),
    .addr             (m_addr           ),

    .m_data           (m_data           ),
    .m_data_valid     (m_data_valid     ),
    .m_data_last      (m_data_last      ),
    .m_data_ready     (m_data_ready     ),

    .ping_m_data      (ping_m_data      ),
    .ping_m_data_valid(ping_m_data_valid),
    .ping_m_data_last (ping_m_data_last ),
    .ping_m_data_ready(ping_m_data_ready),

    .pang_m_data      (pang_m_data      ),
    .pang_m_data_valid(pang_m_data_valid),
    .pang_m_data_last (pang_m_data_last ),
    .pang_m_data_ready(pang_m_data_ready),

    .m_cmd_addr       (m_cmd_addr       ),
    .m_cmd_len        (m_cmd_len        ),
    .m_cmd_valid      (m_cmd_valid      ),
    .m_cmd_ready      (m_cmd_ready      ),

    .ping_m_req       (ping_m_req       ),
    .pang_m_req       (pang_m_req       ),

    .calc_end         (calc_end         ) 
);

upsample_buf upsample_buf_ping(
    .clk         (clk              ),
    .rst         (rst              ),
    .start       (start            ),
    .channel_num (channel_num      ),

    .s_data      (ping_s_data      ),
    .s_data_valid(ping_s_data_valid),
    .s_data_last (ping_s_data_last ),
    .s_data_ready(ping_s_data_ready),

    .m_data      (ping_m_data      ),
    .m_data_valid(ping_m_data_valid),
    .m_data_last (ping_m_data_last ),
    .m_data_ready(ping_m_data_ready),

    .m_req       (ping_m_req       )       
);

upsample_buf upsample_buf_pang(
    .clk         (clk              ),
    .rst         (rst              ),
    .start       (start            ),
    .channel_num (channel_num      ),

    .s_data      (pang_s_data      ),
    .s_data_valid(pang_s_data_valid),
    .s_data_last (pang_s_data_last ),
    .s_data_ready(pang_s_data_ready),

    .m_data      (pang_m_data      ),
    .m_data_valid(pang_m_data_valid),
    .m_data_last (pang_m_data_last ),
    .m_data_ready(pang_m_data_ready),

    .m_req       (pang_m_req       )       
);
    
endmodule