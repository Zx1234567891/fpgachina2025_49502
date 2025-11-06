module tb_release (
    
);

localparam BASE_ADDR  = 32'h8000_0000;
localparam REG_MEM_DP = 2048;
localparam FILE_PATH  = "E:/yolov5-v6.1-pytorch-master/ref/txt/instruction_mem.txt";
localparam FILE_LEN   = 1195;

reg clk;
reg rst;

wire            s_axi_awvalid         ;
wire            s_axi_awready         ;
wire [31:0]     s_axi_awaddr          ;

wire            s_axi_wvalid          ;
wire            s_axi_wready          ;
wire [31:0]     s_axi_wdata           ;
wire [ 3:0]     s_axi_wstrb           ;

wire            s_axi_bvalid          ;
wire            s_axi_bready          ;
wire [ 1:0]     s_axi_bresp           ;

wire            s_axi_arvalid         ;
wire            s_axi_arready         ;
wire [31:0]     s_axi_araddr          ;

wire            s_axi_rvalid          ;
wire            s_axi_rready          ;
wire [31:0]     s_axi_rdata           ;
wire [ 1:0]     s_axi_rresp           ;

wire        npu_calc_end          ;

wire        conv33_start          ;
wire        conv33_calc_end       ;
wire [31:0] conv33_s_addr         ;
wire [31:0] conv33_m_addr         ;
wire [31:0] conv33_weight_addr    ;
wire [12:0] conv33_col_channel_num;
wire [12:0] conv33_m_data_len     ;
wire [8:0]  conv33_col_num        ;
wire [8:0]  conv33_calc_num       ;
wire [6:0]  conv33_calc_cin_num   ;
wire [6:0]  conv33_calc_cout_num  ;
wire [9:0]  conv33_calc_row_num   ;
wire [7:0]  conv33_channel_in_num ;
wire [8:0]  conv33_channel_out_num;
wire [31:0] conv33_weight_len     ;
wire [11:0] conv33_weight_num     ;
wire [15:0] conv33_scale          ;
wire [7:0]  conv33_zero1          ;
wire [7:0]  conv33_zero3          ;
wire        conv33_stride         ;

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

reg start;

initial begin
    clk = 1'b0;
    forever begin
        clk = #5 !clk;
    end
end

initial begin
    rst = 1'b1;
    #100
    rst = 1'b0;
end

initial begin
    start = 1'b0;
    #500
    start = 1'b1;
end

reg_ctrl_release #(
    .BASE_ADDR  (BASE_ADDR ),
    .REG_MEM_DP (REG_MEM_DP)
) reg_ctrl_release_inst (
    .clk                   (clk                   ),
    .rst                   (rst                   ),

    .s_axi_awvalid         (s_axi_awvalid         ),
    .s_axi_awready         (s_axi_awready         ),
    .s_axi_awaddr          (s_axi_awaddr          ),

    .s_axi_wvalid          (s_axi_wvalid          ),
    .s_axi_wready          (s_axi_wready          ),
    .s_axi_wdata           (s_axi_wdata           ),
    .s_axi_wstrb           (s_axi_wstrb           ),

    .s_axi_bvalid          (s_axi_bvalid          ),
    .s_axi_bready          (s_axi_bready          ),
    .s_axi_bresp           (s_axi_bresp           ),

    .s_axi_arvalid         (s_axi_arvalid         ),
    .s_axi_arready         (s_axi_arready         ),
    .s_axi_araddr          (s_axi_araddr          ),

    .s_axi_rvalid          (s_axi_rvalid          ),
    .s_axi_rready          (s_axi_rready          ),
    .s_axi_rdata           (s_axi_rdata           ),
    .s_axi_rresp           (s_axi_rresp           ),

    .npu_calc_end          (npu_calc_end          ),

    .conv33_start          (conv33_start          ),
    .conv33_calc_end       (conv33_calc_end       ),
    .conv33_s_addr         (conv33_s_addr         ),
    .conv33_m_addr         (conv33_m_addr         ),
    .conv33_weight_addr    (conv33_weight_addr    ),
    .conv33_col_channel_num(conv33_col_channel_num),
    .conv33_m_data_len     (conv33_m_data_len     ),
    .conv33_col_num        (conv33_col_num        ),
    .conv33_calc_num       (conv33_calc_num       ),
    .conv33_calc_cin_num   (conv33_calc_cin_num   ),
    .conv33_calc_cout_num  (conv33_calc_cout_num  ),
    .conv33_calc_row_num   (conv33_calc_row_num   ),
    .conv33_channel_in_num (conv33_channel_in_num ),
    .conv33_channel_out_num(conv33_channel_out_num),
    .conv33_weight_len     (conv33_weight_len     ),
    .conv33_weight_num     (conv33_weight_num     ),
    .conv33_scale          (conv33_scale          ),
    .conv33_zero1          (conv33_zero1          ),
    .conv33_zero3          (conv33_zero3          ),
    .conv33_stride         (conv33_stride         ),

    .conv11_start          (conv11_start          ),
    .conv11_calc_end       (conv11_calc_end       ),
    .conv11_s_addr         (conv11_s_addr         ),
    .conv11_m_addr         (conv11_m_addr         ),
    .conv11_weight_addr    (conv11_weight_addr    ),
    .conv11_col_channel_num(conv11_col_channel_num),
    .conv11_m_data_len     (conv11_m_data_len     ),
    .conv11_col_num        (conv11_col_num        ),
    .conv11_calc_num       (conv11_calc_num       ),
    .conv11_calc_cin_num   (conv11_calc_cin_num   ),
    .conv11_calc_cout_num  (conv11_calc_cout_num  ),
    .conv11_calc_row_num   (conv11_calc_row_num   ),
    .conv11_channel_in_num (conv11_channel_in_num ),
    .conv11_channel_out_num(conv11_channel_out_num),
    .conv11_weight_len     (conv11_weight_len     ),
    .conv11_weight_num     (conv11_weight_num     ),
    .conv11_scale          (conv11_scale          ),
    .conv11_zero3          (conv11_zero3          ),
    .conv11_relu           (conv11_relu           ),

    .add_start             (add_start             ),
    .add_calc_end          (add_calc_end          ),
    .add_s_addr_0          (add_s_addr_0          ),
    .add_s_addr_1          (add_s_addr_1          ),
    .add_m_addr            (add_m_addr            ),
    .add_col_num           (add_col_num           ),
    .add_row_num           (add_row_num           ),
    .add_scale_1           (add_scale_1           ),
    .add_scale_2           (add_scale_2           ),
    .add_scale_3           (add_scale_3           ),
    .add_zero_1            (add_zero_1            ),
    .add_zero_2            (add_zero_2            ),

    .cat_start             (cat_start             ),
    .cat_calc_end          (cat_calc_end          ),
    .cat_s_addr_0          (cat_s_addr_0          ),
    .cat_s_addr_1          (cat_s_addr_1          ),
    .cat_m_addr            (cat_m_addr            ),
    .cat_col_num           (cat_col_num           ),
    .cat_row_num           (cat_row_num           ),
    .cat_channel_num       (cat_channel_num       ),
    .cat_scale_1           (cat_scale_1           ),
    .cat_scale_2           (cat_scale_2           ),
    .cat_scale_3           (cat_scale_3           ),
    .cat_zero_1            (cat_zero_1            ),
    .cat_zero_2            (cat_zero_2            ),

    .sppf_start            (sppf_start            ),
    .sppf_calc_end         (sppf_calc_end         ),
    .sppf_s_addr           (sppf_s_addr           ),
    .sppf_m_addr           (sppf_m_addr           ),
    .sppf_col_channel_num  (sppf_col_channel_num  ),
    .sppf_col_num          (sppf_col_num          ),
    .sppf_row_num          (sppf_row_num          ),
    .sppf_channel_num      (sppf_channel_num      ),

    .upsample_start        (upsample_start        ),
    .upsample_calc_end     (upsample_calc_end     ),
    .upsample_s_addr       (upsample_s_addr       ),
    .upsample_m_addr       (upsample_m_addr       ),
    .upsample_row_num      (upsample_row_num      ),
    .upsample_channel_num  (upsample_channel_num  ),
    .upsample_len          (upsample_len          ),

    .focus_start           (focus_start           ),
    .focus_calc_end        (focus_calc_end        ),
    .focus_s_addr          (focus_s_addr          ),
    .focus_m_addr          (focus_m_addr          ),
    .focus_row_num         (focus_row_num         ),
    .focus_len             (focus_len             )
);

read_reg_mem #(
    .BASE_ADDR  (BASE_ADDR),
    .FILE_PATH  (FILE_PATH),
    .FILE_LEN   (FILE_LEN )
) read_reg_mem_inst (

    .clk                   (clk                   ),
    .rst                   (rst                   ),

    .start                 (start                 ),

    .s_axi_awvalid         (s_axi_awvalid         ),
    .s_axi_awready         (s_axi_awready         ),
    .s_axi_awaddr          (s_axi_awaddr          ),

    .s_axi_wvalid          (s_axi_wvalid          ),
    .s_axi_wready          (s_axi_wready          ),
    .s_axi_wdata           (s_axi_wdata           ),
    .s_axi_wstrb           (s_axi_wstrb           ),

    .s_axi_bvalid          (s_axi_bvalid          ),
    .s_axi_bready          (s_axi_bready          ),
    .s_axi_bresp           (s_axi_bresp           ),

    .s_axi_arvalid         (s_axi_arvalid         ),
    .s_axi_arready         (s_axi_arready         ),
    .s_axi_araddr          (s_axi_araddr          ),

    .s_axi_rvalid          (s_axi_rvalid          ),
    .s_axi_rready          (s_axi_rready          ),
    .s_axi_rdata           (s_axi_rdata           ),
    .s_axi_rresp           (s_axi_rresp           )
);

npu_dut npu_dut_inst(
    .clk              (clk              ),
    .rst              (rst              ),

    .conv33_start     (conv33_start     ),
    .conv11_start     (conv11_start     ),
    .add_start        (add_start        ),
    .cat_start        (cat_start        ),
    .sppf_start       (sppf_start       ),
    .upsample_start   (upsample_start   ),
    .focus_start      (focus_start      ),

    .conv33_calc_end  (conv33_calc_end  ),
    .conv11_calc_end  (conv11_calc_end  ),
    .add_calc_end     (add_calc_end     ),
    .cat_calc_end     (cat_calc_end     ),
    .sppf_calc_end    (sppf_calc_end    ),
    .upsample_calc_end(upsample_calc_end),
    .focus_calc_end   (focus_calc_end   ) 
);

endmodule