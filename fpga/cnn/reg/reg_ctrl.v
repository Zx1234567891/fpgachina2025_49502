module reg_ctrl #(
    parameter BASE_ADDR  = 32'h8000_0000,
    parameter REG_MEM_DP = 32'd1024
) (
    input             clk                   ,
    input             rst                   ,

    input             s_axi_awvalid         ,
    output            s_axi_awready         ,
    input  [31:0]     s_axi_awaddr          ,

    input             s_axi_wvalid          ,
    output            s_axi_wready          ,
    input  [31:0]     s_axi_wdata           ,
    input  [ 3:0]     s_axi_wstrb           ,

    output            s_axi_bvalid          ,
    input             s_axi_bready          ,
    output [ 1:0]     s_axi_bresp           ,

    input             s_axi_arvalid         ,
    output            s_axi_arready         ,
    input  [31:0]     s_axi_araddr          ,

    output            s_axi_rvalid          ,
    input             s_axi_rready          ,
    output [31:0]     s_axi_rdata           ,
    output [ 1:0]     s_axi_rresp           ,

    output reg        npu_calc_end          ,
    input             s_calc_end            ,

    output reg        npu_start_calc        ,
    output reg [15:0] npu_calc_type         ,

    output reg [31:0] conv33_s_addr         ,
    output reg [31:0] conv33_m_addr         ,
    output reg [31:0] conv33_weight_addr    ,
    output reg [12:0] conv33_col_channel_num,
    output reg [12:0] conv33_m_data_len     ,
    output reg [8:0]  conv33_col_num        ,
    output reg [8:0]  conv33_calc_num       ,
    output reg [6:0]  conv33_calc_cin_num   ,
    output reg [6:0]  conv33_calc_cout_num  ,
    output reg [9:0]  conv33_calc_row_num   ,
    output reg [8:0]  conv33_channel_in_num ,
    output reg [8:0]  conv33_channel_out_num,
    output reg [31:0] conv33_weight_len     ,
    output reg [11:0] conv33_weight_num     ,
    output reg [15:0] conv33_scale          ,
    output reg [7:0]  conv33_zero1          ,
    output reg [7:0]  conv33_zero3          ,
    output reg        conv33_stride         ,
    output reg        conv33_en_conv11      ,
    output reg        conv33_en_relu        ,

    output reg [31:0] conv11_s_addr         ,
    output reg [31:0] conv11_m_addr         ,
    output reg [31:0] conv11_weight_addr    ,
    output reg [13:0] conv11_col_channel_num,
    output reg [13:0] conv11_m_data_len     ,
    output reg [9:0]  conv11_col_num        ,
    output reg [9:0]  conv11_calc_num       ,
    output reg [6:0]  conv11_calc_cin_num   ,
    output reg [6:0]  conv11_calc_cout_num  ,
    output reg [9:0]  conv11_calc_row_num   ,
    output reg [9:0]  conv11_channel_in_num ,
    output reg [8:0]  conv11_channel_out_num,
    output reg [31:0] conv11_weight_len     ,
    output reg [11:0] conv11_weight_num     ,
    output reg [15:0] conv11_scale          ,
    output reg [7:0]  conv11_zero3          ,
    output reg        conv11_relu           ,

    output reg [31:0] add_s_addr_0          ,
    output reg [31:0] add_s_addr_1          ,
    output reg [31:0] add_m_addr            ,
    output reg [11:0] add_col_num           ,
    output reg [7:0]  add_row_num           ,
    output reg [15:0] add_scale_1           ,
    output reg [15:0] add_scale_2           ,
    output reg [31:0] add_scale_3           ,
    output reg [7:0]  add_zero_1            ,
    output reg [7:0]  add_zero_2            ,

    output reg [31:0] cat_s_addr_0          ,
    output reg [31:0] cat_s_addr_1          ,
    output reg [31:0] cat_m_addr            ,
    output reg [12:0] cat_col_num           ,
    output reg [7:0]  cat_row_num           ,
    output reg [8:0]  cat_channel_num       ,
    output reg [15:0] cat_scale_1           ,
    output reg [15:0] cat_scale_2           ,
    output reg [31:0] cat_scale_3           ,
    output reg [7:0]  cat_zero_1            ,
    output reg [7:0]  cat_zero_2            ,

    output reg [31:0] sppf_s_addr           ,
    output reg [31:0] sppf_m_addr           ,
    output reg [11:0] sppf_col_channel_num  ,
    output reg [4:0]  sppf_col_num          ,
    output reg [4:0]  sppf_row_num          ,
    output reg [7:0]  sppf_channel_num      ,

    output reg [31:0] upsample_s_addr       ,
    output reg [31:0] upsample_m_addr       ,
    output reg [5:0]  upsample_row_num      ,
    output reg [7:0]  upsample_channel_num  ,
    output reg [11:0] upsample_len          ,

    output reg [31:0] focus_s_addr          ,
    output reg [31:0] focus_m_addr          ,
    output reg [9:0]  focus_row_num         ,
    output reg [11:0] focus_len             
);

localparam INIT_1 = 5'b0_0001;
localparam INIT_2 = 5'b0_0010;
localparam W      = 5'b0_0100;
localparam WAIT   = 5'b0_1000;
localparam CALC   = 5'b1_0000;

localparam CONV33        = 16'd0;
localparam CONV11        = 16'd1;
localparam ADD           = 16'd2;
localparam CAT           = 16'd3;
localparam SPPF          = 16'd4;
localparam UPSAMPLE      = 16'd5;
localparam FOCUS         = 16'd6;
localparam FOCUS_CONV33  = 16'd7;
localparam CONV33_CONV11 = 16'd8;
localparam CONV11_CONV33 = 16'd9;
localparam CONV11_CONV33_ADD = 16'd10;
localparam CONV11_CONV33_CAT = 16'd11;
localparam CONV_CONV_P       = 16'd12;

localparam CONV33_LEN   = 16'd15;
localparam CONV11_LEN   = 16'd15;
localparam ADD_LEN      = 16'd8 ;
localparam CAT_LEN      = 16'd9 ;
localparam SPPF_LEN     = 16'd6 ;
localparam UPSAMPLE_LEN = 16'd5 ;
localparam FOCUS_LEN    = 16'd4 ;

localparam REG_START_WRITE = BASE_ADDR + 32'h0;
localparam REG_NPU_LEN     = BASE_ADDR + 32'h4;
localparam REG_NPU         = BASE_ADDR + 32'h8;
localparam REG_CALC        = BASE_ADDR + 32'hc;
localparam REG_CLEAR_INTR  = BASE_ADDR + 32'h10;

reg [4:0] curr_state;
reg [4:0] next_state;

reg [15:0] instruction_num;
reg [15:0] instruction_cnt;

reg start_write;
reg instruction_num_en;
reg instruction_w_end ;
reg start_calc;

localparam REG_MEM_DP_DW = $clog2(REG_MEM_DP);
wire [31:0] wdata;
wire wen  ;
reg  [REG_MEM_DP_DW - 1:0]waddr;
wire ren  ;
(* mark_debug = "true" *)reg  [REG_MEM_DP_DW - 1:0]raddr;
(* mark_debug = "true" *)wire [31:0] rdata;

reg [1:0] r_state    ; //00 -> IDLE, 01 -> JUDGE, 10 -> READ, 11 -> WAIT
reg [1:0] r_state_ff ;
reg [1:0] r_state_2ff;

(* mark_debug = "true" *)reg [15:0] npu_cnt ;
(* mark_debug = "true" *)reg [15:0] npu_num ;
(* mark_debug = "true" *)reg [15:0] npu_type;

reg [15:0] npu_cnt_ff ;
reg [15:0] npu_cnt_2ff;

reg [1:0] s_npu_start_calc  ;

reg calc_end;

reg bvalid        ;
reg data_out      ;
reg data_out_valid;

reg rvalid;

always @(posedge clk ) begin
    if(rst)begin
        curr_state <= INIT_1;
    end
    else begin
        curr_state <= next_state;
    end
end

always @(*) begin
    case (curr_state)
        INIT_1: begin
            if(start_write)begin
                next_state = INIT_2;
            end
            else begin
                next_state = INIT_1;
            end
        end
        INIT_2: begin
            if(instruction_num_en)begin
                next_state = W;
            end
            else begin
                next_state = INIT_2;
            end
        end
        W: begin
            if(instruction_w_end)begin
                next_state = WAIT;
            end
            else begin
                next_state = W;
            end
        end
        WAIT: begin
            if(start_calc)begin
                next_state = CALC;
            end
            else begin
                next_state = WAIT;
            end
        end
        CALC: begin
            if(npu_calc_end)begin
                next_state = WAIT;
            end
            else begin
                next_state = CALC;
            end
        end
        default: begin
            next_state = INIT_1;
        end 
    endcase
end

always @(posedge clk ) begin
    if(rst)begin
        start_write <= 1'b0;
    end
    else begin
        if(s_axi_awvalid & s_axi_awready & s_axi_wvalid & s_axi_wready & (s_axi_awaddr == REG_START_WRITE) & (s_axi_wdata == 32'hFFFF_FFFF))begin
            start_write <= 1'b1;
        end
        else begin
            start_write <= 1'b0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        instruction_num    <= 32'd0;
        instruction_num_en <=  1'b0;
    end
    else begin
        if(curr_state == INIT_2)begin
            if(s_axi_awvalid & s_axi_awready & s_axi_wvalid & s_axi_wready & (s_axi_awaddr == REG_NPU_LEN))begin
                instruction_num_en <= 1'b1;
                instruction_num    <= s_axi_wdata[15:0];
            end
            else begin
                instruction_num_en <= 1'b0;
            end
        end
        else begin
            instruction_num_en <= 1'b0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        instruction_w_end <= 1'b0;
    end
    else begin
        if(curr_state == W)begin
            if(instruction_num == instruction_cnt)begin
                instruction_w_end <= 1'b1; 
            end
        end
        else begin
            instruction_w_end <= 1'b0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        instruction_cnt <= 16'd0;
    end
    else begin
        if(wen)begin
            instruction_cnt <= instruction_cnt + 16'd1;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        start_calc <= 1'b0;
    end
    else begin
        if((curr_state == WAIT) && (s_axi_awvalid & s_axi_awready & s_axi_wvalid & s_axi_wready & (s_axi_awaddr == REG_CALC)))begin
            start_calc <= 1'b1;
        end
        else begin
            start_calc <= 1'b0;
        end
    end
end

assign wen = (s_axi_awvalid & s_axi_awready & s_axi_wvalid & s_axi_wready & (s_axi_awaddr == REG_NPU));

assign wdata = s_axi_wdata;

always @(posedge clk ) begin
    if(rst)begin
        waddr <= {REG_MEM_DP_DW{1'b0}};
    end
    else begin
        if(curr_state == W)begin
            if(wen)begin
                waddr <= waddr + 1'b1;
            end
        end
        else begin
            waddr <= {REG_MEM_DP_DW{1'b0}};
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_state <= 2'b00;
    end
    else begin
        if((curr_state == WAIT) && (next_state == CALC))begin
            r_state <= 2'b01;
        end
        else begin
            if(r_state == 2'b01)begin
                r_state <= 2'b10;
            end
            else if(r_state == 2'b10)begin
                if(npu_cnt == npu_num)begin
                    r_state <= 2'b11;
                end
            end
            else if(r_state == 2'b11)begin
                if(calc_end & (!npu_calc_end))begin
                    r_state <= 2'b01;
                end
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_state_ff  <= 2'b00;
        r_state_2ff <= 2'b00;
    end
    else begin
        r_state_ff  <= r_state   ;
        r_state_2ff <= r_state_ff;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        npu_type <= 16'd0;
        npu_num  <= 16'd0;
    end
    else if(r_state_2ff == 2'b01)begin
        npu_type <= rdata[31:16];
        npu_num  <= rdata[15:0 ];
    end
end

assign ren = (r_state == 2'b01) || (r_state == 2'b10);

always @(posedge clk ) begin
    if(rst)begin
        raddr <= {REG_MEM_DP_DW{1'b0}};
    end
    else begin
        if(curr_state == CALC)begin
            if(ren)begin
                raddr <= raddr + 1'b1;
            end
        end
        else begin
            raddr <= {REG_MEM_DP_DW{1'b0}};
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        npu_cnt <= 16'd0; 
    end
    else begin
        if(ren)begin
            npu_cnt <= npu_cnt + 16'd1;
        end
        else begin
            npu_cnt <= 16'd0;
        end
    end
end

always @(posedge clk ) begin
    npu_cnt_ff  <= npu_cnt   ;
    npu_cnt_2ff <= npu_cnt_ff;
end

always @(posedge clk ) begin
    if((npu_type == FOCUS) || (npu_type == FOCUS_CONV33))begin
        case (npu_cnt_2ff)
            16'd1: begin
                focus_s_addr <= rdata;
            end
            16'd2: begin
                focus_m_addr <= rdata;
            end
            16'd3: begin
                focus_row_num <= rdata[9:0];
            end
            16'd4: begin
                focus_len <= rdata[11:0];
            end
        endcase
    end 
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd1))begin
        conv33_s_addr   <= rdata;
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd5))begin
        conv33_s_addr   <= rdata;
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd16))begin
        conv33_s_addr   <= rdata;
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd2))begin
        conv33_m_addr   <= rdata;
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd6))begin
        conv33_m_addr   <= rdata;
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd17))begin
        conv33_m_addr   <= rdata;
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd3))begin
        conv33_weight_addr   <= rdata;
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd7))begin
        conv33_weight_addr   <= rdata;
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd18))begin
        conv33_weight_addr   <= rdata;
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd4))begin
        conv33_col_channel_num <= rdata[12: 0];
        conv33_m_data_len      <= rdata[25:13];
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd8))begin
        conv33_col_channel_num <= rdata[12: 0];
        conv33_m_data_len      <= rdata[25:13];
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd19))begin
        conv33_col_channel_num <= rdata[12: 0];
        conv33_m_data_len      <= rdata[25:13];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd5))begin
        conv33_col_num <= rdata[ 8: 0];
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd9))begin
        conv33_col_num <= rdata[ 8: 0];
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd20))begin
        conv33_col_num <= rdata[ 8: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd6))begin
        conv33_calc_num  <= rdata[ 8: 0];
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd10))begin
        conv33_calc_num  <= rdata[ 8: 0];
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd21))begin
        conv33_calc_num  <= rdata[ 8: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd7))begin
        conv33_calc_cin_num <= rdata[ 6: 0];
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd11))begin
        conv33_calc_cin_num <= rdata[ 6: 0];
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd22))begin
        conv33_calc_cin_num <= rdata[ 6: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd8))begin
        conv33_calc_cout_num <= rdata[ 6: 0];
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd12))begin
        conv33_calc_cout_num <= rdata[ 6: 0];
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd23))begin
        conv33_calc_cout_num <= rdata[ 6: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd9))begin
        conv33_calc_row_num <= rdata[ 9: 0];
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd13))begin
        conv33_calc_row_num <= rdata[ 9: 0];
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd24))begin
        conv33_calc_row_num <= rdata[ 9: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd10))begin
        conv33_channel_in_num <= rdata[ 8: 0];
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd14))begin
        conv33_channel_in_num <= rdata[ 8: 0];
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd25))begin
        conv33_channel_in_num <= rdata[ 8: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd11))begin
        conv33_channel_out_num <= rdata[ 8: 0];
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd15))begin
        conv33_channel_out_num <= rdata[ 8: 0];
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd26))begin
        conv33_channel_out_num <= rdata[ 8: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd12))begin
        conv33_weight_len <= rdata;
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd16))begin
        conv33_weight_len <= rdata;
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd27))begin
        conv33_weight_len <= rdata;
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd13))begin
        conv33_weight_num <= rdata[11: 0];
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd17))begin
        conv33_weight_num <= rdata[11: 0];
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd28))begin
        conv33_weight_num <= rdata[11: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd14))begin
        {conv33_scale, conv33_zero1, conv33_zero3} <= rdata;
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd18))begin
        {conv33_scale, conv33_zero1, conv33_zero3} <= rdata;
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd29))begin
        {conv33_scale, conv33_zero1, conv33_zero3} <= rdata;
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV33) || (npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd15))begin
        conv33_stride    <= rdata[0];
        conv33_en_conv11 <= rdata[1];
        conv33_en_relu   <= rdata[2];
    end
    else if((npu_type == FOCUS_CONV33) && (npu_cnt_2ff == 16'd19))begin
        conv33_stride    <= rdata[0];
        conv33_en_conv11 <= rdata[1];
        conv33_en_relu   <= rdata[2];
    end
    else if(((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT)) && (npu_cnt_2ff == 16'd30))begin
        conv33_stride    <= rdata[0];
        conv33_en_conv11 <= rdata[1];
        conv33_en_relu   <= rdata[2];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd1))begin
        conv11_s_addr   <= rdata;
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd16))begin
        conv11_s_addr   <= rdata;
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd2))begin
        conv11_m_addr   <= rdata;
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd17))begin
        conv11_m_addr   <= rdata;
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd3))begin
        conv11_weight_addr   <= rdata;
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd18))begin
        conv11_weight_addr   <= rdata;
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd4))begin
        conv11_col_channel_num <= rdata[13: 0];
        conv11_m_data_len      <= rdata[27:14];
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd19))begin
        conv11_col_channel_num <= rdata[13: 0];
        conv11_m_data_len      <= rdata[27:14];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd5))begin
        conv11_col_num <= rdata[ 9: 0];
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd20))begin
        conv11_col_num <= rdata[ 9: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd6))begin
        conv11_calc_num  <= rdata[ 9: 0];
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd21))begin
        conv11_calc_num  <= rdata[ 9: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd7))begin
        conv11_calc_cin_num <= rdata[ 6: 0];
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd22))begin
        conv11_calc_cin_num <= rdata[ 6: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd8))begin
        conv11_calc_cout_num <= rdata[ 6: 0];
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd23))begin
        conv11_calc_cout_num <= rdata[ 6: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd9))begin
        conv11_calc_row_num <= rdata[ 9: 0];
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd24))begin
        conv11_calc_row_num <= rdata[ 9: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd10))begin
        conv11_channel_in_num <= rdata[ 9: 0];
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd25))begin
        conv11_channel_in_num <= rdata[ 9: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd11))begin
        conv11_channel_out_num <= rdata[ 8: 0];
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd26))begin
        conv11_channel_out_num <= rdata[ 8: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd12))begin
        conv11_weight_len <= rdata;
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd27))begin
        conv11_weight_len <= rdata;
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd13))begin
        conv11_weight_num <= rdata[11: 0];
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd28))begin
        conv11_weight_num <= rdata[11: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd14))begin
        {conv11_scale, conv11_zero3} <= rdata[23: 0];
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd29))begin
        {conv11_scale, conv11_zero3} <= rdata[23: 0];
    end
end

always @(posedge clk ) begin
    if(((npu_type == CONV11) || ((npu_type == CONV11_CONV33) || (npu_type == CONV11_CONV33_ADD) || (npu_type == CONV11_CONV33_CAT))) && (npu_cnt_2ff == 16'd15))begin
        conv11_relu   <= rdata[0];
    end
    else if(((npu_type == CONV33_CONV11) || (npu_type == CONV_CONV_P)) && (npu_cnt_2ff == 16'd30))begin
        conv11_relu   <= rdata[0];
    end
end

always @(posedge clk ) begin
    if((npu_type == ADD) && (npu_cnt_2ff == 16'd1))begin
        add_s_addr_0    <= rdata;
    end
    else if((npu_type == CONV11_CONV33_ADD) && (npu_cnt_2ff == 16'd31))begin
        add_s_addr_0    <= rdata;
    end
end

always @(posedge clk ) begin
    if((npu_type == ADD) && (npu_cnt_2ff == 16'd2))begin
        add_s_addr_1    <= rdata;
    end
    else if((npu_type == CONV11_CONV33_ADD) && (npu_cnt_2ff == 16'd32))begin
        add_s_addr_1    <= rdata;
    end
end

always @(posedge clk ) begin
    if((npu_type == ADD) && (npu_cnt_2ff == 16'd3))begin
        add_m_addr      <= rdata;
    end
    else if((npu_type == CONV11_CONV33_ADD) && (npu_cnt_2ff == 16'd33))begin
        add_m_addr      <= rdata;
    end
end

always @(posedge clk ) begin
    if((npu_type == ADD) && (npu_cnt_2ff == 16'd4))begin
        add_col_num            <= rdata[11: 0];
    end
    else if((npu_type == CONV11_CONV33_ADD) && (npu_cnt_2ff == 16'd34))begin
        add_col_num            <= rdata[11: 0];
    end
end

always @(posedge clk ) begin
    if((npu_type == ADD) && (npu_cnt_2ff == 16'd5))begin
        add_row_num    <= rdata[ 7: 0];
    end
    else if((npu_type == CONV11_CONV33_ADD) && (npu_cnt_2ff == 16'd35))begin
        add_row_num    <= rdata[ 7: 0];
    end
end

always @(posedge clk ) begin
    if((npu_type == ADD) && (npu_cnt_2ff == 16'd6))begin
        add_scale_1      <= rdata[15: 0];
        add_scale_2      <= rdata[31:16];
    end
    else if((npu_type == CONV11_CONV33_ADD) && (npu_cnt_2ff == 16'd36))begin
        add_scale_1      <= rdata[15: 0];
        add_scale_2      <= rdata[31:16];
    end
end

always @(posedge clk ) begin
    if((npu_type == ADD) && (npu_cnt_2ff == 16'd7))begin
        add_scale_3         <= rdata;
    end
    else if((npu_type == CONV11_CONV33_ADD) && (npu_cnt_2ff == 16'd37))begin
        add_scale_3         <= rdata;
    end
end

always @(posedge clk ) begin
    if((npu_type == ADD) && (npu_cnt_2ff == 16'd8))begin
        add_zero_1           <= rdata[ 7: 0];
        add_zero_2           <= rdata[15: 8];
    end
    else if((npu_type == CONV11_CONV33_ADD) && (npu_cnt_2ff == 16'd38))begin
        add_zero_1           <= rdata[ 7: 0];
        add_zero_2           <= rdata[15: 8];
    end
end

always @(posedge clk ) begin
    if((npu_type == CAT) && (npu_cnt_2ff == 16'd1))begin
        cat_s_addr_0    <= rdata;
    end
    else if((npu_type == CONV11_CONV33_CAT) && (npu_cnt_2ff == 16'd31))begin
        cat_s_addr_0    <= rdata;
    end
end

always @(posedge clk ) begin
    if((npu_type == CAT) && (npu_cnt_2ff == 16'd2))begin
        cat_s_addr_1    <= rdata;
    end
    else if((npu_type == CONV11_CONV33_CAT) && (npu_cnt_2ff == 16'd32))begin
        cat_s_addr_1    <= rdata;
    end
end

always @(posedge clk ) begin
    if((npu_type == CAT) && (npu_cnt_2ff == 16'd3))begin
        cat_m_addr           <= rdata;
    end
    else if((npu_type == CONV11_CONV33_CAT) && (npu_cnt_2ff == 16'd33))begin
        cat_m_addr           <= rdata;
    end
end

always @(posedge clk ) begin
    if((npu_type == CAT) && (npu_cnt_2ff == 16'd4))begin
        cat_col_num            <= rdata[12: 0];
    end
    else if((npu_type == CONV11_CONV33_CAT) && (npu_cnt_2ff == 16'd34))begin
        cat_col_num            <= rdata[12: 0];
    end
end

always @(posedge clk ) begin
    if((npu_type == CAT) && (npu_cnt_2ff == 16'd5))begin
        cat_row_num    <= rdata[ 7: 0];
    end
    else if((npu_type == CONV11_CONV33_CAT) && (npu_cnt_2ff == 16'd35))begin
        cat_row_num    <= rdata[ 7: 0];
    end
end

always @(posedge clk ) begin
    if((npu_type == CAT) && (npu_cnt_2ff == 16'd6))begin
        cat_channel_num  <= rdata[ 8: 0];
    end
    else if((npu_type == CONV11_CONV33_CAT) && (npu_cnt_2ff == 16'd36))begin
        cat_channel_num  <= rdata[ 8: 0];
    end
end

always @(posedge clk ) begin
    if((npu_type == CAT) && (npu_cnt_2ff == 16'd7))begin
        cat_scale_1         <= rdata[15: 0];
        cat_scale_2         <= rdata[31:16];
    end
    else if((npu_type == CONV11_CONV33_CAT) && (npu_cnt_2ff == 16'd37))begin
        cat_scale_1         <= rdata[15: 0];
        cat_scale_2         <= rdata[31:16];
    end
end

always @(posedge clk ) begin
    if((npu_type == CAT) && (npu_cnt_2ff == 16'd8))begin
        cat_scale_3          <= rdata;
    end
    else if((npu_type == CONV11_CONV33_CAT) && (npu_cnt_2ff == 16'd38))begin
        cat_scale_3          <= rdata;
    end
end

always @(posedge clk ) begin
    if((npu_type == CAT) && (npu_cnt_2ff == 16'd9))begin
        cat_zero_1          <= rdata[ 7: 0];
        cat_zero_2          <= rdata[15: 8];
    end
    else if((npu_type == CONV11_CONV33_CAT) && (npu_cnt_2ff == 16'd39))begin
        cat_zero_1          <= rdata[ 7: 0];
        cat_zero_2          <= rdata[15: 8];
    end
end

always @(posedge clk ) begin
    if((npu_type == SPPF) && (npu_cnt_2ff == 16'd1))begin
        sppf_s_addr     <= rdata;
    end
end

always @(posedge clk ) begin
    if((npu_type == SPPF) && (npu_cnt_2ff == 16'd2))begin
        sppf_m_addr     <= rdata;
    end
end

always @(posedge clk ) begin
    if((npu_type == SPPF) && (npu_cnt_2ff == 16'd3))begin
        sppf_col_channel_num <= rdata[11:0];
    end
end

always @(posedge clk ) begin
    if((npu_type == SPPF) && (npu_cnt_2ff == 16'd4))begin
        sppf_col_num           <= rdata[ 4: 0];
    end
end

always @(posedge clk ) begin
    if((npu_type == SPPF) && (npu_cnt_2ff == 16'd5))begin
        sppf_row_num   <= rdata[ 4: 0];
    end
end

always @(posedge clk ) begin
    if((npu_type == SPPF) && (npu_cnt_2ff == 16'd6))begin
        sppf_channel_num <= rdata[ 7: 0];
    end
end

always @(posedge clk ) begin
    if((npu_type == UPSAMPLE) && (npu_cnt_2ff == 16'd1))begin
        upsample_s_addr <= rdata;
    end
end

always @(posedge clk ) begin
    if((npu_type == UPSAMPLE) && (npu_cnt_2ff == 16'd2))begin
        upsample_m_addr <= rdata;
    end
end

always @(posedge clk ) begin
    if((npu_type == UPSAMPLE) && (npu_cnt_2ff == 16'd3))begin
        upsample_row_num     <= rdata[ 5:0];
    end
end

always @(posedge clk ) begin
    if((npu_type == UPSAMPLE) && (npu_cnt_2ff == 16'd4))begin
        upsample_channel_num   <= rdata[ 7: 0];
    end
end

always @(posedge clk ) begin
    if((npu_type == UPSAMPLE) && (npu_cnt_2ff == 16'd5))begin
        upsample_len   <= rdata[11: 0];
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_npu_start_calc <= 2'd0;
    end
    else begin
        s_npu_start_calc[0] <= (r_state == 2'b10) && (npu_cnt == npu_num);
        s_npu_start_calc[1] <= s_npu_start_calc[0];
    end
end

always @(posedge clk ) begin
    if(rst)begin
        npu_start_calc <= 1'b0;
        npu_calc_type  <= 16'd0;
    end
    else begin
        npu_start_calc <= s_npu_start_calc[1];
        npu_calc_type  <= npu_type;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        calc_end     <= 1'b0;
    end
    else begin
        calc_end     <= s_calc_end;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        npu_calc_end <= 1'b0;
    end
    else begin
        npu_calc_end <= npu_calc_end | ((s_calc_end) && (raddr == instruction_num));
        if((s_axi_awvalid & s_axi_awready & s_axi_wvalid & s_axi_wready & (s_axi_awaddr == REG_CLEAR_INTR)))begin
            npu_calc_end <= 1'b0;
        end
    end
end

//因为就一个读寄存器，所以这里就没有判断读地址
reg axi_r_state;
always @(posedge clk ) begin
    if(rst)begin
        axi_r_state <= 1'b0;
    end
    else begin
        if(s_axi_arvalid & s_axi_arready)begin
            axi_r_state <= 1'b1;
        end
        else begin
            if(s_axi_rvalid & s_axi_rready)begin
                axi_r_state <= 1'b0;
            end
        end
    end
end
always @(posedge clk ) begin
    if(rst)begin
        data_out_valid <= 1'b0;
    end
    else begin
        if(s_axi_arvalid & s_axi_arready)begin
            data_out_valid <= 1'b1;
        end
        else begin
            data_out_valid <= 1'b0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        rvalid <= 1'b0;
    end
    else begin
        if(data_out_valid)begin
            rvalid <= 1'b1;
        end
        else begin
            if(s_axi_rvalid & s_axi_rready)begin
                rvalid <= 1'b0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        bvalid <= 1'b0;
    end
    else begin
        if((s_axi_awvalid & s_axi_awready) && (s_axi_wvalid & s_axi_wready))begin
            bvalid <= 1'b1;
        end
        else begin
            if(bvalid & s_axi_bready)begin
                bvalid <= 1'b0;
            end
        end
    end
end

assign s_axi_awready = (s_axi_awvalid & s_axi_wvalid) && (!instruction_w_end) && (!instruction_num_en);
assign s_axi_wready  = (s_axi_awvalid & s_axi_wvalid) && (!instruction_w_end) && (!instruction_num_en);

assign s_axi_arready = s_axi_arvalid & (axi_r_state == 1'b0);
assign s_axi_rvalid  = rvalid        ;
assign s_axi_rdata   = 32'd0         ;
assign s_axi_rresp   = 2'b00         ;

assign s_axi_bvalid = bvalid;
assign s_axi_bresp  = 2'b00 ;

spram #(
    .DP     (REG_MEM_DP),
    .DW     (32        ),
    .PIPE   (2         ) 
) spram_inst(
    .clk    (clk       ),
    .wdata  (wdata     ),
    .wen    (wen       ),
    .waddr  (waddr     ),
    .ren    (ren       ),
    .raddr  (raddr     ),
    .rdata  (rdata     )
);
    
endmodule