module add_in_buf_top (
    input          clk                ,
    input          rst                ,

    input          start              ,
    input  [31:0]  addr_0             ,
    input  [31:0]  addr_1             ,
    input  [11:0]  col_num            , // col_num = col * channel
    input  [7:0]   row_num            ,

    input  [127:0] s_data_0           ,
    input          s_data_0_valid     ,
    input          s_data_0_last      ,
    output         s_data_0_ready     ,

    input  [127:0] s_data_1           ,
    input          s_data_1_valid     ,
    input          s_data_1_last      ,
    output         s_data_1_ready     ,

    output [127:0] m_data_0           ,
    output [127:0] m_data_1           ,
    output         m_data_valid       ,
    output         m_data_last        ,
    input          m_data_req         , 

    output [31:0]  m_cmd_addr_0       ,
    output [31:0]  m_cmd_len_0        ,
    output         m_cmd_valid_0      ,
    input          m_cmd_ready_0      ,   

    output [31:0]  m_cmd_addr_1       ,
    output [31:0]  m_cmd_len_1        ,
    output         m_cmd_valid_1      ,
    input          m_cmd_ready_1        
);

wire [127:0] ping_s_data_0      ;
wire         ping_s_data_0_valid;
wire         ping_s_data_0_last ;
wire         ping_s_data_0_ready;

wire [127:0] ping_s_data_1      ;
wire         ping_s_data_1_valid;
wire         ping_s_data_1_last ;
wire         ping_s_data_1_ready;

wire         ping_s_data_end    ;

wire [127:0] ping_m_data_0      ;
wire [127:0] ping_m_data_1      ;
wire         ping_m_data_valid  ;
wire         ping_m_data_last   ;
wire         ping_m_data_req    ; 

wire [127:0] pang_s_data_0      ;
wire         pang_s_data_0_valid;
wire         pang_s_data_0_last ;
wire         pang_s_data_0_ready;

wire [127:0] pang_s_data_1      ;
wire         pang_s_data_1_valid;
wire         pang_s_data_1_last ;
wire         pang_s_data_1_ready;

wire         pang_s_data_end    ;

wire [127:0] pang_m_data_0      ;
wire [127:0] pang_m_data_1      ;
wire         pang_m_data_valid  ;
wire         pang_m_data_last   ;
wire         pang_m_data_req    ;

add_in_buf_ctrl add_in_buf_ctrl_inst(
    .clk                (clk                ),
    .rst                (rst                ),

    .start              (start              ),
    .addr_0             (addr_0             ),
    .addr_1             (addr_1             ),
    .col_num            (col_num            ), // col_num = col * channel
    .row_num            (row_num            ),

    .s_data_0           (s_data_0           ),
    .s_data_0_valid     (s_data_0_valid     ),
    .s_data_0_last      (s_data_0_last      ),
    .s_data_0_ready     (s_data_0_ready     ),

    .s_data_1           (s_data_1           ),
    .s_data_1_valid     (s_data_1_valid     ),
    .s_data_1_last      (s_data_1_last      ),
    .s_data_1_ready     (s_data_1_ready     ),

    .m_data_0           (m_data_0           ),
    .m_data_1           (m_data_1           ),
    .m_data_valid       (m_data_valid       ),
    .m_data_last        (m_data_last        ),
    .m_data_req         (m_data_req         ), 

    .ping_s_data_0      (ping_s_data_0      ),
    .ping_s_data_0_valid(ping_s_data_0_valid),
    .ping_s_data_0_last (ping_s_data_0_last ),
    .ping_s_data_0_ready(ping_s_data_0_ready),

    .ping_s_data_1      (ping_s_data_1      ),
    .ping_s_data_1_valid(ping_s_data_1_valid),
    .ping_s_data_1_last (ping_s_data_1_last ),
    .ping_s_data_1_ready(ping_s_data_1_ready),

    .ping_s_data_end    (ping_s_data_end    ),

    .ping_m_data_0      (ping_m_data_0      ),
    .ping_m_data_1      (ping_m_data_1      ),
    .ping_m_data_valid  (ping_m_data_valid  ),
    .ping_m_data_last   (ping_m_data_last   ),
    .ping_m_data_req    (ping_m_data_req    ), 

    .pang_s_data_0      (pang_s_data_0      ),
    .pang_s_data_0_valid(pang_s_data_0_valid),
    .pang_s_data_0_last (pang_s_data_0_last ),
    .pang_s_data_0_ready(pang_s_data_0_ready),

    .pang_s_data_1      (pang_s_data_1      ),
    .pang_s_data_1_valid(pang_s_data_1_valid),
    .pang_s_data_1_last (pang_s_data_1_last ),
    .pang_s_data_1_ready(pang_s_data_1_ready),

    .pang_s_data_end    (pang_s_data_end    ),

    .pang_m_data_0      (pang_m_data_0      ),
    .pang_m_data_1      (pang_m_data_1      ),
    .pang_m_data_valid  (pang_m_data_valid  ),
    .pang_m_data_last   (pang_m_data_last   ),
    .pang_m_data_req    (pang_m_data_req    ),

    .m_cmd_addr_0       (m_cmd_addr_0       ),
    .m_cmd_len_0        (m_cmd_len_0        ),
    .m_cmd_valid_0      (m_cmd_valid_0      ),
    .m_cmd_ready_0      (m_cmd_ready_0      ),   

    .m_cmd_addr_1       (m_cmd_addr_1       ),
    .m_cmd_len_1        (m_cmd_len_1        ),
    .m_cmd_valid_1      (m_cmd_valid_1      ),
    .m_cmd_ready_1      (m_cmd_ready_1      )       
);

add_in_buf add_in_buf_ping(
    .clk           (clk                ),
    .rst           (rst                ),
    
    .start         (start              ),
    .col_num       (col_num[11:4]      ), // col_num = col * channel

    .s_data_0      (ping_s_data_0      ),
    .s_data_0_valid(ping_s_data_0_valid),
    .s_data_0_last (ping_s_data_0_last ),
    .s_data_0_ready(ping_s_data_0_ready),

    .s_data_1      (ping_s_data_1      ),
    .s_data_1_valid(ping_s_data_1_valid),
    .s_data_1_last (ping_s_data_1_last ),
    .s_data_1_ready(ping_s_data_1_ready),

    .s_data_end    (ping_s_data_end    ),

    .m_data_0      (ping_m_data_0      ),
    .m_data_1      (ping_m_data_1      ),
    .m_data_valid  (ping_m_data_valid  ),
    .m_data_last   (ping_m_data_last   ),
    .m_data_req    (ping_m_data_req    ) 
);

add_in_buf add_in_buf_pang(
    .clk           (clk                ),
    .rst           (rst                ),
    
    .start         (start              ),
    .col_num       (col_num[11:4]      ), // col_num = col * channel

    .s_data_0      (pang_s_data_0      ),
    .s_data_0_valid(pang_s_data_0_valid),
    .s_data_0_last (pang_s_data_0_last ),
    .s_data_0_ready(pang_s_data_0_ready),

    .s_data_1      (pang_s_data_1      ),
    .s_data_1_valid(pang_s_data_1_valid),
    .s_data_1_last (pang_s_data_1_last ),
    .s_data_1_ready(pang_s_data_1_ready),

    .s_data_end    (pang_s_data_end    ),

    .m_data_0      (pang_m_data_0      ),
    .m_data_1      (pang_m_data_1      ),
    .m_data_valid  (pang_m_data_valid  ),
    .m_data_last   (pang_m_data_last   ),
    .m_data_req    (pang_m_data_req    )  
);
    
endmodule