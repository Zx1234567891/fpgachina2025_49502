module sppf_out_buf_top (
    input          clk                ,
    input          rst                ,
    
    input          start              ,
    input  [11:0]  col_num            , // col_num = col * channel
    input  [4:0]   row_num            ,
    input  [3:0]   calc_cout_num      ,
    input  [31:0]  addr               ,

    input  [127:0] s_data             ,
    input          s_data_valid       ,
    input          s_data_last        ,
    output         s_data_req         ,

    output [127:0] m_data             ,
    output         m_data_valid       ,
    output         m_data_last        ,
    input          m_data_ready       ,

    output [31:0]  cmd_addr           ,
    output [31:0]  cmd_len            ,
    output         cmd_valid          ,
    input          cmd_ready          ,

    output         calc_end            
);

wire [127:0] ping_s_data      ;
wire         ping_s_data_valid;
wire         ping_s_data_last ;
wire         ping_s_data_req  ;

wire [127:0] ping_m_data      ;
wire         ping_m_data_valid;
wire         ping_m_data_last ;
wire         ping_m_data_ready;

wire [127:0] pang_s_data      ;
wire         pang_s_data_valid;
wire         pang_s_data_last ;
wire         pang_s_data_req  ;

wire [127:0] pang_m_data      ;
wire         pang_m_data_valid;
wire         pang_m_data_last ;
wire         pang_m_data_ready;

wire         ping_r_data_ready;
wire         pang_r_data_ready;

sppf_out_buf sppf_out_buf_ping(
    .clk           (clk              ),
    .rst           (rst              ),

    .start         (start            ),
    .calc_cout_num (calc_cout_num    ),

    .s_data        (ping_s_data      ),
    .s_data_valid  (ping_s_data_valid),
    .s_data_last   (ping_s_data_last ),
    .s_data_req    (ping_s_data_req  ),

    .m_data        (ping_m_data      ),
    .m_data_valid  (ping_m_data_valid),
    .m_data_last   (ping_m_data_last ),
    .m_data_ready  (ping_m_data_ready),

    .r_data_ready  (ping_r_data_ready) 

);

sppf_out_buf sppf_out_buf_pang(
    .clk           (clk              ),
    .rst           (rst              ),

    .start         (start            ),
    .calc_cout_num (calc_cout_num    ),

    .s_data        (pang_s_data      ),
    .s_data_valid  (pang_s_data_valid),
    .s_data_last   (pang_s_data_last ),
    .s_data_req    (pang_s_data_req  ),

    .m_data        (pang_m_data      ),
    .m_data_valid  (pang_m_data_valid),
    .m_data_last   (pang_m_data_last ),
    .m_data_ready  (pang_m_data_ready),

    .r_data_ready  (pang_r_data_ready) 

);

sppf_out_buf_ctrl sppf_out_buf_ctrl_inst(
    .clk                (clk                ),
    .rst                (rst                ),
    
    .start              (start              ),
    .col_num            (col_num            ), // col_num = col * channel
    .row_num            (row_num            ),
    .calc_cout_num      (calc_cout_num      ),
    .addr               (addr               ),

    .s_data             (s_data             ),
    .s_data_valid       (s_data_valid       ),
    .s_data_last        (s_data_last        ),
    .s_data_req         (s_data_req         ),

    .m_data             (m_data             ),
    .m_data_valid       (m_data_valid       ),
    .m_data_last        (m_data_last        ),
    .m_data_ready       (m_data_ready       ),

    .cmd_addr           (cmd_addr           ),
    .cmd_len            (cmd_len            ),
    .cmd_valid          (cmd_valid          ),
    .cmd_ready          (cmd_ready          ),

    .ping_s_data        (ping_s_data      ),
    .ping_s_data_valid  (ping_s_data_valid),
    .ping_s_data_last   (ping_s_data_last ),
    .ping_s_data_req    (ping_s_data_req  ),

    .ping_m_data        (ping_m_data      ),
    .ping_m_data_valid  (ping_m_data_valid),
    .ping_m_data_last   (ping_m_data_last ),
    .ping_m_data_ready  (ping_m_data_ready),

    .ping_r_data_ready  (ping_r_data_ready),

    .pang_s_data        (pang_s_data      ),
    .pang_s_data_valid  (pang_s_data_valid),
    .pang_s_data_last   (pang_s_data_last ),
    .pang_s_data_req    (pang_s_data_req  ),

    .pang_m_data        (pang_m_data      ),
    .pang_m_data_valid  (pang_m_data_valid),
    .pang_m_data_last   (pang_m_data_last ),
    .pang_m_data_ready  (pang_m_data_ready),

    .pang_r_data_ready  (pang_r_data_ready),

    .calc_end           (calc_end         )

);
endmodule