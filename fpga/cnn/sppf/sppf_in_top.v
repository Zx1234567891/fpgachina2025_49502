module sppf_in_buf_top (
    input          clk                ,
    input          rst                ,

    input          start              ,
    input  [31:0]  addr               ,
    input  [11:0]  col_num            , // col_num = col * channel
    input  [4:0]   row_num            ,

    input  [127:0] s_data             ,
    input          s_data_valid       ,
    input          s_data_last        ,
    output         s_data_ready       ,

    output [127:0] m_data             ,
    output         m_data_valid       ,
    output         m_data_last        ,
    input          m_data_req         , 

    output [31:0]  m_cmd_addr         ,
    output [31:0]  m_cmd_len          ,
    output         m_cmd_valid        ,
    input          m_cmd_ready        
);

wire [127:0] ping_s_data      ;
wire         ping_s_data_valid;
wire         ping_s_data_last ;
wire         ping_s_data_ready;

wire [127:0] ping_m_data      ;
wire         ping_m_data_valid;
wire         ping_m_data_last ;
wire         ping_m_data_req  ; 

wire [127:0] pang_s_data      ;
wire         pang_s_data_valid;
wire         pang_s_data_last ;
wire         pang_s_data_ready;

wire [127:0] pang_m_data      ;
wire         pang_m_data_valid;
wire         pang_m_data_last ;
wire         pang_m_data_req  ;

sppf_in_buf_ctrl sppf_in_buf_ctrl_inst(
    .clk                (clk                ),
    .rst                (rst                ),

    .start              (start              ),
    .addr               (addr               ),
    .col_num            (col_num            ), // col_num = col * channel
    .row_num            (row_num            ),

    .s_data             (s_data             ),
    .s_data_valid       (s_data_valid       ),
    .s_data_last        (s_data_last        ),
    .s_data_ready       (s_data_ready       ),

    .m_data             (m_data             ),
    .m_data_valid       (m_data_valid       ),
    .m_data_last        (m_data_last        ),
    .m_data_req         (m_data_req         ), 

    .ping_s_data        (ping_s_data        ),
    .ping_s_data_valid  (ping_s_data_valid  ),
    .ping_s_data_last   (ping_s_data_last   ),
    .ping_s_data_ready  (ping_s_data_ready  ),

    .ping_m_data        (ping_m_data        ),
    .ping_m_data_valid  (ping_m_data_valid  ),
    .ping_m_data_last   (ping_m_data_last   ),
    .ping_m_data_req    (ping_m_data_req    ), 

    .pang_s_data        (pang_s_data        ),
    .pang_s_data_valid  (pang_s_data_valid  ),
    .pang_s_data_last   (pang_s_data_last   ),
    .pang_s_data_ready  (pang_s_data_ready  ),

    .pang_m_data        (pang_m_data        ),
    .pang_m_data_valid  (pang_m_data_valid  ),
    .pang_m_data_last   (pang_m_data_last   ),
    .pang_m_data_req    (pang_m_data_req    ),

    .m_cmd_addr         (m_cmd_addr         ),
    .m_cmd_len          (m_cmd_len          ),
    .m_cmd_valid        (m_cmd_valid        ),
    .m_cmd_ready        (m_cmd_ready        )      
);

sppf_in_buf sppf_in_buf_ping(
    .clk           (clk                ),
    .rst           (rst                ),
    
    .start         (start              ),
    .col_num       (col_num[11:4]      ), // col_num = col * channel

    .s_data        (ping_s_data        ),
    .s_data_valid  (ping_s_data_valid  ),
    .s_data_last   (ping_s_data_last   ),
    .s_data_ready  (ping_s_data_ready  ),

    .m_data        (ping_m_data        ),
    .m_data_valid  (ping_m_data_valid  ),
    .m_data_last   (ping_m_data_last   ),
    .m_data_req    (ping_m_data_req    ) 
);

sppf_in_buf sppf_in_buf_pang(
    .clk           (clk                ),
    .rst           (rst                ),
    
    .start         (start              ),
    .col_num       (col_num[11:4]      ), // col_num = col * channel

    .s_data        (pang_s_data        ),
    .s_data_valid  (pang_s_data_valid  ),
    .s_data_last   (pang_s_data_last   ),
    .s_data_ready  (pang_s_data_ready  ),

    .m_data        (pang_m_data        ),
    .m_data_valid  (pang_m_data_valid  ),
    .m_data_last   (pang_m_data_last   ),
    .m_data_req    (pang_m_data_req    ) 
); 
endmodule