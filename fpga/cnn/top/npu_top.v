module npu_top #(
    parameter REG_BASE_ADDR  = 32'h8000_0000,
    parameter REG_MEM_DP     = 32'd1024     
) (
    input         clk                      ,
    input         rst                      ,

    //reg 
    input          s_axi_awvalid           ,
    output         s_axi_awready           ,
    input  [31:0]  s_axi_awaddr            ,

    input          s_axi_wvalid            ,
    output         s_axi_wready            ,
    input   [31:0] s_axi_wdata             ,
    input   [ 3:0] s_axi_wstrb             ,

    output         s_axi_bvalid            ,
    input          s_axi_bready            ,
    output  [ 1:0] s_axi_bresp             ,

    input          s_axi_arvalid           ,
    output         s_axi_arready           ,
    input   [31:0] s_axi_araddr            ,

    output         s_axi_rvalid            ,
    input          s_axi_rready            ,
    output  [31:0] s_axi_rdata             ,
    output  [ 1:0] s_axi_rresp             ,

    output         npu_calc_end            ,

    output [31:0]  s_0_cmd_addr            ,
    output [31:0]  s_0_cmd_len             ,
    output         s_0_cmd_valid           ,
    input          s_0_cmd_ready           ,

    output [31:0]  s_1_cmd_addr            ,
    output [31:0]  s_1_cmd_len             ,
    output         s_1_cmd_valid           ,
    input          s_1_cmd_ready           ,

    output [31:0]  s_2_cmd_addr            ,
    output [31:0]  s_2_cmd_len             ,
    output         s_2_cmd_valid           ,
    input          s_2_cmd_ready           ,

    output [31:0]  s_3_cmd_addr            ,
    output [31:0]  s_3_cmd_len             ,
    output         s_3_cmd_valid           ,
    input          s_3_cmd_ready           ,

    output [31:0]  m_0_cmd_addr            ,
    output [31:0]  m_0_cmd_len             ,
    output         m_0_cmd_valid           ,
    input          m_0_cmd_ready           ,

    output [31:0]  m_1_cmd_addr            ,
    output [31:0]  m_1_cmd_len             ,
    output         m_1_cmd_valid           ,
    input          m_1_cmd_ready           ,

    input  [127:0] s_data_0                ,
    input          s_data_0_valid          ,
    input          s_data_0_last           ,
    output         s_data_0_ready          ,

    input  [127:0] s_data_1                ,
    input          s_data_1_valid          ,
    input          s_data_1_last           ,
    output         s_data_1_ready          ,

    input  [127:0] s_data_2                ,
    input          s_data_2_valid          ,
    input          s_data_2_last           ,
    output         s_data_2_ready          ,

    input  [127:0] s_data_3                ,
    input          s_data_3_valid          ,
    input          s_data_3_last           ,
    output         s_data_3_ready          ,

    output [127:0] m_data_0                ,
    output         m_data_0_valid          ,
    input          m_data_0_last           ,
    input          m_data_0_ready          ,

    output [127:0] m_data_1                ,
    output         m_data_1_valid          ,
    input          m_data_1_last           ,
    input          m_data_1_ready          


);

wire        conv33_start          ;
wire        conv33_calc_end       ;
(* mark_debug = "true" *)wire [31:0] conv33_s_addr         ;
(* mark_debug = "true" *)wire [31:0] conv33_m_addr         ;
(* mark_debug = "true" *)wire [31:0] conv33_weight_addr    ;
(* mark_debug = "true" *)wire [12:0] conv33_col_channel_num;
(* mark_debug = "true" *)wire [12:0] conv33_m_data_len     ;
(* mark_debug = "true" *)wire [8:0]  conv33_col_num        ;
(* mark_debug = "true" *)wire [8:0]  conv33_calc_num       ;
(* mark_debug = "true" *)wire [6:0]  conv33_calc_cin_num   ;
(* mark_debug = "true" *)wire [6:0]  conv33_calc_cout_num  ;
(* mark_debug = "true" *)wire [9:0]  conv33_calc_row_num   ;
(* mark_debug = "true" *)wire [8:0]  conv33_channel_in_num ;
(* mark_debug = "true" *)wire [8:0]  conv33_channel_out_num;
(* mark_debug = "true" *)wire [31:0] conv33_weight_len     ;
(* mark_debug = "true" *)wire [11:0] conv33_weight_num     ;
(* mark_debug = "true" *)wire [15:0] conv33_scale          ;
(* mark_debug = "true" *)wire [7:0]  conv33_zero1          ;
(* mark_debug = "true" *)wire [7:0]  conv33_zero3          ;
(* mark_debug = "true" *)wire        conv33_stride         ; 
(* mark_debug = "true" *)wire        conv33_en_conv11      ;
(* mark_debug = "true" *)wire        conv33_en_relu        ;

wire        conv11_start          ;
wire        conv11_calc_end       ;
wire [31:0] conv11_s_addr         ;
wire [31:0] conv11_m_addr         ;
wire [31:0] conv11_weight_addr    ;
wire [13:0] conv11_col_channel_num;
wire [13:0] conv11_m_data_len     ;
wire [9:0]  conv11_col_num        ;
wire [9:0]  conv11_calc_num       ;
wire [6:0]  conv11_calc_cin_num   ;
wire [6:0]  conv11_calc_cout_num  ;
wire [9:0]  conv11_calc_row_num   ;
wire [9:0]  conv11_channel_in_num ;
wire [8:0]  conv11_channel_out_num;
wire [31:0] conv11_weight_len     ;
wire [11:0] conv11_weight_num     ;
wire [15:0] conv11_scale          ;
wire [7:0]  conv11_zero3          ;
wire        conv11_relu           ;

wire        add_start             ;
wire        add_calc_end          ;
wire [31:0] add_s_addr_0          ;
wire [31:0] add_s_addr_1          ;
wire [31:0] add_m_addr            ;
wire [11:0] add_col_num           ;
wire [7:0]  add_row_num           ;
wire [15:0] add_scale_1           ;
wire [15:0] add_scale_2           ;
wire [31:0] add_scale_3           ;
wire [7:0]  add_zero_1            ;
wire [7:0]  add_zero_2            ;

wire        cat_start             ;
wire        cat_calc_end          ;
wire [31:0] cat_s_addr_0          ;
wire [31:0] cat_s_addr_1          ;
wire [31:0] cat_m_addr            ;
wire [12:0] cat_col_num           ;
wire [7:0]  cat_row_num           ;
wire [8:0]  cat_channel_num       ;
wire [15:0] cat_scale_1           ;
wire [15:0] cat_scale_2           ;
wire [31:0] cat_scale_3           ;
wire [7:0]  cat_zero_1            ;
wire [7:0]  cat_zero_2            ;

wire        sppf_start            ;
wire        sppf_calc_end         ;
wire [31:0] sppf_s_addr           ;
wire [31:0] sppf_m_addr           ;
wire [11:0] sppf_col_channel_num  ;
wire [4:0]  sppf_col_num          ;
wire [4:0]  sppf_row_num          ;
wire [7:0]  sppf_channel_num      ;

wire        upsample_start        ;
wire        upsample_calc_end     ;
wire [31:0] upsample_s_addr       ;
wire [31:0] upsample_m_addr       ;
wire [5:0]  upsample_row_num      ;
wire [7:0]  upsample_channel_num  ;
wire [11:0] upsample_len          ;

wire        focus_start           ;
wire        focus_calc_end        ;
wire [31:0] focus_s_addr          ;
wire [31:0] focus_m_addr          ;
wire [9:0]  focus_row_num         ;
wire [11:0] focus_len             ; 

wire [127:0] s_conv33_s_data      ;
wire         s_conv33_s_data_valid;
wire         s_conv33_s_data_last ;
wire         s_conv33_s_data_ready;

wire [127:0] s_conv33_weight      ;
wire         s_conv33_weight_valid;
wire         s_conv33_weight_last ;
wire         s_conv33_weight_ready;

wire [127:0] s_conv33_m_data      ;
wire         s_conv33_m_data_valid;
wire         s_conv33_m_data_last ;
wire         s_conv33_m_data_ready;

wire [127:0] s_conv11_s_data      ;
wire         s_conv11_s_data_valid;
wire         s_conv11_s_data_last ;
wire         s_conv11_s_data_ready;

wire [127:0] s_conv11_weight      ;
wire         s_conv11_weight_valid;
wire         s_conv11_weight_last ;
wire         s_conv11_weight_ready;

wire [127:0] s_conv11_m_data      ;
wire         s_conv11_m_data_valid;
wire         s_conv11_m_data_last ;
wire         s_conv11_m_data_ready;

wire [127:0] s_add_s_data_0       ; 
wire         s_add_s_data_0_valid ; 
wire         s_add_s_data_0_last  ; 
wire         s_add_s_data_0_ready ; 

wire [127:0] s_add_s_data_1       ; 
wire         s_add_s_data_1_valid ; 
wire         s_add_s_data_1_last  ; 
wire         s_add_s_data_1_ready ; 

wire [127:0] s_add_m_data         ; 
wire         s_add_m_data_valid   ; 
wire         s_add_m_data_last    ; 
wire         s_add_m_data_ready   ; 

wire [127:0] s_cat_s_data_0       ; 
wire         s_cat_s_data_0_valid ; 
wire         s_cat_s_data_0_last  ; 
wire         s_cat_s_data_0_ready ; 

wire [127:0] s_cat_s_data_1       ; 
wire         s_cat_s_data_1_valid ; 
wire         s_cat_s_data_1_last  ; 
wire         s_cat_s_data_1_ready ; 

wire [127:0] s_cat_m_data         ; 
wire         s_cat_m_data_valid   ; 
wire         s_cat_m_data_last    ; 
wire         s_cat_m_data_ready   ; 

wire [127:0] s_sppf_s_data        ;  
wire         s_sppf_s_data_valid  ;  
wire         s_sppf_s_data_last   ;  
wire         s_sppf_s_data_ready  ;  

wire [127:0] s_sppf_m_data        ;  
wire         s_sppf_m_data_valid  ;  
wire         s_sppf_m_data_last   ;  
wire         s_sppf_m_data_ready  ;  

wire [127:0] s_upsample_s_data      ;  
wire         s_upsample_s_data_valid;  
wire         s_upsample_s_data_last ;  
wire         s_upsample_s_data_ready;  

wire [127:0] s_upsample_m_data      ;  
wire         s_upsample_m_data_valid;  
wire         s_upsample_m_data_last ;  
wire         s_upsample_m_data_ready;  

wire [127:0] s_focus_s_data         ; 
wire         s_focus_s_data_valid   ; 
wire         s_focus_s_data_last    ; 
wire         s_focus_s_data_ready   ; 

wire [127:0] s_focus_m_data         ;
wire         s_focus_m_data_valid   ;
wire         s_focus_m_data_last    ;
wire         s_focus_m_data_ready   ;

wire [127:0] conv33_s_data          ;
wire         conv33_s_data_valid    ;
wire         conv33_s_data_last     ;
wire         conv33_s_data_ready    ;

wire [127:0] conv33_weight           ;
wire         conv33_weight_valid     ;
wire         conv33_weight_last      ;
wire         conv33_weight_ready     ;

wire [127:0] conv33_m_data           ;
wire         conv33_m_data_valid     ;
wire         conv33_m_data_last      ;
wire         conv33_m_data_ready     ;

wire [31:0]  conv33_s_data_cmd_addr  ;
wire [31:0]  conv33_s_data_cmd_len   ;
wire         conv33_s_data_cmd_valid ;
wire         conv33_s_data_cmd_ready ;
    
wire [31:0]  conv33_m_data_cmd_addr  ;
wire [31:0]  conv33_m_data_cmd_len   ;
wire         conv33_m_data_cmd_valid ;
wire         conv33_m_data_cmd_ready ;

wire [31:0]  conv33_weight_cmd_addr  ;
wire [31:0]  conv33_weight_cmd_len   ;
wire         conv33_weight_cmd_valid ;
wire         conv33_weight_cmd_ready ;

wire [127:0] conv11_s_data           ;
wire         conv11_s_data_valid     ;
wire         conv11_s_data_last      ;
wire         conv11_s_data_ready     ;

wire [127:0] conv11_weight           ;
wire         conv11_weight_valid     ;
wire         conv11_weight_last      ;
wire         conv11_weight_ready     ;

wire [127:0] conv11_m_data           ;
wire         conv11_m_data_valid     ;
wire         conv11_m_data_last      ;
wire         conv11_m_data_ready     ;

wire [31:0]  conv11_s_data_cmd_addr  ;
wire [31:0]  conv11_s_data_cmd_len   ;
wire         conv11_s_data_cmd_valid ;
wire         conv11_s_data_cmd_ready ;
    
wire [31:0]  conv11_m_data_cmd_addr  ;
wire [31:0]  conv11_m_data_cmd_len   ;
wire         conv11_m_data_cmd_valid ;
wire         conv11_m_data_cmd_ready ;

wire [31:0]  conv11_weight_cmd_addr  ;
wire [31:0]  conv11_weight_cmd_len   ;
wire         conv11_weight_cmd_valid ;
wire         conv11_weight_cmd_ready ;

wire [127:0] add_s_data_0            ;
wire         add_s_data_0_valid      ;
wire         add_s_data_0_last       ;
wire         add_s_data_0_ready      ;

wire [127:0] add_s_data_1            ;
wire         add_s_data_1_valid      ;
wire         add_s_data_1_last       ;
wire         add_s_data_1_ready      ;

wire [31:0]  add_s_cmd_addr_0        ;
wire [31:0]  add_s_cmd_len_0         ;
wire         add_s_cmd_valid_0       ;
wire         add_s_cmd_ready_0       ;   

wire [31:0]  add_s_cmd_addr_1        ;
wire [31:0]  add_s_cmd_len_1         ;
wire         add_s_cmd_valid_1       ;
wire         add_s_cmd_ready_1       ;

wire [127:0] add_m_data              ;
wire         add_m_data_valid        ;
wire         add_m_data_last         ;
wire         add_m_data_ready        ;

wire [31:0]  add_m_cmd_addr          ;
wire [31:0]  add_m_cmd_len           ;
wire         add_m_cmd_valid         ;
wire         add_m_cmd_ready         ;

wire [127:0] cat_s_data_0            ;
wire         cat_s_data_0_valid      ;
wire         cat_s_data_0_last       ;
wire         cat_s_data_0_ready      ;

wire [127:0] cat_s_data_1            ;
wire         cat_s_data_1_valid      ;
wire         cat_s_data_1_last       ;
wire         cat_s_data_1_ready      ;

wire [31:0]  cat_s_cmd_addr_0        ;
wire [31:0]  cat_s_cmd_len_0         ;
wire         cat_s_cmd_valid_0       ;
wire         cat_s_cmd_ready_0       ;   

wire [31:0]  cat_s_cmd_addr_1        ;
wire [31:0]  cat_s_cmd_len_1         ;
wire         cat_s_cmd_valid_1       ;
wire         cat_s_cmd_ready_1       ;

wire [127:0] cat_m_data              ;
wire         cat_m_data_valid        ;
wire         cat_m_data_last         ;
wire         cat_m_data_ready        ;

wire [31:0]  cat_m_cmd_addr          ;
wire [31:0]  cat_m_cmd_len           ;
wire         cat_m_cmd_valid         ;
wire         cat_m_cmd_ready         ;

wire [127:0] sppf_s_data             ;
wire         sppf_s_data_valid       ;
wire         sppf_s_data_last        ;
wire         sppf_s_data_ready       ;

wire [31:0]  sppf_s_cmd_addr         ;
wire [31:0]  sppf_s_cmd_len          ;
wire         sppf_s_cmd_valid        ;
wire         sppf_s_cmd_ready        ;   

wire [127:0] sppf_m_data             ;
wire         sppf_m_data_valid       ;
wire         sppf_m_data_last        ;
wire         sppf_m_data_ready       ;

wire [31:0]  sppf_m_cmd_addr         ;
wire [31:0]  sppf_m_cmd_len          ;
wire         sppf_m_cmd_valid        ;
wire         sppf_m_cmd_ready        ;

wire [127:0] upsample_s_data         ;
wire         upsample_s_data_valid   ;
wire         upsample_s_data_last    ;
wire         upsample_s_data_ready   ;

wire [127:0] upsample_m_data         ;
wire         upsample_m_data_valid   ;
wire         upsample_m_data_last    ;
wire         upsample_m_data_ready   ;

wire [31:0]  upsample_s_cmd_addr     ;
wire [31:0]  upsample_s_cmd_len      ;
wire         upsample_s_cmd_valid    ;
wire         upsample_s_cmd_ready    ; 

wire [31:0]  upsample_m_cmd_addr     ;
wire [31:0]  upsample_m_cmd_len      ;
wire         upsample_m_cmd_valid    ;
wire         upsample_m_cmd_ready    ;

wire [127:0] focus_s_data            ;
wire         focus_s_data_valid      ;
wire         focus_s_data_last       ;
wire         focus_s_data_ready      ;

wire [127:0] focus_m_data            ;
wire         focus_m_data_valid      ;
wire         focus_m_data_last       ;
wire         focus_m_data_ready      ;

wire [31:0]  focus_s_cmd_addr        ;
wire [31:0]  focus_s_cmd_len         ;
wire         focus_s_cmd_valid       ;
wire         focus_s_cmd_ready       ; 

wire [31:0]  focus_m_cmd_addr        ;
wire [31:0]  focus_m_cmd_len         ;
wire         focus_m_cmd_valid       ;
wire         focus_m_cmd_ready       ;

wire         m_calc_end              ;
wire         npu_start_calc          ;
wire [15:0]  npu_calc_type           ;

conv3_top conv3_top_inst(
    .clk              (clk                     ),
    .rst              (rst                     ),

    .start            (conv33_start            ),
    .stride           (conv33_stride           ),
    .en_conv11        (conv33_en_conv11        ),
    .en_relu          (conv33_en_relu          ),
    .s_data_addr      (conv33_s_addr           ),
    .m_data_addr      (conv33_m_addr           ),
    .weight_addr      (conv33_weight_addr      ),
    .col_channel_num  (conv33_col_channel_num  ), //col_channel_num = col * channel
    .m_data_len       (conv33_m_data_len       ),
    .col_num          (conv33_col_num          ), //col_num = col
    .calc_num         (conv33_calc_num         ),
    .clac_cin_num     (conv33_calc_cin_num     ),
    .calc_cout_num    (conv33_calc_cout_num    ),
    .row_num          (conv33_calc_row_num     ),
    .channel_in_num   (conv33_channel_in_num   ),
    .channel_out_num  (conv33_channel_out_num  ),
    .weight_len       (conv33_weight_len       ),
    .weight_num       (conv33_weight_num       ),
    .scale            (conv33_scale            ),
    .zero1            (conv33_zero1            ),
    .zero3            (conv33_zero3            ),

    .calc_end         (conv33_calc_end         ),

    .s_data           (s_conv33_s_data         ),
    .s_data_valid     (s_conv33_s_data_valid   ),
    .s_data_last      (s_conv33_s_data_last    ),
    .s_data_ready     (s_conv33_s_data_ready   ),

    .weight           (s_conv33_weight         ),
    .weight_valid     (s_conv33_weight_valid   ),
    .weight_last      (s_conv33_weight_last    ),
    .weight_ready     (s_conv33_weight_ready   ),

    .m_data           (s_conv33_m_data         ),
    .m_data_valid     (s_conv33_m_data_valid   ),
    .m_data_last      (s_conv33_m_data_last    ),
    .m_data_ready     (s_conv33_m_data_ready   ),

    .s_data_cmd_addr  (conv33_s_data_cmd_addr  ),
    .s_data_cmd_len   (conv33_s_data_cmd_len   ),
    .s_data_cmd_valid (conv33_s_data_cmd_valid ),
    .s_data_cmd_ready (conv33_s_data_cmd_ready ),
    
    .m_data_cmd_addr  (conv33_m_data_cmd_addr  ),
    .m_data_cmd_len   (conv33_m_data_cmd_len   ),
    .m_data_cmd_valid (conv33_m_data_cmd_valid ),
    .m_data_cmd_ready (conv33_m_data_cmd_ready ),

    .weight_cmd_addr  (conv33_weight_cmd_addr  ),
    .weight_cmd_len   (conv33_weight_cmd_len   ),
    .weight_cmd_valid (conv33_weight_cmd_valid ),
    .weight_cmd_ready (conv33_weight_cmd_ready )
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) conv33_s_data_pipe(
  .dataIn_valid    (conv33_s_data_valid),
  .dataIn_ready    (conv33_s_data_ready),
  .dataIn_payload  ({conv33_s_data_last, conv33_s_data}),
  .dataOut_valid   (s_conv33_s_data_valid),
  .dataOut_ready   (s_conv33_s_data_ready),
  .dataOut_payload ({s_conv33_s_data_last, s_conv33_s_data}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) conv33_s_weight_pipe(
  .dataIn_valid    (conv33_weight_valid),
  .dataIn_ready    (conv33_weight_ready),
  .dataIn_payload  ({conv33_weight_last, conv33_weight}),
  .dataOut_valid   (s_conv33_weight_valid),
  .dataOut_ready   (s_conv33_weight_ready),
  .dataOut_payload ({s_conv33_weight_last, s_conv33_weight}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) conv33_m_data_pipe(
  .dataIn_valid    (s_conv33_m_data_valid),
  .dataIn_ready    (s_conv33_m_data_ready),
  .dataIn_payload  ({s_conv33_m_data_last, s_conv33_m_data}),
  .dataOut_valid   (conv33_m_data_valid),
  .dataOut_ready   (conv33_m_data_ready),
  .dataOut_payload ({conv33_m_data_last, conv33_m_data}),
  .clk             (clk),
  .reset           (rst)
);

conv11_top conv11_top_inst(
    .clk              (clk                     ),
    .rst              (rst                     ),

    .start            (conv11_start            ),
    .en_relu          (conv11_relu             ),
    .s_data_addr      (conv11_s_addr           ),
    .m_data_addr      (conv11_m_addr           ),
    .weight_addr      (conv11_weight_addr      ),
    .col_channel_num  (conv11_col_channel_num  ), //col_channel_num = col * channel
    .m_data_len       (conv11_m_data_len       ),
    .col_num          (conv11_col_num          ), //col_num = col
    .calc_num         (conv11_calc_num         ),
    .clac_cin_num     (conv11_calc_cin_num     ),
    .calc_cout_num    (conv11_calc_cout_num    ),
    .row_num          (conv11_calc_row_num     ),
    .channel_in_num   (conv11_channel_in_num   ),
    .channel_out_num  (conv11_channel_out_num  ),
    .weight_len       (conv11_weight_len       ),
    .weight_num       (conv11_weight_num       ),
    .scale            (conv11_scale            ),
    .zero3            (conv11_zero3            ),

    .calc_end         (conv11_calc_end         ),

    .s_data           (s_conv11_s_data         ),
    .s_data_valid     (s_conv11_s_data_valid   ),
    .s_data_last      (s_conv11_s_data_last    ),
    .s_data_ready     (s_conv11_s_data_ready   ),

    .weight           (s_conv11_weight         ),
    .weight_valid     (s_conv11_weight_valid   ),
    .weight_last      (s_conv11_weight_last    ),
    .weight_ready     (s_conv11_weight_ready   ),

    .m_data           (s_conv11_m_data         ),
    .m_data_valid     (s_conv11_m_data_valid   ),
    .m_data_last      (s_conv11_m_data_last    ),
    .m_data_ready     (s_conv11_m_data_ready   ),

    .s_data_cmd_addr  (conv11_s_data_cmd_addr  ),
    .s_data_cmd_len   (conv11_s_data_cmd_len   ),
    .s_data_cmd_valid (conv11_s_data_cmd_valid ),
    .s_data_cmd_ready (conv11_s_data_cmd_ready ),
    
    .m_data_cmd_addr  (conv11_m_data_cmd_addr  ),
    .m_data_cmd_len   (conv11_m_data_cmd_len   ),
    .m_data_cmd_valid (conv11_m_data_cmd_valid ),
    .m_data_cmd_ready (conv11_m_data_cmd_ready ),

    .weight_cmd_addr  (conv11_weight_cmd_addr  ),
    .weight_cmd_len   (conv11_weight_cmd_len   ),
    .weight_cmd_valid (conv11_weight_cmd_valid ),
    .weight_cmd_ready (conv11_weight_cmd_ready )
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) conv11_s_data_pipe(
  .dataIn_valid    (conv11_s_data_valid),
  .dataIn_ready    (conv11_s_data_ready),
  .dataIn_payload  ({conv11_s_data_last, conv11_s_data}),
  .dataOut_valid   (s_conv11_s_data_valid),
  .dataOut_ready   (s_conv11_s_data_ready),
  .dataOut_payload ({s_conv11_s_data_last, s_conv11_s_data}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) conv11_s_weight_pipe(
  .dataIn_valid    (conv11_weight_valid),
  .dataIn_ready    (conv11_weight_ready),
  .dataIn_payload  ({conv11_weight_last, conv11_weight}),
  .dataOut_valid   (s_conv11_weight_valid),
  .dataOut_ready   (s_conv11_weight_ready),
  .dataOut_payload ({s_conv11_weight_last, s_conv11_weight}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) conv11_m_data_pipe(
  .dataIn_valid    (s_conv11_m_data_valid),
  .dataIn_ready    (s_conv11_m_data_ready),
  .dataIn_payload  ({s_conv11_m_data_last, s_conv11_m_data}),
  .dataOut_valid   (conv11_m_data_valid),
  .dataOut_ready   (conv11_m_data_ready),
  .dataOut_payload ({conv11_m_data_last, conv11_m_data}),
  .clk             (clk),
  .reset           (rst)
);

add_top add_top_inst(
    .clk                (clk                     ),
    .rst                (rst                     ),

    .start              (add_start               ),
    .s_addr_0           (add_s_addr_0            ),
    .s_addr_1           (add_s_addr_1            ),
    .m_addr             (add_m_addr              ),
    .col_num            (add_col_num             ), // col_num = col * channel
    .row_num            (add_row_num             ),
    .scale_0            (add_scale_1             ),
    .scale_1            (add_scale_2             ),
    .scale_2            (add_scale_3             ),
    .zero_0             (add_zero_1              ),
    .zero_1             (add_zero_2              ),

    .s_data_0           (s_add_s_data_0          ),
    .s_data_0_valid     (s_add_s_data_0_valid    ),
    .s_data_0_last      (s_add_s_data_0_last     ),
    .s_data_0_ready     (s_add_s_data_0_ready    ),

    .s_data_1           (s_add_s_data_1          ),
    .s_data_1_valid     (s_add_s_data_1_valid    ),
    .s_data_1_last      (s_add_s_data_1_last     ),
    .s_data_1_ready     (s_add_s_data_1_ready    ),

    .s_cmd_addr_0       (add_s_cmd_addr_0        ),
    .s_cmd_len_0        (add_s_cmd_len_0         ),
    .s_cmd_valid_0      (add_s_cmd_valid_0       ),
    .s_cmd_ready_0      (add_s_cmd_ready_0       ),   

    .s_cmd_addr_1       (add_s_cmd_addr_1        ),
    .s_cmd_len_1        (add_s_cmd_len_1         ),
    .s_cmd_valid_1      (add_s_cmd_valid_1       ),
    .s_cmd_ready_1      (add_s_cmd_ready_1       ),

    .m_data             (s_add_m_data            ),
    .m_data_valid       (s_add_m_data_valid      ),
    .m_data_last        (s_add_m_data_last       ),
    .m_data_ready       (s_add_m_data_ready      ),

    .m_cmd_addr         (add_m_cmd_addr          ),
    .m_cmd_len          (add_m_cmd_len           ),
    .m_cmd_valid        (add_m_cmd_valid         ),
    .m_cmd_ready        (add_m_cmd_ready         ),

    .calc_end           (add_calc_end            )     
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) add_s_data_0_pipe(
  .dataIn_valid    (add_s_data_0_valid),
  .dataIn_ready    (add_s_data_0_ready),
  .dataIn_payload  ({add_s_data_0_last, add_s_data_0}),
  .dataOut_valid   (s_add_s_data_0_valid),
  .dataOut_ready   (s_add_s_data_0_ready),
  .dataOut_payload ({s_add_s_data_0_last, s_add_s_data_0}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) add_s_data_1_pipe(
  .dataIn_valid    (add_s_data_1_valid),
  .dataIn_ready    (add_s_data_1_ready),
  .dataIn_payload  ({add_s_data_1_last, add_s_data_1}),
  .dataOut_valid   (s_add_s_data_1_valid),
  .dataOut_ready   (s_add_s_data_1_ready),
  .dataOut_payload ({s_add_s_data_1_last, s_add_s_data_1}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) add_m_data_pipe(
  .dataIn_valid    (s_add_m_data_valid),
  .dataIn_ready    (s_add_m_data_ready),
  .dataIn_payload  ({s_add_m_data_last, s_add_m_data}),
  .dataOut_valid   (add_m_data_valid),
  .dataOut_ready   (add_m_data_ready),
  .dataOut_payload ({add_m_data_last, add_m_data}),
  .clk             (clk),
  .reset           (rst)
);


cat_top cat_top_inst(
    .clk                (clk                     ),
    .rst                (rst                     ),

    .start              (cat_start               ),
    .s_addr_0           (cat_s_addr_0            ),
    .s_addr_1           (cat_s_addr_1            ),
    .m_addr             (cat_m_addr              ),
    .col_num            (cat_col_num             ), // col_num = col * channel
    .row_num            (cat_row_num             ),
    .channel_num        (cat_channel_num         ),
    .scale_0            (cat_scale_1             ),
    .scale_1            (cat_scale_2             ),
    .scale_2            (cat_scale_3             ),
    .zero_0             (cat_zero_1              ),
    .zero_1             (cat_zero_2              ),

    .s_data_0           (s_cat_s_data_0          ),
    .s_data_0_valid     (s_cat_s_data_0_valid    ),
    .s_data_0_last      (s_cat_s_data_0_last     ),
    .s_data_0_ready     (s_cat_s_data_0_ready    ),

    .s_data_1           (s_cat_s_data_1          ),
    .s_data_1_valid     (s_cat_s_data_1_valid    ),
    .s_data_1_last      (s_cat_s_data_1_last     ),
    .s_data_1_ready     (s_cat_s_data_1_ready    ),

    .s_cmd_addr_0       (cat_s_cmd_addr_0        ),
    .s_cmd_len_0        (cat_s_cmd_len_0         ),
    .s_cmd_valid_0      (cat_s_cmd_valid_0       ),
    .s_cmd_ready_0      (cat_s_cmd_ready_0       ),   

    .s_cmd_addr_1       (cat_s_cmd_addr_1        ),
    .s_cmd_len_1        (cat_s_cmd_len_1         ),
    .s_cmd_valid_1      (cat_s_cmd_valid_1       ),
    .s_cmd_ready_1      (cat_s_cmd_ready_1       ),

    .m_data             (s_cat_m_data            ),
    .m_data_valid       (s_cat_m_data_valid      ),
    .m_data_last        (s_cat_m_data_last       ),
    .m_data_ready       (s_cat_m_data_ready      ),

    .m_cmd_addr         (cat_m_cmd_addr          ),
    .m_cmd_len          (cat_m_cmd_len           ),
    .m_cmd_valid        (cat_m_cmd_valid         ),
    .m_cmd_ready        (cat_m_cmd_ready         ),

    .calc_end           (cat_calc_end            )    
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) cat_s_data_0_pipe(
  .dataIn_valid    (cat_s_data_0_valid),
  .dataIn_ready    (cat_s_data_0_ready),
  .dataIn_payload  ({cat_s_data_0_last, cat_s_data_0}),
  .dataOut_valid   (s_cat_s_data_0_valid),
  .dataOut_ready   (s_cat_s_data_0_ready),
  .dataOut_payload ({s_cat_s_data_0_last, s_cat_s_data_0}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) cat_s_data_1_pipe(
  .dataIn_valid    (cat_s_data_1_valid),
  .dataIn_ready    (cat_s_data_1_ready),
  .dataIn_payload  ({cat_s_data_1_last, cat_s_data_1}),
  .dataOut_valid   (s_cat_s_data_1_valid),
  .dataOut_ready   (s_cat_s_data_1_ready),
  .dataOut_payload ({s_cat_s_data_1_last, s_cat_s_data_1}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) cat_m_data_pipe(
  .dataIn_valid    (s_cat_m_data_valid),
  .dataIn_ready    (s_cat_m_data_ready),
  .dataIn_payload  ({s_cat_m_data_last, s_cat_m_data}),
  .dataOut_valid   (cat_m_data_valid),
  .dataOut_ready   (cat_m_data_ready),
  .dataOut_payload ({cat_m_data_last, cat_m_data}),
  .clk             (clk),
  .reset           (rst)
);

sppf_top sppf_top_inst(
    .clk                (clk                     ),
    .rst                (rst                     ),

    .start              (sppf_start              ),
    .s_addr             (sppf_s_addr             ),
    .m_addr             (sppf_m_addr             ),
    .col_channel_num    (sppf_col_channel_num    ), //col_channel_num = col * channel
    .col_num            (sppf_col_num            ), //col_num = col
    .row_num            (sppf_row_num            ),
    .channel_num        (sppf_channel_num        ),

    .s_data             (s_sppf_s_data           ),
    .s_data_valid       (s_sppf_s_data_valid     ),
    .s_data_last        (s_sppf_s_data_last      ),
    .s_data_ready       (s_sppf_s_data_ready     ),

    .s_cmd_addr         (sppf_s_cmd_addr         ),
    .s_cmd_len          (sppf_s_cmd_len          ),
    .s_cmd_valid        (sppf_s_cmd_valid        ),
    .s_cmd_ready        (sppf_s_cmd_ready        ),   

    .m_data             (s_sppf_m_data           ),
    .m_data_valid       (s_sppf_m_data_valid     ),
    .m_data_last        (s_sppf_m_data_last      ),
    .m_data_ready       (s_sppf_m_data_ready     ),

    .m_cmd_addr         (sppf_m_cmd_addr         ),
    .m_cmd_len          (sppf_m_cmd_len          ),
    .m_cmd_valid        (sppf_m_cmd_valid        ),
    .m_cmd_ready        (sppf_m_cmd_ready        ),

    .calc_end           (sppf_calc_end           )   
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) sppf_s_data_pipe(
  .dataIn_valid    (sppf_s_data_valid),
  .dataIn_ready    (sppf_s_data_ready),
  .dataIn_payload  ({sppf_s_data_last, sppf_s_data}),
  .dataOut_valid   (s_sppf_s_data_valid),
  .dataOut_ready   (s_sppf_s_data_ready),
  .dataOut_payload ({s_sppf_s_data_last, s_sppf_s_data}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) sppf_m_data_pipe(
  .dataIn_valid    (s_sppf_m_data_valid),
  .dataIn_ready    (s_sppf_m_data_ready),
  .dataIn_payload  ({s_sppf_m_data_last, s_sppf_m_data}),
  .dataOut_valid   (sppf_m_data_valid),
  .dataOut_ready   (sppf_m_data_ready),
  .dataOut_payload ({sppf_m_data_last, sppf_m_data}),
  .clk             (clk),
  .reset           (rst)
);

upsample_top upsample_top_inst(
    .clk              (clk                     ),
    .rst              (rst                     ),
    .start            (upsample_start          ),
    .row_num          (upsample_row_num        ),
    .channel_num      (upsample_channel_num    ),
    .len              (upsample_len            ),
    .s_addr           (upsample_s_addr         ),
    .m_addr           (upsample_m_addr         ),

    .s_data           (s_upsample_s_data       ),
    .s_data_valid     (s_upsample_s_data_valid ),
    .s_data_last      (s_upsample_s_data_last  ),
    .s_data_ready     (s_upsample_s_data_ready ),

    .m_data           (s_upsample_m_data       ),
    .m_data_valid     (s_upsample_m_data_valid ),
    .m_data_last      (s_upsample_m_data_last  ),
    .m_data_ready     (s_upsample_m_data_ready ),

    .s_cmd_addr       (upsample_s_cmd_addr     ),
    .s_cmd_len        (upsample_s_cmd_len      ),
    .s_cmd_valid      (upsample_s_cmd_valid    ),
    .s_cmd_ready      (upsample_s_cmd_ready    ), 

    .m_cmd_addr       (upsample_m_cmd_addr     ),
    .m_cmd_len        (upsample_m_cmd_len      ),
    .m_cmd_valid      (upsample_m_cmd_valid    ),
    .m_cmd_ready      (upsample_m_cmd_ready    ),

    .calc_end         (upsample_calc_end       )  
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) up_s_data_pipe(
  .dataIn_valid    (upsample_s_data_valid),
  .dataIn_ready    (upsample_s_data_ready),
  .dataIn_payload  ({upsample_s_data_last, upsample_s_data}),
  .dataOut_valid   (s_upsample_s_data_valid),
  .dataOut_ready   (s_upsample_s_data_ready),
  .dataOut_payload ({s_upsample_s_data_last, s_upsample_s_data}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) up_m_data_pipe(
  .dataIn_valid    (s_upsample_m_data_valid),
  .dataIn_ready    (s_upsample_m_data_ready),
  .dataIn_payload  ({s_upsample_m_data_last, s_upsample_m_data}),
  .dataOut_valid   (upsample_m_data_valid),
  .dataOut_ready   (upsample_m_data_ready),
  .dataOut_payload ({upsample_m_data_last, upsample_m_data}),
  .clk             (clk),
  .reset           (rst)
);

focus_top focus_top_inst(
    .clk              (clk                     ),
    .rst              (rst                     ),
    .start            (focus_start             ),
    .row_num          (focus_row_num           ),
    .len              (focus_len               ),
    .s_addr           (focus_s_addr            ),
    .m_addr           (focus_m_addr            ),

    .s_data           (s_focus_s_data          ),
    .s_data_valid     (s_focus_s_data_valid    ),
    .s_data_last      (s_focus_s_data_last     ),
    .s_data_ready     (s_focus_s_data_ready    ),

    .m_data           (s_focus_m_data          ),
    .m_data_valid     (s_focus_m_data_valid    ),
    .m_data_last      (s_focus_m_data_last     ),
    .m_data_ready     (s_focus_m_data_ready    ),

    .s_cmd_addr       (focus_s_cmd_addr        ),
    .s_cmd_len        (focus_s_cmd_len         ),
    .s_cmd_valid      (focus_s_cmd_valid       ),
    .s_cmd_ready      (focus_s_cmd_ready       ), 

    .m_cmd_addr       (focus_m_cmd_addr        ),
    .m_cmd_len        (focus_m_cmd_len         ),
    .m_cmd_valid      (focus_m_cmd_valid       ),
    .m_cmd_ready      (focus_m_cmd_ready       ),

    .calc_end         (focus_calc_end          ) 
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) focus_s_data_pipe(
  .dataIn_valid    (focus_s_data_valid),
  .dataIn_ready    (focus_s_data_ready),
  .dataIn_payload  ({focus_s_data_last, focus_s_data}),
  .dataOut_valid   (s_focus_s_data_valid),
  .dataOut_ready   (s_focus_s_data_ready),
  .dataOut_payload ({s_focus_s_data_last, s_focus_s_data}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	   (129)	
) focus_m_data_pipe(
  .dataIn_valid    (s_focus_m_data_valid),
  .dataIn_ready    (s_focus_m_data_ready),
  .dataIn_payload  ({s_focus_m_data_last, s_focus_m_data}),
  .dataOut_valid   (focus_m_data_valid),
  .dataOut_ready   (focus_m_data_ready),
  .dataOut_payload ({focus_m_data_last, focus_m_data}),
  .clk             (clk),
  .reset           (rst)
);

reg_ctrl #(
    .BASE_ADDR             (REG_BASE_ADDR),
    .REG_MEM_DP            (REG_MEM_DP   )
) reg_ctrl_inst (
    .clk                   (clk                      ),
    .rst                   (rst                      ),

    .s_axi_awvalid         (s_axi_awvalid            ),
    .s_axi_awready         (s_axi_awready            ),
    .s_axi_awaddr          (s_axi_awaddr             ),

    .s_axi_wvalid          (s_axi_wvalid            ),
    .s_axi_wready          (s_axi_wready            ),
    .s_axi_wdata           (s_axi_wdata             ),
    .s_axi_wstrb           (s_axi_wstrb             ),

    .s_axi_bvalid          (s_axi_bvalid            ),
    .s_axi_bready          (s_axi_bready            ),
    .s_axi_bresp           (s_axi_bresp             ),

    .s_axi_arvalid         (s_axi_arvalid           ),
    .s_axi_arready         (s_axi_arready           ),
    .s_axi_araddr          (s_axi_araddr            ),

    .s_axi_rvalid          (s_axi_rvalid            ),
    .s_axi_rready          (s_axi_rready            ),
    .s_axi_rdata           (s_axi_rdata             ),
    .s_axi_rresp           (s_axi_rresp             ),

    .npu_calc_end          (npu_calc_end            ),
    .s_calc_end            (m_calc_end              ),

    .npu_start_calc        (npu_start_calc          ),
    .npu_calc_type         (npu_calc_type           ),

    .conv33_s_addr         (conv33_s_addr           ),
    .conv33_m_addr         (conv33_m_addr           ),
    .conv33_weight_addr    (conv33_weight_addr      ),
    .conv33_col_channel_num(conv33_col_channel_num  ),
    .conv33_m_data_len     (conv33_m_data_len       ),
    .conv33_col_num        (conv33_col_num          ),
    .conv33_calc_num       (conv33_calc_num         ),
    .conv33_calc_cin_num   (conv33_calc_cin_num     ),
    .conv33_calc_cout_num  (conv33_calc_cout_num    ),
    .conv33_calc_row_num   (conv33_calc_row_num     ),
    .conv33_channel_in_num (conv33_channel_in_num   ),
    .conv33_channel_out_num(conv33_channel_out_num  ),
    .conv33_weight_len     (conv33_weight_len       ),
    .conv33_weight_num     (conv33_weight_num       ),
    .conv33_scale          (conv33_scale            ),
    .conv33_zero1          (conv33_zero1            ),
    .conv33_zero3          (conv33_zero3            ),
    .conv33_stride         (conv33_stride           ),
    .conv33_en_conv11      (conv33_en_conv11        ),
    .conv33_en_relu        (conv33_en_relu          ),

    .conv11_s_addr         (conv11_s_addr           ),
    .conv11_m_addr         (conv11_m_addr           ),
    .conv11_weight_addr    (conv11_weight_addr      ),
    .conv11_col_channel_num(conv11_col_channel_num  ),
    .conv11_m_data_len     (conv11_m_data_len       ),
    .conv11_col_num        (conv11_col_num          ),
    .conv11_calc_num       (conv11_calc_num         ),
    .conv11_calc_cin_num   (conv11_calc_cin_num     ),
    .conv11_calc_cout_num  (conv11_calc_cout_num    ),
    .conv11_calc_row_num   (conv11_calc_row_num     ),
    .conv11_channel_in_num (conv11_channel_in_num   ),
    .conv11_channel_out_num(conv11_channel_out_num  ),
    .conv11_weight_len     (conv11_weight_len       ),
    .conv11_weight_num     (conv11_weight_num       ),
    .conv11_scale          (conv11_scale            ),
    .conv11_zero3          (conv11_zero3            ),
    .conv11_relu           (conv11_relu             ),

    .add_s_addr_0          (add_s_addr_0            ),
    .add_s_addr_1          (add_s_addr_1            ),
    .add_m_addr            (add_m_addr              ),
    .add_col_num           (add_col_num             ),
    .add_row_num           (add_row_num             ),
    .add_scale_1           (add_scale_1             ),
    .add_scale_2           (add_scale_2             ),
    .add_scale_3           (add_scale_3             ),
    .add_zero_1            (add_zero_1              ),
    .add_zero_2            (add_zero_2              ),

    .cat_s_addr_0          (cat_s_addr_0            ),
    .cat_s_addr_1          (cat_s_addr_1            ),
    .cat_m_addr            (cat_m_addr              ),
    .cat_col_num           (cat_col_num             ),
    .cat_row_num           (cat_row_num             ),
    .cat_channel_num       (cat_channel_num         ),
    .cat_scale_1           (cat_scale_1             ),
    .cat_scale_2           (cat_scale_2             ),
    .cat_scale_3           (cat_scale_3             ),
    .cat_zero_1            (cat_zero_1              ),
    .cat_zero_2            (cat_zero_2              ),

    .sppf_s_addr           (sppf_s_addr             ),
    .sppf_m_addr           (sppf_m_addr             ),
    .sppf_col_channel_num  (sppf_col_channel_num    ),
    .sppf_col_num          (sppf_col_num            ),
    .sppf_row_num          (sppf_row_num            ),
    .sppf_channel_num      (sppf_channel_num        ),

    .upsample_s_addr       (upsample_s_addr         ),
    .upsample_m_addr       (upsample_m_addr         ),
    .upsample_row_num      (upsample_row_num        ),
    .upsample_channel_num  (upsample_channel_num    ),
    .upsample_len          (upsample_len            ),

    .focus_s_addr          (focus_s_addr            ),
    .focus_m_addr          (focus_m_addr            ),
    .focus_row_num         (focus_row_num           ),
    .focus_len             (focus_len               )
);

stream_switch stream_switch_inst(
    .clk                     (clk                     ),
    .rst                     (rst                     ),

    .conv33_s_data           (conv33_s_data           ),
    .conv33_s_data_valid     (conv33_s_data_valid     ),
    .conv33_s_data_last      (conv33_s_data_last      ),
    .conv33_s_data_ready     (conv33_s_data_ready     ),

    .conv33_weight           (conv33_weight           ),
    .conv33_weight_valid     (conv33_weight_valid     ),
    .conv33_weight_last      (conv33_weight_last      ),
    .conv33_weight_ready     (conv33_weight_ready     ),

    .conv33_m_data           (conv33_m_data           ),
    .conv33_m_data_valid     (conv33_m_data_valid     ),
    .conv33_m_data_last      (conv33_m_data_last      ),
    .conv33_m_data_ready     (conv33_m_data_ready     ),

    .conv33_s_data_cmd_addr  (conv33_s_data_cmd_addr  ),
    .conv33_s_data_cmd_len   (conv33_s_data_cmd_len   ),
    .conv33_s_data_cmd_valid (conv33_s_data_cmd_valid ),
    .conv33_s_data_cmd_ready (conv33_s_data_cmd_ready ),
    
    .conv33_m_data_cmd_addr  (conv33_m_data_cmd_addr  ),
    .conv33_m_data_cmd_len   (conv33_m_data_cmd_len   ),
    .conv33_m_data_cmd_valid (conv33_m_data_cmd_valid ),
    .conv33_m_data_cmd_ready (conv33_m_data_cmd_ready ),

    .conv33_weight_cmd_addr  (conv33_weight_cmd_addr  ),
    .conv33_weight_cmd_len   (conv33_weight_cmd_len   ),
    .conv33_weight_cmd_valid (conv33_weight_cmd_valid ),
    .conv33_weight_cmd_ready (conv33_weight_cmd_ready ),

    .conv11_s_data           (conv11_s_data           ),
    .conv11_s_data_valid     (conv11_s_data_valid     ),
    .conv11_s_data_last      (conv11_s_data_last      ),
    .conv11_s_data_ready     (conv11_s_data_ready     ),

    .conv11_weight           (conv11_weight           ),
    .conv11_weight_valid     (conv11_weight_valid     ),
    .conv11_weight_last      (conv11_weight_last      ),
    .conv11_weight_ready     (conv11_weight_ready     ),

    .conv11_m_data           (conv11_m_data           ),
    .conv11_m_data_valid     (conv11_m_data_valid     ),
    .conv11_m_data_last      (conv11_m_data_last      ),
    .conv11_m_data_ready     (conv11_m_data_ready     ),

    .conv11_s_data_cmd_addr  (conv11_s_data_cmd_addr  ),
    .conv11_s_data_cmd_len   (conv11_s_data_cmd_len   ),
    .conv11_s_data_cmd_valid (conv11_s_data_cmd_valid ),
    .conv11_s_data_cmd_ready (conv11_s_data_cmd_ready ),
    
    .conv11_m_data_cmd_addr  (conv11_m_data_cmd_addr  ),
    .conv11_m_data_cmd_len   (conv11_m_data_cmd_len   ),
    .conv11_m_data_cmd_valid (conv11_m_data_cmd_valid ),
    .conv11_m_data_cmd_ready (conv11_m_data_cmd_ready ),

    .conv11_weight_cmd_addr  (conv11_weight_cmd_addr  ),
    .conv11_weight_cmd_len   (conv11_weight_cmd_len   ),
    .conv11_weight_cmd_valid (conv11_weight_cmd_valid ),
    .conv11_weight_cmd_ready (conv11_weight_cmd_ready ),

    .add_s_data_0            (add_s_data_0            ),
    .add_s_data_0_valid      (add_s_data_0_valid      ),
    .add_s_data_0_last       (add_s_data_0_last       ),
    .add_s_data_0_ready      (add_s_data_0_ready      ),

    .add_s_data_1            (add_s_data_1            ),
    .add_s_data_1_valid      (add_s_data_1_valid      ),
    .add_s_data_1_last       (add_s_data_1_last       ),
    .add_s_data_1_ready      (add_s_data_1_ready      ),

    .add_s_cmd_addr_0        (add_s_cmd_addr_0        ),
    .add_s_cmd_len_0         (add_s_cmd_len_0         ),
    .add_s_cmd_valid_0       (add_s_cmd_valid_0       ),
    .add_s_cmd_ready_0       (add_s_cmd_ready_0       ),   

    .add_s_cmd_addr_1        (add_s_cmd_addr_1     ),
    .add_s_cmd_len_1         (add_s_cmd_len_1      ),
    .add_s_cmd_valid_1       (add_s_cmd_valid_1    ),
    .add_s_cmd_ready_1       (add_s_cmd_ready_1    ),

    .add_m_data              (add_m_data           ),
    .add_m_data_valid        (add_m_data_valid     ),
    .add_m_data_last         (add_m_data_last      ),
    .add_m_data_ready        (add_m_data_ready     ),

    .add_m_cmd_addr          (add_m_cmd_addr       ),
    .add_m_cmd_len           (add_m_cmd_len        ),
    .add_m_cmd_valid         (add_m_cmd_valid      ),
    .add_m_cmd_ready         (add_m_cmd_ready      ),

    .cat_s_data_0            (cat_s_data_0         ),
    .cat_s_data_0_valid      (cat_s_data_0_valid   ),
    .cat_s_data_0_last       (cat_s_data_0_last    ),
    .cat_s_data_0_ready      (cat_s_data_0_ready   ),

    .cat_s_data_1            (cat_s_data_1         ),
    .cat_s_data_1_valid      (cat_s_data_1_valid   ),
    .cat_s_data_1_last       (cat_s_data_1_last    ),
    .cat_s_data_1_ready      (cat_s_data_1_ready   ),

    .cat_s_cmd_addr_0        (cat_s_cmd_addr_0     ),
    .cat_s_cmd_len_0         (cat_s_cmd_len_0      ),
    .cat_s_cmd_valid_0       (cat_s_cmd_valid_0    ),
    .cat_s_cmd_ready_0       (cat_s_cmd_ready_0    ),   

    .cat_s_cmd_addr_1        (cat_s_cmd_addr_1     ),
    .cat_s_cmd_len_1         (cat_s_cmd_len_1      ),
    .cat_s_cmd_valid_1       (cat_s_cmd_valid_1    ),
    .cat_s_cmd_ready_1       (cat_s_cmd_ready_1    ),

    .cat_m_data              (cat_m_data           ),
    .cat_m_data_valid        (cat_m_data_valid     ),
    .cat_m_data_last         (cat_m_data_last      ),
    .cat_m_data_ready        (cat_m_data_ready     ),

    .cat_m_cmd_addr          (cat_m_cmd_addr       ),
    .cat_m_cmd_len           (cat_m_cmd_len        ),
    .cat_m_cmd_valid         (cat_m_cmd_valid      ),
    .cat_m_cmd_ready         (cat_m_cmd_ready      ),

    .sppf_s_data             (sppf_s_data          ),
    .sppf_s_data_valid       (sppf_s_data_valid    ),
    .sppf_s_data_last        (sppf_s_data_last     ),
    .sppf_s_data_ready       (sppf_s_data_ready    ),

    .sppf_s_cmd_addr         (sppf_s_cmd_addr      ),
    .sppf_s_cmd_len          (sppf_s_cmd_len       ),
    .sppf_s_cmd_valid        (sppf_s_cmd_valid     ),
    .sppf_s_cmd_ready        (sppf_s_cmd_ready     ),   

    .sppf_m_data             (sppf_m_data          ),
    .sppf_m_data_valid       (sppf_m_data_valid    ),
    .sppf_m_data_last        (sppf_m_data_last     ),
    .sppf_m_data_ready       (sppf_m_data_ready    ),

    .sppf_m_cmd_addr         (sppf_m_cmd_addr      ),
    .sppf_m_cmd_len          (sppf_m_cmd_len       ),
    .sppf_m_cmd_valid        (sppf_m_cmd_valid     ),
    .sppf_m_cmd_ready        (sppf_m_cmd_ready     ),

    .upsample_s_data         (upsample_s_data      ),
    .upsample_s_data_valid   (upsample_s_data_valid),
    .upsample_s_data_last    (upsample_s_data_last ),
    .upsample_s_data_ready   (upsample_s_data_ready),

    .upsample_m_data         (upsample_m_data      ),
    .upsample_m_data_valid   (upsample_m_data_valid),
    .upsample_m_data_last    (upsample_m_data_last ),
    .upsample_m_data_ready   (upsample_m_data_ready),

    .upsample_s_cmd_addr     (upsample_s_cmd_addr  ),
    .upsample_s_cmd_len      (upsample_s_cmd_len   ),
    .upsample_s_cmd_valid    (upsample_s_cmd_valid ),
    .upsample_s_cmd_ready    (upsample_s_cmd_ready ), 

    .upsample_m_cmd_addr     (upsample_m_cmd_addr  ),
    .upsample_m_cmd_len      (upsample_m_cmd_len   ),
    .upsample_m_cmd_valid    (upsample_m_cmd_valid ),
    .upsample_m_cmd_ready    (upsample_m_cmd_ready ),

    .focus_s_data            (focus_s_data         ),
    .focus_s_data_valid      (focus_s_data_valid   ),
    .focus_s_data_last       (focus_s_data_last    ),
    .focus_s_data_ready      (focus_s_data_ready   ),

    .focus_m_data            (focus_m_data         ),
    .focus_m_data_valid      (focus_m_data_valid   ),
    .focus_m_data_last       (focus_m_data_last    ),
    .focus_m_data_ready      (focus_m_data_ready   ),

    .focus_s_cmd_addr        (focus_s_cmd_addr     ),
    .focus_s_cmd_len         (focus_s_cmd_len      ),
    .focus_s_cmd_valid       (focus_s_cmd_valid    ),
    .focus_s_cmd_ready       (focus_s_cmd_ready    ), 

    .focus_m_cmd_addr        (focus_m_cmd_addr     ),
    .focus_m_cmd_len         (focus_m_cmd_len      ),
    .focus_m_cmd_valid       (focus_m_cmd_valid    ),
    .focus_m_cmd_ready       (focus_m_cmd_ready    ),

    .npu_start_calc          (npu_start_calc       ),
    .npu_calc_type           (npu_calc_type        ),
    .m_calc_end              (m_calc_end           ),

    .m_conv33_start          (conv33_start         ),
    .m_conv11_start          (conv11_start         ),
    .m_add_start             (add_start            ),
    .m_cat_start             (cat_start            ),
    .m_sppf_start            (sppf_start           ),
    .m_upsample_start        (upsample_start       ),
    .m_focus_start           (focus_start          ),

    .s_conv33_end            (conv33_calc_end      ),
    .s_conv11_end            (conv11_calc_end      ),
    .s_add_end               (add_calc_end         ),
    .s_cat_end               (cat_calc_end         ),
    .s_sppf_end              (sppf_calc_end        ),
    .s_upsample_end          (upsample_calc_end    ),
    .s_focus_end             (focus_calc_end       ),

    .s_0_cmd_addr            (s_0_cmd_addr         ),
    .s_0_cmd_len             (s_0_cmd_len          ),
    .s_0_cmd_valid           (s_0_cmd_valid        ),
    .s_0_cmd_ready           (s_0_cmd_ready        ),

    .s_1_cmd_addr            (s_1_cmd_addr         ),
    .s_1_cmd_len             (s_1_cmd_len          ),
    .s_1_cmd_valid           (s_1_cmd_valid        ),
    .s_1_cmd_ready           (s_1_cmd_ready        ),

    .s_2_cmd_addr            (s_2_cmd_addr         ),
    .s_2_cmd_len             (s_2_cmd_len          ),
    .s_2_cmd_valid           (s_2_cmd_valid        ),
    .s_2_cmd_ready           (s_2_cmd_ready        ),

    .s_3_cmd_addr            (s_3_cmd_addr         ),
    .s_3_cmd_len             (s_3_cmd_len          ),
    .s_3_cmd_valid           (s_3_cmd_valid        ),
    .s_3_cmd_ready           (s_3_cmd_ready        ),

    .m_0_cmd_addr            (m_0_cmd_addr         ),
    .m_0_cmd_len             (m_0_cmd_len          ),
    .m_0_cmd_valid           (m_0_cmd_valid        ),
    .m_0_cmd_ready           (m_0_cmd_ready        ),

    .m_1_cmd_addr            (m_1_cmd_addr         ),
    .m_1_cmd_len             (m_1_cmd_len          ),
    .m_1_cmd_valid           (m_1_cmd_valid        ),
    .m_1_cmd_ready           (m_1_cmd_ready        ),

    .s_data_0                (s_data_0             ),
    .s_data_0_valid          (s_data_0_valid       ),
    .s_data_0_last           (s_data_0_last        ),
    .s_data_0_ready          (s_data_0_ready       ),

    .s_data_1                (s_data_1             ),
    .s_data_1_valid          (s_data_1_valid       ),
    .s_data_1_last           (s_data_1_last        ),
    .s_data_1_ready          (s_data_1_ready       ),

    .s_data_2                (s_data_2             ),
    .s_data_2_valid          (s_data_2_valid       ),
    .s_data_2_last           (s_data_2_last        ),
    .s_data_2_ready          (s_data_2_ready       ),

    .s_data_3                (s_data_3             ),
    .s_data_3_valid          (s_data_3_valid       ),
    .s_data_3_last           (s_data_3_last        ),
    .s_data_3_ready          (s_data_3_ready       ),

    .m_data_0                (m_data_0             ),
    .m_data_0_valid          (m_data_0_valid       ),
    .m_data_0_last           (m_data_0_last        ),
    .m_data_0_ready          (m_data_0_ready       ),

    .m_data_1                (m_data_1             ),
    .m_data_1_valid          (m_data_1_valid       ),
    .m_data_1_last           (m_data_1_last        ),
    .m_data_1_ready          (m_data_1_ready       )
);
    
endmodule