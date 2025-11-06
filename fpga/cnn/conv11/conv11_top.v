module conv11_top (
    input          clk              ,
    input          rst              ,

    input          start            ,
    input          en_relu          ,
    input  [31:0]  s_data_addr      ,
    input  [31:0]  m_data_addr      ,
    input  [31:0]  weight_addr      ,
    input  [13:0]  col_channel_num  , //col_channel_num = col * channel
    input  [13:0]  m_data_len       ,
    input  [9:0]   col_num          , //col_num = col
    input  [9:0]   calc_num         ,
    input  [6:0]   clac_cin_num     ,
    input  [6:0]   calc_cout_num    ,
    input  [9:0]   row_num          ,
    input  [9:0]   channel_in_num   ,
    input  [8:0]   channel_out_num  ,
    input  [31:0]  weight_len       ,
    input  [11:0]  weight_num       ,
    input  [15:0]  scale            ,
    input  [ 7:0]  zero3            ,

    output         calc_end         ,

    input  [127:0] s_data           ,
    input          s_data_valid     ,
    input          s_data_last      ,
    output         s_data_ready     ,

    input  [127:0] weight           ,
    input          weight_valid     ,
    input          weight_last      ,
    output         weight_ready     ,

    output [127:0] m_data           ,
    output         m_data_valid     ,
    output         m_data_last      ,
    input          m_data_ready     ,

    output [31:0]  s_data_cmd_addr  ,
    output [31:0]  s_data_cmd_len   ,
    output         s_data_cmd_valid ,
    input          s_data_cmd_ready ,
    
    output [31:0]  m_data_cmd_addr  ,
    output [31:0]  m_data_cmd_len   ,
    output         m_data_cmd_valid ,
    input          m_data_cmd_ready ,

    output [31:0]  weight_cmd_addr  ,
    output [31:0]  weight_cmd_len   ,
    output         weight_cmd_valid ,
    input          weight_cmd_ready 
);

wire         in_buf_m_req            ;
wire [127:0] in_buf_m_data           ;
wire         in_buf_m_data_valid     ;
wire         in_buf_m_data_last      ;

wire [127:0] in_ctrl_m_data          ;
wire         in_ctrl_m_data_valid    ;
wire         in_ctrl_m_data_last     ;
wire         in_ctrl_m_req           ;

wire         weight_m_req       ;
wire [127:0] weight_m_data_0    ;
wire [127:0] weight_m_data_1    ;
wire [127:0] weight_m_data_2    ;
wire [127:0] weight_m_data_3    ;
wire [127:0] weight_m_data_4    ;
wire [127:0] weight_m_data_5    ;
wire [127:0] weight_m_data_6    ;
wire [127:0] weight_m_data_7    ;
wire [127:0] weight_m_data_8    ;
wire [127:0] weight_m_data_9    ;
wire [127:0] weight_m_data_10   ;
wire [127:0] weight_m_data_11   ;
wire [127:0] weight_m_data_12   ;
wire [127:0] weight_m_data_13   ;
wire [127:0] weight_m_data_14   ;
wire [127:0] weight_m_data_15   ;
wire         weight_m_data_valid;
wire         weight_m_data_last ;

wire [19:0]  calc_m_data_0    ;
wire [19:0]  calc_m_data_1    ;
wire [19:0]  calc_m_data_2    ;
wire [19:0]  calc_m_data_3    ;
wire [19:0]  calc_m_data_4    ;
wire [19:0]  calc_m_data_5    ;
wire [19:0]  calc_m_data_6    ;
wire [19:0]  calc_m_data_7    ;
wire [19:0]  calc_m_data_8    ;
wire [19:0]  calc_m_data_9    ;
wire [19:0]  calc_m_data_10   ;
wire [19:0]  calc_m_data_11   ;
wire [19:0]  calc_m_data_12   ;
wire [19:0]  calc_m_data_13   ;
wire [19:0]  calc_m_data_14   ;
wire [19:0]  calc_m_data_15   ;
wire         calc_m_data_valid;
wire         calc_m_data_last ;

wire [7:0]  add_m_data_0    ;
wire [7:0]  add_m_data_1    ;
wire [7:0]  add_m_data_2    ;
wire [7:0]  add_m_data_3    ;
wire [7:0]  add_m_data_4    ;
wire [7:0]  add_m_data_5    ;
wire [7:0]  add_m_data_6    ;
wire [7:0]  add_m_data_7    ;
wire [7:0]  add_m_data_8    ;
wire [7:0]  add_m_data_9    ;
wire [7:0]  add_m_data_10   ;
wire [7:0]  add_m_data_11   ;
wire [7:0]  add_m_data_12   ;
wire [7:0]  add_m_data_13   ;
wire [7:0]  add_m_data_14   ;
wire [7:0]  add_m_data_15   ;
wire        add_m_data_valid;
wire        add_m_data_last ;

wire        calc_ready   ;

wire        calc_first   ;
wire        calc_last    ;

wire [63:0] bias_data    ;
wire        bias_req     ;
wire        bias_valid   ;
wire        bias_last    ;

wire        calc_mul_last;

conv11_data_in_buf_top conv11_data_in_buf_top_inst(
    .clk              (clk                ),
    .rst              (rst                ),

    .start            (start              ),
    .base_addr        (s_data_addr        ),
    .col_num          (col_channel_num    ), //col_num = col * channel
    .row_num          (row_num            ),

    .s_data           (s_data             ),
    .s_data_valid     (s_data_valid       ),
    .s_data_last      (s_data_last        ),
    .s_data_ready     (s_data_ready       ),

    .m_req            (in_buf_m_req       ),
    .m_data           (in_buf_m_data      ),
    .m_data_valid     (in_buf_m_data_valid),
    .m_data_last      (in_buf_m_data_last ),

    .cmd_addr         (s_data_cmd_addr    ),
    .cmd_len          (s_data_cmd_len     ),
    .cmd_valid        (s_data_cmd_valid   ),
    .cmd_ready        (s_data_cmd_ready   )  
);

conv11_weight conv11_weight_inst(
    .clk         (clk                ),
    .rst         (rst                ),

    .start       (start              ),
    .addr        (weight_addr        ),
    .len         (weight_len         ),
    .weight_num  (weight_num         ),
    .calc_end    (calc_end           ),
    .cout_num    (channel_out_num    ),

    .s_data      (weight             ),
    .s_data_valid(weight_valid       ),
    .s_data_last (weight_last        ),
    .s_data_ready(weight_ready       ),

    .m_req       (weight_m_req       ),
    .m_data_0    (weight_m_data_0    ),
    .m_data_1    (weight_m_data_1    ),
    .m_data_2    (weight_m_data_2    ),
    .m_data_3    (weight_m_data_3    ),
    .m_data_4    (weight_m_data_4    ),
    .m_data_5    (weight_m_data_5    ),
    .m_data_6    (weight_m_data_6    ),
    .m_data_7    (weight_m_data_7    ),
    .m_data_8    (weight_m_data_8    ),
    .m_data_9    (weight_m_data_9    ),
    .m_data_10   (weight_m_data_10   ),
    .m_data_11   (weight_m_data_11   ),
    .m_data_12   (weight_m_data_12   ),
    .m_data_13   (weight_m_data_13   ),
    .m_data_14   (weight_m_data_14   ),
    .m_data_15   (weight_m_data_15   ),
    .m_data_valid(weight_m_data_valid),
    .m_data_last (weight_m_data_last ),
    .bias_req    (bias_req           ),
    .bias_data   (bias_data          ),
    .bias_valid  (bias_valid         ),
    .bias_last   (bias_last          ),


    .cmd_addr    (weight_cmd_addr    ),
    .cmd_len     (weight_cmd_len     ),
    .cmd_valid   (weight_cmd_valid   ),
    .cmd_ready   (weight_cmd_ready   )
);

conv11_data_in_ctrl conv11_data_in_ctrl_inst(
    .clk             (clk                 ),
    .rst             (rst                 ),

    .start           (start               ),
    .col_num         (col_num             ), //col_num = col
    .channel_in_num  (channel_in_num      ),
    .channel_out_num (channel_out_num     ),
    
    .s_data          (in_buf_m_data       ),
    .s_data_valid    (in_buf_m_data_valid ),
    .s_data_last     (in_buf_m_data_last  ),
    .s_data_req      (in_buf_m_req        ),

    .m_data          (in_ctrl_m_data      ),
    .m_data_valid    (in_ctrl_m_data_valid),
    .m_data_last     (in_ctrl_m_data_last ),
    .m_data_req      (in_ctrl_m_req       ) 
);

conv11_ctrl conv11_ctrl_inst(
    .clk          (clk                 ),
    .rst          (rst                 ),
 
    .start        (start               ),
    .row_num      (row_num             ),
    .calc_num     (calc_num            ),
    .clac_cin_num (clac_cin_num        ),
    .weight_valid (weight_m_data_valid ),
    .weight_last  (weight_m_data_last  ),
    .data_in_valid(in_ctrl_m_data_valid),
    .data_in_last (in_ctrl_m_data_last ),
    .calc_ready   (calc_ready          ),

    .calc_first   (calc_first          ),
    .calc_last    (calc_last           ),

    .data_req     (in_ctrl_m_req       ),
    .weight_req   (weight_m_req        ),
    .bias_req     (bias_req            ),

    .mul_last     (calc_mul_last       )  
);

conv11_calc conv11_calc_inst(
    .clk         (clk                 ),
    .rst         (rst                 ),

    .start       (start               ),

    .weight_0    (weight_m_data_0     ),
    .weight_1    (weight_m_data_1     ),
    .weight_2    (weight_m_data_2     ),
    .weight_3    (weight_m_data_3     ),
    .weight_4    (weight_m_data_4     ),
    .weight_5    (weight_m_data_5     ),
    .weight_6    (weight_m_data_6     ),
    .weight_7    (weight_m_data_7     ),
    .weight_8    (weight_m_data_8     ),
    .weight_9    (weight_m_data_9     ),
    .weight_10   (weight_m_data_10    ),
    .weight_11   (weight_m_data_11    ),
    .weight_12   (weight_m_data_12    ),
    .weight_13   (weight_m_data_13    ),
    .weight_14   (weight_m_data_14    ),
    .weight_15   (weight_m_data_15    ),
    .weight_valid(weight_m_data_valid ),
    .weight_last (weight_m_data_last  ),

    .s_data      (in_ctrl_m_data      ),
    .s_data_valid(in_ctrl_m_data_valid),
    .s_data_last (in_ctrl_m_data_last ),

    .m_data_0    (calc_m_data_0       ),
    .m_data_1    (calc_m_data_1       ),
    .m_data_2    (calc_m_data_2       ),
    .m_data_3    (calc_m_data_3       ),
    .m_data_4    (calc_m_data_4       ),
    .m_data_5    (calc_m_data_5       ),
    .m_data_6    (calc_m_data_6       ),
    .m_data_7    (calc_m_data_7       ),
    .m_data_8    (calc_m_data_8       ),
    .m_data_9    (calc_m_data_9       ),
    .m_data_10   (calc_m_data_10      ),
    .m_data_11   (calc_m_data_11      ),
    .m_data_12   (calc_m_data_12      ),
    .m_data_13   (calc_m_data_13      ),
    .m_data_14   (calc_m_data_14      ),
    .m_data_15   (calc_m_data_15      ),
    .m_data_valid(calc_m_data_valid   ),
    .m_data_last (calc_m_data_last    ),

    .mul_last    (calc_mul_last       )     
);

conv11_add conv11_add_inst(
    .clk         (clk              ),
    .rst         (rst              ),

    .start       (start            ),
    .en_relu     (en_relu          ),
    .scale       (scale            ),
    .zero        (zero3            ),

    .calc_first  (calc_first       ),
    .calc_last   (calc_last        ),
    .bias_data   (bias_data        ),
    .bias_valid  (bias_valid       ),
    .bias_last   (bias_last        ),

    .s_data_0    (calc_m_data_0    ),
    .s_data_1    (calc_m_data_1    ),
    .s_data_2    (calc_m_data_2    ),
    .s_data_3    (calc_m_data_3    ),
    .s_data_4    (calc_m_data_4    ),
    .s_data_5    (calc_m_data_5    ),
    .s_data_6    (calc_m_data_6    ),
    .s_data_7    (calc_m_data_7    ),
    .s_data_8    (calc_m_data_8    ),
    .s_data_9    (calc_m_data_9    ),
    .s_data_10   (calc_m_data_10   ),
    .s_data_11   (calc_m_data_11   ),
    .s_data_12   (calc_m_data_12   ),
    .s_data_13   (calc_m_data_13   ),
    .s_data_14   (calc_m_data_14   ),
    .s_data_15   (calc_m_data_15   ),
    .s_data_valid(calc_m_data_valid),
    .s_data_last (calc_m_data_last ),

    .m_data_0    (add_m_data_0    ),
    .m_data_1    (add_m_data_1    ),
    .m_data_2    (add_m_data_2    ),
    .m_data_3    (add_m_data_3    ),
    .m_data_4    (add_m_data_4    ),
    .m_data_5    (add_m_data_5    ),
    .m_data_6    (add_m_data_6    ),
    .m_data_7    (add_m_data_7    ),
    .m_data_8    (add_m_data_8    ),
    .m_data_9    (add_m_data_9    ),
    .m_data_10   (add_m_data_10   ),
    .m_data_11   (add_m_data_11   ),
    .m_data_12   (add_m_data_12   ),
    .m_data_13   (add_m_data_13   ),
    .m_data_14   (add_m_data_14   ),
    .m_data_15   (add_m_data_15   ),
    .m_data_valid(add_m_data_valid),
    .m_data_last (add_m_data_last )
);

conv11_data_out_buf_top conv11_data_out_buf_top_inst(
    .clk              (clk              ),
    .rst              (rst              ),

    .start            (start            ),
    .addr             (m_data_addr      ),
    .len              (m_data_len       ),
    .calc_cout_num    (calc_cout_num    ),
    .row_num          (row_num          ),

    .s_data_0         (add_m_data_0     ),
    .s_data_1         (add_m_data_1     ),
    .s_data_2         (add_m_data_2     ),
    .s_data_3         (add_m_data_3     ),
    .s_data_4         (add_m_data_4     ),
    .s_data_5         (add_m_data_5     ),
    .s_data_6         (add_m_data_6     ),
    .s_data_7         (add_m_data_7     ),
    .s_data_8         (add_m_data_8     ),
    .s_data_9         (add_m_data_9     ),
    .s_data_10        (add_m_data_10    ),
    .s_data_11        (add_m_data_11    ),
    .s_data_12        (add_m_data_12    ),
    .s_data_13        (add_m_data_13    ),
    .s_data_14        (add_m_data_14    ),
    .s_data_15        (add_m_data_15    ),
    .s_data_valid     (add_m_data_valid ),
    .s_data_last      (add_m_data_last  ),
    .s_data_ready     (calc_ready       ),

    .m_data           (m_data           ),
    .m_data_valid     (m_data_valid     ),
    .m_data_last      (m_data_last      ),
    .m_data_ready     (m_data_ready     ),

    .cmd_addr         (m_data_cmd_addr  ),
    .cmd_len          (m_data_cmd_len   ),
    .cmd_valid        (m_data_cmd_valid ),
    .cmd_ready        (m_data_cmd_ready ),

    .calc_end         (calc_end         )
);
    
endmodule