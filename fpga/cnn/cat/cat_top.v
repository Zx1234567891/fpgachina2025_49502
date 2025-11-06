module cat_top (
    input          clk                ,
    input          rst                ,

    input          start              ,
    input  [31:0]  s_addr_0           ,
    input  [31:0]  s_addr_1           ,
    input  [31:0]  m_addr             ,
    input  [12:0]  col_num            , // col_num = col * channel
    input  [7:0]   row_num            ,
    input  [8:0]   channel_num        ,
    input  [15:0]  scale_0            ,
    input  [15:0]  scale_1            ,
    input  [31:0]  scale_2            ,
    input  [ 7:0]  zero_0             ,
    input  [ 7:0]  zero_1             ,

    input  [127:0] s_data_0           ,
    input          s_data_0_valid     ,
    input          s_data_0_last      ,
    output         s_data_0_ready     ,

    input  [127:0] s_data_1           ,
    input          s_data_1_valid     ,
    input          s_data_1_last      ,
    output         s_data_1_ready     ,

    output [31:0]  s_cmd_addr_0       ,
    output [31:0]  s_cmd_len_0        ,
    output         s_cmd_valid_0      ,
    input          s_cmd_ready_0      ,   

    output [31:0]  s_cmd_addr_1       ,
    output [31:0]  s_cmd_len_1        ,
    output         s_cmd_valid_1      ,
    input          s_cmd_ready_1      ,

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

wire [127:0] in_buf_data_0      ;
wire         in_buf_data_valid_0;
wire         in_buf_data_valid_1;
wire         in_buf_data_last   ;
wire         in_buf_data_req    ;

wire [127:0] calc_m_data        ; 
wire         calc_m_data_valid  ; 
wire         calc_m_data_last   ; 

wire         out_buf_req        ;

cat_in_buf_top cat_in_buf_top_inst(
    .clk                (clk                ),
    .rst                (rst                ),

    .start              (start              ),
    .addr_0             (s_addr_0           ),
    .addr_1             (s_addr_1           ),
    .col_num            (col_num            ), // col_num = col * channel
    .row_num            (row_num            ),
    .channel_num        (channel_num        ),

    .s_data_0           (s_data_0           ),
    .s_data_0_valid     (s_data_0_valid     ),
    .s_data_0_last      (s_data_0_last      ),
    .s_data_0_ready     (s_data_0_ready     ),

    .s_data_1           (s_data_1           ),
    .s_data_1_valid     (s_data_1_valid     ),
    .s_data_1_last      (s_data_1_last      ),
    .s_data_1_ready     (s_data_1_ready     ),

    .m_data             (in_buf_data_0      ),
    .m_data_valid_0     (in_buf_data_valid_0),
    .m_data_valid_1     (in_buf_data_valid_1),
    .m_data_last        (in_buf_data_last   ),
    .m_data_req         (in_buf_data_req    ), 

    .m_cmd_addr_0       (s_cmd_addr_0       ),
    .m_cmd_len_0        (s_cmd_len_0        ),
    .m_cmd_valid_0      (s_cmd_valid_0      ),
    .m_cmd_ready_0      (s_cmd_ready_0      ),   

    .m_cmd_addr_1       (s_cmd_addr_1       ),
    .m_cmd_len_1        (s_cmd_len_1        ),
    .m_cmd_valid_1      (s_cmd_valid_1      ),
    .m_cmd_ready_1      (s_cmd_ready_1      )  
);

cat_calc cat_calc_inst(
    .clk         (clk                ),
    .rst         (rst                ),

    .start       (start              ),

    .scale_0     (scale_0            ),
    .scale_1     (scale_1            ),
    .scale_2     (scale_2            ),
    .zero_0      (zero_0             ),
    .zero_1      (zero_1             ),

    .s_data_0      (in_buf_data_0      ),
    .s_data_valid_0(in_buf_data_valid_0),
    .s_data_valid_1(in_buf_data_valid_1),
    .s_data_last   (in_buf_data_last   ),

    .m_data      (calc_m_data        ),
    .m_data_valid(calc_m_data_valid  ),
    .m_data_last (calc_m_data_last   ) 
);

cat_ctrl cat_ctrl_inst(
    .clk         (clk                ),
    .rst         (rst                ),

    .start       (start              ),
    .row_num     (row_num            ),

    .m_req       (out_buf_req        ),
    .s_data_valid(in_buf_data_valid_0),
    .s_data_last (in_buf_data_last   ),
    .s_req       (in_buf_data_req    ) 
);

cat_out_buf_top cat_out_buf_top_inst(
    .clk                (clk                ),
    .rst                (rst                ),
    
    .start              (start              ),
    .col_num            (col_num            ), // col_num = col * channel
    .row_num            (row_num            ),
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