module tb_conv_conv_p (
    
);

reg clk;
reg rst;

initial begin
    clk = 1'b0;
    forever begin
        clk = #2.5 !clk;
    end
end

initial begin
    rst = 1'b1;
    #100
    rst = 1'b0;
end

localparam REG_BASE_ADDR = 32'h8000_0000;
localparam REG_MEM_DP    = 32'd2048     ;
localparam AXI_FILE_PATH = "E:/yolov5-v6.1-pytorch-master/ref2_0/txt/out1/out1_out2_instruction.txt";
localparam AXI_FILE_LEN  = 31;
localparam DATA_1_FILE_PATH   = "E:/yolov5-v6.1-pytorch-master/ref2_0/txt/out1/out1_in_data.txt";
localparam DATA_1_FILE_LEN    = 6400 ;
localparam WEIGHT_1_FILE_PATH = "E:/yolov5-v6.1-pytorch-master/ref2_0/txt/out1/out1_weight.txt";
localparam WEIGHT_1_FILE_LEN  = 1320 ;
localparam DATA_2_FILE_PATH   = "E:/yolov5-v6.1-pytorch-master/ref2_0/txt/out2/out2_in_data.txt";
localparam DATA_2_FILE_LEN    = 12800 ;
localparam WEIGHT_2_FILE_PATH = "E:/yolov5-v6.1-pytorch-master/ref2_0/txt/out2/out2_weight.txt";
localparam WEIGHT_2_FILE_LEN  = 680 ;
localparam SAVE_FILE_1_PATH   = "E:/yolov5-v6.1-pytorch-master/ref2_0/txt/out1/out1_dut.txt";
localparam SAVE_FILE_2_PATH   = "E:/yolov5-v6.1-pytorch-master/ref2_0/txt/out2/out2_dut.txt";

wire         s_axi_awvalid           ;
wire         s_axi_awready           ;
wire [31:0]  s_axi_awaddr            ;
wire         s_axi_wvalid            ;
wire         s_axi_wready            ;
wire  [31:0] s_axi_wdata             ;
wire  [ 3:0] s_axi_wstrb             ;
wire         s_axi_bvalid            ;
wire         s_axi_bready            ;
wire  [ 1:0] s_axi_bresp             ;
wire         s_axi_arvalid           ;
wire         s_axi_arready           ;
wire  [31:0] s_axi_araddr            ;
wire         s_axi_rvalid            ;
wire         s_axi_rready            ;
wire  [31:0] s_axi_rdata             ;
wire  [ 1:0] s_axi_rresp             ;
wire         npu_calc_end            ;
wire [31:0]  s_0_cmd_addr            ;
wire [31:0]  s_0_cmd_len             ;
wire         s_0_cmd_valid           ;
wire         s_0_cmd_ready           ;
wire [31:0]  s_1_cmd_addr            ;
wire [31:0]  s_1_cmd_len             ;
wire         s_1_cmd_valid           ;
wire         s_1_cmd_ready           ;
wire [31:0]  s_2_cmd_addr            ;
wire [31:0]  s_2_cmd_len             ;
wire         s_2_cmd_valid           ;
wire         s_2_cmd_ready           ;
wire [31:0]  s_3_cmd_addr            ;
wire [31:0]  s_3_cmd_len             ;
wire         s_3_cmd_valid           ;
wire         s_3_cmd_ready           ;
wire [31:0]  m_0_cmd_addr            ;
wire [31:0]  m_0_cmd_len             ;
wire         m_0_cmd_valid           ;
wire         m_0_cmd_ready = 1       ;
wire [31:0]  m_1_cmd_addr            ;
wire [31:0]  m_1_cmd_len             ;
wire         m_1_cmd_valid           ;
wire         m_1_cmd_ready = 1       ;
wire [127:0] s_data_0                ;
wire         s_data_0_valid          ;
wire         s_data_0_last           ;
wire         s_data_0_ready          ;
wire [127:0] s_data_1                ;
wire         s_data_1_valid          ;
wire         s_data_1_last           ;
wire         s_data_1_ready          ;
wire [127:0] s_data_2                ;
wire         s_data_2_valid          ;
wire         s_data_2_last           ;
wire         s_data_2_ready          ;
wire [127:0] s_data_3                ;
wire         s_data_3_valid          ;
wire         s_data_3_last           ;
wire         s_data_3_ready          ;
wire [127:0] m_data_0                ;
wire         m_data_0_valid          ;
reg          m_data_0_last           ;
wire         m_data_0_ready = 1      ;
wire [127:0] m_data_1                ;
wire         m_data_1_valid          ;
reg          m_data_1_last           ;
wire         m_data_1_ready = 1      ;

reg start;

initial begin
    start = 1'b0;
    #560
    start = 1'b1;
    #100
    start = 1'b0;
end

always @(posedge clk ) begin
    if(rst)begin
        m_data_0_last <= 1'b0;
    end
    else begin
        m_data_0_last <= npu_top_inst.stream_switch_inst.calc_end_0;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        m_data_1_last <= 1'b0;
    end
    else begin
        m_data_1_last <= npu_top_inst.stream_switch_inst.calc_end_1;
    end
end

npu_top #(
    .REG_BASE_ADDR  (REG_BASE_ADDR),
    .REG_MEM_DP     (REG_MEM_DP   )
) npu_top_inst (
    .clk                    (clk           ),
    .rst                    (rst           ),

    //reg 
    .s_axi_awvalid          (s_axi_awvalid ),
    .s_axi_awready          (s_axi_awready ),
    .s_axi_awaddr           (s_axi_awaddr  ),

    .s_axi_wvalid           (s_axi_wvalid  ),
    .s_axi_wready           (s_axi_wready  ),
    .s_axi_wdata            (s_axi_wdata   ),
    .s_axi_wstrb            (s_axi_wstrb   ),

    .s_axi_bvalid           (s_axi_bvalid  ),
    .s_axi_bready           (s_axi_bready  ),
    .s_axi_bresp            (s_axi_bresp   ),

    .s_axi_arvalid          (s_axi_arvalid ),
    .s_axi_arready          (s_axi_arready ),
    .s_axi_araddr           (s_axi_araddr  ),

    .s_axi_rvalid           (s_axi_rvalid  ),
    .s_axi_rready           (s_axi_rready  ),
    .s_axi_rdata            (s_axi_rdata   ),
    .s_axi_rresp            (s_axi_rresp   ),

    .npu_calc_end           (npu_calc_end  ),

    .s_0_cmd_addr           (s_0_cmd_addr  ),
    .s_0_cmd_len            (s_0_cmd_len   ),
    .s_0_cmd_valid          (s_0_cmd_valid ),
    .s_0_cmd_ready          (s_0_cmd_ready ),

    .s_1_cmd_addr           (s_1_cmd_addr  ),
    .s_1_cmd_len            (s_1_cmd_len   ),
    .s_1_cmd_valid          (s_1_cmd_valid ),
    .s_1_cmd_ready          (s_1_cmd_ready ),

    .s_2_cmd_addr           (s_2_cmd_addr  ),
    .s_2_cmd_len            (s_2_cmd_len   ),
    .s_2_cmd_valid          (s_2_cmd_valid ),
    .s_2_cmd_ready          (s_2_cmd_ready ),

    .s_3_cmd_addr           (s_3_cmd_addr  ),
    .s_3_cmd_len            (s_3_cmd_len   ),
    .s_3_cmd_valid          (s_3_cmd_valid ),
    .s_3_cmd_ready          (s_3_cmd_ready ),

    .m_0_cmd_addr           (m_0_cmd_addr  ),
    .m_0_cmd_len            (m_0_cmd_len   ),
    .m_0_cmd_valid          (m_0_cmd_valid ),
    .m_0_cmd_ready          (m_0_cmd_ready ),

    .m_1_cmd_addr           (m_1_cmd_addr  ),
    .m_1_cmd_len            (m_1_cmd_len   ),
    .m_1_cmd_valid          (m_1_cmd_valid ),
    .m_1_cmd_ready          (m_1_cmd_ready ),

    .s_data_0               (s_data_0      ),
    .s_data_0_valid         (s_data_0_valid),
    .s_data_0_last          (s_data_0_last ),
    .s_data_0_ready         (s_data_0_ready),

    .s_data_1               (s_data_1      ),
    .s_data_1_valid         (s_data_1_valid),
    .s_data_1_last          (s_data_1_last ),
    .s_data_1_ready         (s_data_1_ready),

    .s_data_2               (s_data_2      ),
    .s_data_2_valid         (s_data_2_valid),
    .s_data_2_last          (s_data_2_last ),
    .s_data_2_ready         (s_data_2_ready),

    .s_data_3               (s_data_3      ),
    .s_data_3_valid         (s_data_3_valid),
    .s_data_3_last          (s_data_3_last ),
    .s_data_3_ready         (s_data_3_ready),

    .m_data_0               (m_data_0      ),
    .m_data_0_valid         (m_data_0_valid),
    .m_data_0_last          (m_data_0_last ),
    .m_data_0_ready         (m_data_0_ready),

    .m_data_1               (m_data_1      ),
    .m_data_1_valid         (m_data_1_valid),
    .m_data_1_last          (m_data_1_last ),
    .m_data_1_ready         (m_data_1_ready)
);

gen_axi #(
    .BASE_ADDR (REG_BASE_ADDR),
    .FILE_PATH (AXI_FILE_PATH),
    .FILE_LEN  (AXI_FILE_LEN )    
) gen_axi_inst (
    .clk                   (clk           ),
    .rst                   (rst           ),
    .start                 (start         ),

    .m_axi_awvalid         (s_axi_awvalid ),
    .m_axi_awready         (s_axi_awready ),
    .m_axi_awaddr          (s_axi_awaddr  ),

    .m_axi_wvalid          (s_axi_wvalid  ),
    .m_axi_wready          (s_axi_wready  ),
    .m_axi_wdata           (s_axi_wdata   ),
    .m_axi_wstrb           (s_axi_wstrb   ),

    .m_axi_bvalid          (s_axi_bvalid  ),
    .m_axi_bready          (s_axi_bready  ),
    .m_axi_bresp           (s_axi_bresp   ),

    .m_axi_arvalid         (s_axi_arvalid ),
    .m_axi_arready         (s_axi_arready ),
    .m_axi_araddr          (s_axi_araddr  ),

    .m_axi_rvalid          (s_axi_rvalid  ),
    .m_axi_rready          (s_axi_rready  ),
    .m_axi_rdata           (s_axi_rdata   ),
    .m_axi_rresp           (s_axi_rresp   )
);

tb_read_data #(
    .FILE_PATH (DATA_1_FILE_PATH),
    .FILE_LEN  (DATA_1_FILE_LEN )
) tb_read_data_1_inst (
    .clk          (clk          ),
    .rst          (rst          ),
    .start        (start        ),

    .cmd_addr     (s_0_cmd_addr     ),
    .cmd_len      (s_0_cmd_len      ),
    .cmd_valid    (s_0_cmd_valid    ),
    .cmd_ready    (s_0_cmd_ready    ),

    .data         (s_data_0         ),
    .data_valid   (s_data_0_valid   ),
    .data_last    (s_data_0_last    ),
    .data_ready   (s_data_0_ready   ),
    .calc_end     (npu_calc_end     ) 
);

tb_read_weight #(
    .FILE_PATH      (WEIGHT_1_FILE_PATH),
    .FILE_LEN       (WEIGHT_1_FILE_LEN )
) tb_read_weight_1_inst (
    .clk          (clk          ),
    .rst          (rst          ),
    .start        (start        ),

    .cmd_addr     (s_1_cmd_addr     ),
    .cmd_len      (s_1_cmd_len      ),
    .cmd_valid    (s_1_cmd_valid    ),
    .cmd_ready    (s_1_cmd_ready    ),

    .weight       (s_data_1         ),
    .weight_valid (s_data_1_valid   ),
    .weight_last  (s_data_1_last    ),
    .weight_ready (s_data_1_ready   ),
    .calc_end     (npu_calc_end     ) 
);

tb_read_weight #(
    .FILE_PATH      (WEIGHT_2_FILE_PATH),
    .FILE_LEN       (WEIGHT_2_FILE_LEN )
) tb_read_weight_2_inst (
    .clk          (clk          ),
    .rst          (rst          ),
    .start        (start        ),

    .cmd_addr     (s_2_cmd_addr     ),
    .cmd_len      (s_2_cmd_len      ),
    .cmd_valid    (s_2_cmd_valid    ),
    .cmd_ready    (s_2_cmd_ready    ),

    .weight       (s_data_2         ),
    .weight_valid (s_data_2_valid   ),
    .weight_last  (s_data_2_last    ),
    .weight_ready (s_data_2_ready   ),
    .calc_end     (npu_calc_end     ) 
);

tb_read_data #(
    .FILE_PATH (DATA_2_FILE_PATH),
    .FILE_LEN  (DATA_2_FILE_LEN )
) tb_read_data_2_inst (
    .clk          (clk          ),
    .rst          (rst          ),
    .start        (start        ),

    .cmd_addr     (s_3_cmd_addr     ),
    .cmd_len      (s_3_cmd_len      ),
    .cmd_valid    (s_3_cmd_valid    ),
    .cmd_ready    (s_3_cmd_ready    ),

    .data         (s_data_3         ),
    .data_valid   (s_data_3_valid   ),
    .data_last    (s_data_3_last    ),
    .data_ready   (s_data_3_ready   ),
    .calc_end     (npu_calc_end     ) 
);

tb_save #(
    .FILE_PATH  (SAVE_FILE_1_PATH)
) tb_save_1_inst (
    .clk          (clk              ),
    .rst          (rst              ),
    .calc_last    (npu_calc_end     ),
    .m_data       (m_data_0         ),
    .m_data_valid (m_data_0_valid   ),
    .m_data_last  (m_data_0_last    ),
    .m_data_ready (m_data_0_ready   )
);

tb_save #(
    .FILE_PATH  (SAVE_FILE_2_PATH)
) tb_save_2_inst (
    .clk          (clk              ),
    .rst          (rst              ),
    .calc_last    (npu_calc_end     ),
    .m_data       (m_data_1         ),
    .m_data_valid (m_data_1_valid   ),
    .m_data_last  (m_data_1_last    ),
    .m_data_ready (m_data_1_ready   )
);
endmodule