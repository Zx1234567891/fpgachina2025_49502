module top (
    output        C0_DDR4_0_act_n       ,
    output [16:0] C0_DDR4_0_adr         ,
    output [1:0]  C0_DDR4_0_ba          ,
    output [0:0]  C0_DDR4_0_bg          ,
    output [0:0]  C0_DDR4_0_ck_c        ,
    output [0:0]  C0_DDR4_0_ck_t        ,
    output [0:0]  C0_DDR4_0_cke         ,
    output [0:0]  C0_DDR4_0_cs_n        ,
    inout [3:0]   C0_DDR4_0_dm_n        ,
    inout [31:0]  C0_DDR4_0_dq          ,
    inout [3:0]   C0_DDR4_0_dqs_c       ,
    inout [3:0]   C0_DDR4_0_dqs_t       ,
    output [0:0]  C0_DDR4_0_odt         ,
    output        C0_DDR4_0_reset_n     ,
    input         C0_SYS_CLK_0_clk_n    ,
    input         C0_SYS_CLK_0_clk_p    ,

    input [0:0]   diff_clock_rtl_0_clk_n,
    input [0:0]   diff_clock_rtl_0_clk_p,
    input [3:0]   pcie_7x_mgt_rtl_0_rxn ,
    input [3:0]   pcie_7x_mgt_rtl_0_rxp ,
    output [3:0]  pcie_7x_mgt_rtl_0_txn ,
    output [3:0]  pcie_7x_mgt_rtl_0_txp ,
    input         reset_rtl_0           
);

localparam REG_BASE_ADDR = 32'h8000_0000;
localparam REG_MEM_DP    = 2048         ; 

wire pl_clk   ;
wire npu_clk  ;
wire npu_rst  ;
wire npu_rst_n;
assign npu_rst = ~npu_rst_n;
clk_wiz_0 clk_wiz_0_inst
(
    // Clock out ports
    .clk_out1(npu_clk),     // output clk_out1
    // Status and control signals
    .locked(npu_rst_n),       // output locked
   // Clock in ports
    .clk_in1(pl_clk)
);      // input clk_in1


//reg 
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

wire [31:0]  s_0_cmd_addr  ;          
wire [31:0]  s_0_cmd_len   ;          
wire         s_0_cmd_valid ;          
wire         s_0_cmd_ready ;          
wire [31:0]  s_1_cmd_addr  ;          
wire [31:0]  s_1_cmd_len   ;          
wire         s_1_cmd_valid ;          
wire         s_1_cmd_ready ;   
wire [31:0]  s_2_cmd_addr  ;          
wire [31:0]  s_2_cmd_len   ;          
wire         s_2_cmd_valid ;          
wire         s_2_cmd_ready ;     
wire [31:0]  s_3_cmd_addr  ;          
wire [31:0]  s_3_cmd_len   ;          
wire         s_3_cmd_valid ;          
wire         s_3_cmd_ready ;   
wire [31:0]  m_0_cmd_addr  ;          
wire [31:0]  m_0_cmd_len   ;          
wire         m_0_cmd_valid ;          
wire         m_0_cmd_ready ;      
wire [31:0]  m_1_cmd_addr  ;          
wire [31:0]  m_1_cmd_len   ;          
wire         m_1_cmd_valid ;          
wire         m_1_cmd_ready ;               
wire [127:0] s_data_0      ;          
wire         s_data_0_valid;          
wire         s_data_0_last ;          
wire         s_data_0_ready;          
wire [127:0] s_data_1      ;          
wire         s_data_1_valid;          
wire         s_data_1_last ;          
wire         s_data_1_ready; 
wire [127:0] s_data_2      ;          
wire         s_data_2_valid;          
wire         s_data_2_last ;          
wire         s_data_2_ready;    
wire [127:0] s_data_3      ;          
wire         s_data_3_valid;          
wire         s_data_3_last ;          
wire         s_data_3_ready;         
wire [127:0] m_data_0      ;          
wire         m_data_0_valid;          
wire         m_data_0_last ;          
wire         m_data_0_ready;     
wire [127:0] m_data_1      ;          
wire         m_data_1_valid;          
wire         m_data_1_last ;          
wire         m_data_1_ready;               


wire         usr_irq_req             ;
wire         xdma_clk                ;
wire         npu_calc_end            ;

design_1_wrapper design_1_wrapper_inst
(
    .C0_DDR4_0_act_n           (C0_DDR4_0_act_n       ),
    .C0_DDR4_0_adr             (C0_DDR4_0_adr         ),
    .C0_DDR4_0_ba              (C0_DDR4_0_ba          ),
    .C0_DDR4_0_bg              (C0_DDR4_0_bg          ),
    .C0_DDR4_0_ck_c            (C0_DDR4_0_ck_c        ),
    .C0_DDR4_0_ck_t            (C0_DDR4_0_ck_t        ),
    .C0_DDR4_0_cke             (C0_DDR4_0_cke         ),
    .C0_DDR4_0_cs_n            (C0_DDR4_0_cs_n        ),
    .C0_DDR4_0_dm_n            (C0_DDR4_0_dm_n        ),
    .C0_DDR4_0_dq              (C0_DDR4_0_dq          ),
    .C0_DDR4_0_dqs_c           (C0_DDR4_0_dqs_c       ),
    .C0_DDR4_0_dqs_t           (C0_DDR4_0_dqs_t       ),
    .C0_DDR4_0_odt             (C0_DDR4_0_odt         ),
    .C0_DDR4_0_reset_n         (C0_DDR4_0_reset_n     ),
    .C0_SYS_CLK_0_clk_n        (C0_SYS_CLK_0_clk_n    ),
    .C0_SYS_CLK_0_clk_p        (C0_SYS_CLK_0_clk_p    ),
    .diff_clock_rtl_0_clk_n    (diff_clock_rtl_0_clk_n),
    .diff_clock_rtl_0_clk_p    (diff_clock_rtl_0_clk_p),
    .pcie_7x_mgt_rtl_0_rxn     (pcie_7x_mgt_rtl_0_rxn ),
    .pcie_7x_mgt_rtl_0_rxp     (pcie_7x_mgt_rtl_0_rxp ),
    .pcie_7x_mgt_rtl_0_txn     (pcie_7x_mgt_rtl_0_txn ),
    .pcie_7x_mgt_rtl_0_txp     (pcie_7x_mgt_rtl_0_txp ),
    .reset_rtl_0               (reset_rtl_0           ),
    .M00_AXI_0_araddr          (s_axi_araddr          ),
    .M00_AXI_0_arprot          (),
    .M00_AXI_0_arready         (s_axi_arready         ),
    .M00_AXI_0_arvalid         (s_axi_arvalid         ),
    .M00_AXI_0_awaddr          (s_axi_awaddr          ),
    .M00_AXI_0_awprot          (),
    .M00_AXI_0_awready         (s_axi_awready         ),
    .M00_AXI_0_awvalid         (s_axi_awvalid         ),
    .M00_AXI_0_bready          (s_axi_bready          ),
    .M00_AXI_0_bresp           (s_axi_bresp           ),
    .M00_AXI_0_bvalid          (s_axi_bvalid          ),
    .M00_AXI_0_rdata           (s_axi_rdata           ),
    .M00_AXI_0_rready          (s_axi_rready          ),
    .M00_AXI_0_rresp           (s_axi_rresp           ),
    .M00_AXI_0_rvalid          (s_axi_rvalid          ),
    .M00_AXI_0_wdata           (s_axi_wdata           ),
    .M00_AXI_0_wready          (s_axi_wready          ),
    .M00_AXI_0_wstrb           (s_axi_wstrb           ),
    .M00_AXI_0_wvalid          (s_axi_wvalid          ),
    
    .m_cmd_addr_0              (m_0_cmd_addr  ),
    .m_cmd_addr_1              (m_1_cmd_addr  ),
    .m_cmd_id_0                (4'd0          ),
    .m_cmd_id_1                (4'd0          ),
    .m_cmd_len_0               (m_0_cmd_len   ),
    .m_cmd_len_1               (m_1_cmd_len   ),
    .m_cmd_ready_0             (m_0_cmd_ready ),
    .m_cmd_ready_1             (m_1_cmd_ready ),
    .m_cmd_valid_0             (m_0_cmd_valid ),
    .m_cmd_valid_1             (m_1_cmd_valid ),
    .m_data_0                  (m_data_0      ),
    .m_data_1                  (m_data_1      ),
    .m_data_keep_0             (16'hFFFF      ),
    .m_data_keep_1             (16'hFFFF      ),
    .m_data_last_0             (m_data_0_last ),
    .m_data_last_1             (m_data_1_last ),
    .m_data_ready_0            (m_data_0_ready),
    .m_data_ready_1            (m_data_1_ready),
    .m_data_valid_0            (m_data_0_valid),
    .m_data_valid_1            (m_data_1_valid),
    .s_cmd_addr_0              (s_0_cmd_addr  ),
    .s_cmd_addr_1              (s_1_cmd_addr  ),
    .s_cmd_addr_2              (s_2_cmd_addr  ),
    .s_cmd_addr_3              (s_3_cmd_addr  ),
    .s_cmd_id_0                (4'd0          ),
    .s_cmd_id_1                (4'd0          ),
    .s_cmd_id_2                (4'd0          ),
    .s_cmd_id_3                (4'd0          ),
    .s_cmd_len_0               (s_0_cmd_len   ),
    .s_cmd_len_1               (s_1_cmd_len   ),
    .s_cmd_len_2               (s_2_cmd_len   ),
    .s_cmd_len_3               (s_3_cmd_len   ),
    .s_cmd_ready_0             (s_0_cmd_ready ),
    .s_cmd_ready_1             (s_1_cmd_ready ),
    .s_cmd_ready_2             (s_2_cmd_ready ),
    .s_cmd_ready_3             (s_3_cmd_ready ),
    .s_cmd_valid_0             (s_0_cmd_valid ),
    .s_cmd_valid_1             (s_1_cmd_valid ),
    .s_cmd_valid_2             (s_2_cmd_valid ),
    .s_cmd_valid_3             (s_3_cmd_valid ),
    .s_data_0                  (s_data_0      ),
    .s_data_1                  (s_data_1      ),
    .s_data_2                  (s_data_2      ),
    .s_data_3                  (s_data_3      ),
    .s_data_last_0             (s_data_0_last ),
    .s_data_last_1             (s_data_1_last ),
    .s_data_last_2             (s_data_2_last ),
    .s_data_last_3             (s_data_3_last ),
    .s_data_ready_0            (s_data_0_ready),
    .s_data_ready_1            (s_data_1_ready),
    .s_data_ready_2            (s_data_2_ready),
    .s_data_ready_3            (s_data_3_ready),
    .s_data_valid_0            (s_data_0_valid),
    .s_data_valid_1            (s_data_1_valid),
    .s_data_valid_2            (s_data_2_valid),
    .s_data_valid_3            (s_data_3_valid),

    .npu_clk                   (npu_clk                ),
    .npu_rst                   (npu_rst                ),
    .npu_rst_n                 (npu_rst_n              ),
    .usr_irq_req               (usr_irq_req            ),
    .xdma_clk                  (xdma_clk               ),
    .pl_clk                    (pl_clk                 )
);

npu_top #(
    .REG_BASE_ADDR (REG_BASE_ADDR),
    .REG_MEM_DP    (REG_MEM_DP   )
) npu_top_inst (
    .clk                     (npu_clk                 ),
    .rst                     (npu_rst                 ),

    //reg 
    .s_axi_awvalid           (s_axi_awvalid           ),
    .s_axi_awready           (s_axi_awready           ),
    .s_axi_awaddr            (s_axi_awaddr            ),

    .s_axi_wvalid            (s_axi_wvalid            ),
    .s_axi_wready            (s_axi_wready            ),
    .s_axi_wdata             (s_axi_wdata             ),
    .s_axi_wstrb             (s_axi_wstrb             ),

    .s_axi_bvalid            (s_axi_bvalid            ),
    .s_axi_bready            (s_axi_bready            ),
    .s_axi_bresp             (s_axi_bresp             ),

    .s_axi_arvalid           (s_axi_arvalid           ),
    .s_axi_arready           (s_axi_arready           ),
    .s_axi_araddr            (s_axi_araddr            ),

    .s_axi_rvalid            (s_axi_rvalid            ),
    .s_axi_rready            (s_axi_rready            ),
    .s_axi_rdata             (s_axi_rdata             ),
    .s_axi_rresp             (s_axi_rresp             ),

    .npu_calc_end            (npu_calc_end            ),

    .s_0_cmd_addr            (s_0_cmd_addr            ),
    .s_0_cmd_len             (s_0_cmd_len             ),
    .s_0_cmd_valid           (s_0_cmd_valid           ),
    .s_0_cmd_ready           (s_0_cmd_ready           ),

    .s_1_cmd_addr            (s_1_cmd_addr            ),
    .s_1_cmd_len             (s_1_cmd_len             ),
    .s_1_cmd_valid           (s_1_cmd_valid           ),
    .s_1_cmd_ready           (s_1_cmd_ready           ),

    .s_2_cmd_addr            (s_2_cmd_addr            ),
    .s_2_cmd_len             (s_2_cmd_len             ),
    .s_2_cmd_valid           (s_2_cmd_valid           ),
    .s_2_cmd_ready           (s_2_cmd_ready           ),

    .s_3_cmd_addr            (s_3_cmd_addr            ),
    .s_3_cmd_len             (s_3_cmd_len             ),
    .s_3_cmd_valid           (s_3_cmd_valid           ),
    .s_3_cmd_ready           (s_3_cmd_ready           ),

    .m_0_cmd_addr            (m_0_cmd_addr            ),
    .m_0_cmd_len             (m_0_cmd_len             ),
    .m_0_cmd_valid           (m_0_cmd_valid           ),
    .m_0_cmd_ready           (m_0_cmd_ready           ),

    .m_1_cmd_addr            (m_1_cmd_addr            ),
    .m_1_cmd_len             (m_1_cmd_len             ),
    .m_1_cmd_valid           (m_1_cmd_valid           ),
    .m_1_cmd_ready           (m_1_cmd_ready           ),

    .s_data_0                (s_data_0                ),
    .s_data_0_valid          (s_data_0_valid          ),
    .s_data_0_last           (s_data_0_last           ),
    .s_data_0_ready          (s_data_0_ready          ),

    .s_data_1                (s_data_1                ),
    .s_data_1_valid          (s_data_1_valid          ),
    .s_data_1_last           (s_data_1_last           ),
    .s_data_1_ready          (s_data_1_ready          ),

    .s_data_2                (s_data_2                ),
    .s_data_2_valid          (s_data_2_valid          ),
    .s_data_2_last           (s_data_2_last           ),
    .s_data_2_ready          (s_data_2_ready          ),

    .s_data_3                (s_data_3                ),
    .s_data_3_valid          (s_data_3_valid          ),
    .s_data_3_last           (s_data_3_last           ),
    .s_data_3_ready          (s_data_3_ready          ),

    .m_data_0                (m_data_0                ),
    .m_data_0_valid          (m_data_0_valid          ),
    .m_data_0_last           (m_data_0_last           ),
    .m_data_0_ready          (m_data_0_ready          ),

    .m_data_1                (m_data_1                ),
    .m_data_1_valid          (m_data_1_valid          ),
    .m_data_1_last           (m_data_1_last           ),
    .m_data_1_ready          (m_data_1_ready          )

);


xpm_cdc_single #(
    .DEST_SYNC_FF(4),   // DECIMAL; range: 2-10
    .INIT_SYNC_FF(0),   // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
    .SIM_ASSERT_CHK(0), // DECIMAL; 0=disable simulation messages, 1=enable simulation messages
    .SRC_INPUT_REG(1)   // DECIMAL; 0=do not register input, 1=register input
)
xpm_cdc_single_inst (
  .dest_out(usr_irq_req), // 1-bit output: src_in synchronized to the destination clock domain. This output is
                       // registered.
  .dest_clk(xdma_clk), // 1-bit input: Clock signal for the destination clock domain.
  .src_clk(npu_clk),   // 1-bit input: optional; required when SRC_INPUT_REG = 1
  .src_in(npu_calc_end)      // 1-bit input: Input signal to be synchronized to dest_clk domain.
);
    
endmodule