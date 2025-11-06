module sppf_top (
    input          clk                ,
    input          rst                ,

    input          start              ,
    input  [31:0]  s_addr             ,
    input  [31:0]  m_addr             ,
    input  [11:0]  col_channel_num    , //col_channel_num = col * channel
    input  [4:0]   col_num            , //col_num = col
    input  [4:0]   row_num            ,
    input  [7:0]   channel_num        ,

    input  [127:0] s_data             ,
    input          s_data_valid       ,
    input          s_data_last        ,
    output         s_data_ready       ,

    output [31:0]  s_cmd_addr         ,
    output [31:0]  s_cmd_len          ,
    output         s_cmd_valid        ,
    input          s_cmd_ready        ,   

    output [127:0] m_data             ,
    output         m_data_valid       ,
    output         m_data_last        ,
    input          m_data_ready       ,

    output [31:0]  m_cmd_addr         ,
    output [31:0]  m_cmd_len          ,
    output         m_cmd_valid        ,
    input          m_cmd_ready        ,

    output         calc_end               
);

wire [127:0] in_buf_data        ;
wire         in_buf_data_valid  ;
wire         in_buf_data_last   ;
wire         in_buf_data_req    ;

wire [127:0] ctrl_m_data_0      ;    
wire [127:0] ctrl_m_data_1      ;    
wire [127:0] ctrl_m_data_2      ;    
wire [127:0] ctrl_m_data_3      ;    
wire [127:0] ctrl_m_data_4      ;    
wire         ctrl_m_data_valid  ;    
wire         ctrl_m_data_last   ;    
wire         ctrl_m_req         ;    

wire [127:0] calc_m_data        ; 
wire         calc_m_data_valid  ; 
wire         calc_m_data_last   ; 

wire         out_buf_req        ;

sppf_in_buf_top sppf_in_buf_top_inst(
    .clk                (clk                ),
    .rst                (rst                ),

    .start              (start              ),
    .addr               (s_addr             ),
    .col_num            (col_channel_num    ), // col_num = col * channel
    .row_num            (row_num            ),

    .s_data             (s_data             ),
    .s_data_valid       (s_data_valid       ),
    .s_data_last        (s_data_last        ),
    .s_data_ready       (s_data_ready       ),

    .m_data             (in_buf_data        ),
    .m_data_valid       (in_buf_data_valid  ),
    .m_data_last        (in_buf_data_last   ),
    .m_data_req         (in_buf_data_req    ), 

    .m_cmd_addr         (s_cmd_addr         ),
    .m_cmd_len          (s_cmd_len          ),
    .m_cmd_valid        (s_cmd_valid        ),
    .m_cmd_ready        (s_cmd_ready        ) 
);

sppf_in_ctrl sppf_in_ctrl_inst(
    .clk             (clk                ),
    .rst             (rst                ),

    .start           (start              ),
    .col_num         (col_num            ), //col_num = col
    .row_num         (row_num            ),
    .channel_in_num  (channel_num        ),
    
    .s_data          (in_buf_data        ),
    .s_data_valid    (in_buf_data_valid  ),
    .s_data_last     (in_buf_data_last   ),
    .s_req           (in_buf_data_req    ),

    .m_data_0        (ctrl_m_data_0      ),
    .m_data_1        (ctrl_m_data_1      ),
    .m_data_2        (ctrl_m_data_2      ),
    .m_data_3        (ctrl_m_data_3      ),
    .m_data_4        (ctrl_m_data_4      ),
    .m_data_valid    (ctrl_m_data_valid  ),
    .m_data_last     (ctrl_m_data_last   ),
    .m_req           (ctrl_m_req         ) 
);

sppf_calc sppf_calc_inst(
    .clk         (clk                ),
    .rst         (rst                ),

    .s_data_0    (ctrl_m_data_0      ),
    .s_data_1    (ctrl_m_data_1      ),
    .s_data_2    (ctrl_m_data_2      ),
    .s_data_3    (ctrl_m_data_3      ),
    .s_data_4    (ctrl_m_data_4      ),
    .s_data_valid(ctrl_m_data_valid  ),
    .s_data_last (ctrl_m_data_last   ),

    .m_data      (calc_m_data        ),
    .m_data_valid(calc_m_data_valid  ),
    .m_data_last (calc_m_data_last   ) 
);

sppf_ctrl sppf_ctrl_inst(
    .clk         (clk                ),
    .rst         (rst                ),

    .start       (start              ),
    .row_num     (row_num            ),
    .calc_num    (channel_num[7:4]   ),

    .m_req       (out_buf_req        ),
    .s_data_valid(ctrl_m_data_valid  ),
    .s_data_last (ctrl_m_data_last   ),
    .s_req       (ctrl_m_req         ) 
);

sppf_out_buf_top sppf_out_buf_top_inst(
    .clk                (clk                ),
    .rst                (rst                ),
    
    .start              (start              ),
    .col_num            (col_channel_num    ), // col_num = col * channel
    .row_num            (row_num            ),
    .calc_cout_num      (channel_num[7:4]   ),
    .addr               (m_addr             ),

    .s_data             (calc_m_data        ),
    .s_data_valid       (calc_m_data_valid  ),
    .s_data_last        (calc_m_data_last   ),
    .s_data_req         (out_buf_req        ),

    .m_data             (m_data             ),
    .m_data_valid       (m_data_valid       ),
    .m_data_last        (m_data_last        ),
    .m_data_ready       (m_data_ready       ),

    .cmd_addr           (m_cmd_addr         ),
    .cmd_len            (m_cmd_len          ),
    .cmd_valid          (m_cmd_valid        ),
    .cmd_ready          (m_cmd_ready        ),

    .calc_end           (calc_end           )
);
   
    
endmodule