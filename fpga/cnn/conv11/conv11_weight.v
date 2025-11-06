module conv11_weight (
    input          clk         ,
    input          rst         ,

    input          start       ,
    input  [31:0]  addr        ,
    input  [31:0]  len         ,
    input  [ 9:0]  weight_num  ,
    input          calc_end    ,
    input  [8:0]   cout_num    ,

    input  [127:0] s_data      ,
    input          s_data_valid,
    input          s_data_last ,
    output         s_data_ready,

    input          m_req       ,
    output [127:0] m_data_0    ,
    output [127:0] m_data_1    ,
    output [127:0] m_data_2    ,
    output [127:0] m_data_3    ,
    output [127:0] m_data_4    ,
    output [127:0] m_data_5    ,
    output [127:0] m_data_6    ,
    output [127:0] m_data_7    ,
    output [127:0] m_data_8    ,
    output [127:0] m_data_9    ,
    output [127:0] m_data_10   ,
    output [127:0] m_data_11   ,
    output [127:0] m_data_12   ,
    output [127:0] m_data_13   ,
    output [127:0] m_data_14   ,
    output [127:0] m_data_15   ,
    output         m_data_valid,
    output         m_data_last ,
    input          bias_req    ,
    output [63:0]  bias_data   ,
    output         bias_valid  ,
    output         bias_last   ,


    output [31:0]  cmd_addr    ,
    output [31:0]  cmd_len     ,
    output         cmd_valid   ,
    input          cmd_ready   
);

genvar i;

localparam DP = 512;
localparam DW = 128;
localparam DP_W = $clog2(DP);

localparam IDLE = 5'b0_0001;
localparam ADDR = 5'b0_0010;
localparam W    = 5'b0_0100;
localparam WAIT = 5'b0_1000;
localparam R    = 5'b1_0000;

(* mark_debug = "true" *)reg [4:0] curr_state;
reg [4:0] next_state;

reg s_data_last_ff;
reg [8:0] s_cout_num;

reg [31:0]  cmd_addr_r ; 
reg [31:0]  cmd_len_r  ;  
reg         cmd_valid_r;

wire [127:0]      wdata       ;
wire              wen  [15:0] ; 
wire [DP_W - 1:0] waddr       ;
(* mark_debug = "true" *)reg               ren         ;  
(* mark_debug = "true" *)reg  [DP_W - 1:0] raddr       ;
wire [127:0]      rdata[15:0] ;

reg [9:0] calc_weight_num;
reg [4:0]        w_cnt ;
reg [DP_W - 1:0] w_addr;

reg s_ready;

wire [63:0] wdata_bias;
wire        wen_bias  ;
reg  [ 7:0] waddr_bias;
wire        ren_bias  ;
reg  [ 7:0] raddr_bias;
wire [63:0] rdata_bias;

reg ren_ff ;
reg ren_2ff;

reg [4:0] bias_r_cnt;
reg       bias_rlast;
reg       bias_rlast_ff;
reg       ren_bias_ff ;
reg       ren_bias_2ff;

always @(posedge clk ) begin
    if(rst)begin
        curr_state <= IDLE;
    end
    else begin
        curr_state <= next_state;
    end
end

always @(*) begin
    case (curr_state)
        IDLE: begin
            if(start)begin
                next_state = ADDR;
            end
            else begin
                next_state = IDLE;
            end
        end 
        ADDR: begin
            if(cmd_valid & cmd_ready)begin
                next_state = W;
            end
            else begin
                next_state = ADDR;
            end
        end
        W: begin
            if(s_data_last_ff)begin
                next_state = WAIT;
            end
            else begin
                next_state = W;
            end
        end
        WAIT: begin
            if(calc_end)begin
                next_state = IDLE;
            end
            else if(m_req)begin
                next_state = R;
            end
            else begin
                next_state = WAIT;
            end
        end
        R: begin
            if(m_data_last)begin
                next_state = WAIT;
            end
            else begin
                next_state = R;
            end
        end
        default: begin
            next_state = IDLE;
        end
    endcase
end

always @(posedge clk ) begin
    if(start)begin
        cmd_addr_r <= addr;
        cmd_len_r  <= len ;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        cmd_valid_r <= 1'b0;
    end
    else begin
        if((curr_state == IDLE) && (next_state == ADDR))begin
            cmd_valid_r <= 1'b1;
        end
        else begin
            if(cmd_valid & cmd_ready)begin
                cmd_valid_r <= 1'b0;
            end
        end
    end
end

assign cmd_addr  = cmd_addr_r ;
assign cmd_len   = cmd_len_r  ;
assign cmd_valid = cmd_valid_r;

always @(posedge clk ) begin
    if(rst)begin
        s_data_last_ff <= 1'b0;
    end
    else begin
        s_data_last_ff <= s_data_last & s_data_ready & s_data_valid;
    end
end

always @(posedge clk ) begin
    if(start)begin
        calc_weight_num <= weight_num - 1'b1;
        s_cout_num <= (cout_num >> 1'b1) - 1'b1;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        w_addr <= {DP_W{1'b0}};
    end
    else begin
        if((curr_state == W))begin
            if((s_data_ready & s_data_valid) && (w_cnt == 4'b1111))begin
                w_addr <= w_addr + 1'b1;
            end
        end
        else begin
            w_addr <= {DP_W{1'b0}};
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        w_cnt <= 5'd0;
    end
    else begin
        if(curr_state == W)begin
            if(s_data_ready & s_data_valid)begin
                if(w_cnt == 5'b01111)begin
                    if(w_addr == calc_weight_num)begin
                        w_cnt <= 5'b1_0000;
                    end
                    else begin
                        w_cnt <= 5'd0;
                    end              
                end
                else begin
                    if(w_cnt != 5'b1_0000)begin
                        w_cnt <= w_cnt + 5'd1;
                    end
                end
            end
        end
        else begin
            w_cnt <= 4'd0;
        end
    end
end

assign waddr   = w_addr;
assign wdata   = s_data;
assign wen[ 0] = (s_data_ready & s_data_valid) && (w_cnt == 4'd0 );
assign wen[ 1] = (s_data_ready & s_data_valid) && (w_cnt == 4'd1 );
assign wen[ 2] = (s_data_ready & s_data_valid) && (w_cnt == 4'd2 );
assign wen[ 3] = (s_data_ready & s_data_valid) && (w_cnt == 4'd3 );
assign wen[ 4] = (s_data_ready & s_data_valid) && (w_cnt == 4'd4 );
assign wen[ 5] = (s_data_ready & s_data_valid) && (w_cnt == 4'd5 );
assign wen[ 6] = (s_data_ready & s_data_valid) && (w_cnt == 4'd6 );
assign wen[ 7] = (s_data_ready & s_data_valid) && (w_cnt == 4'd7 );
assign wen[ 8] = (s_data_ready & s_data_valid) && (w_cnt == 4'd8 );
assign wen[ 9] = (s_data_ready & s_data_valid) && (w_cnt == 4'd9 );
assign wen[10] = (s_data_ready & s_data_valid) && (w_cnt == 4'd10);
assign wen[11] = (s_data_ready & s_data_valid) && (w_cnt == 4'd11);
assign wen[12] = (s_data_ready & s_data_valid) && (w_cnt == 4'd12);
assign wen[13] = (s_data_ready & s_data_valid) && (w_cnt == 4'd13);
assign wen[14] = (s_data_ready & s_data_valid) && (w_cnt == 4'd14);
assign wen[15] = (s_data_ready & s_data_valid) && (w_cnt == 4'd15);

always @(posedge clk ) begin
    if(rst)begin
        s_ready <= 1'b0;
    end
    else begin
        if(curr_state == IDLE)begin
            s_ready <= 1'b1;
        end
        else begin
            if((waddr_bias == s_cout_num) && (wen_bias == 1'b1))begin
                s_ready <= 1'b0;
            end
        end
    end
end

assign s_data_ready = (curr_state == W) && (s_ready == 1'b1);

assign wdata_bias = {s_data[95:64], s_data[31:0]};
assign wen_bias   = (s_data_ready & s_data_valid) && (w_cnt == 5'd16);

always @(posedge clk ) begin
    if(rst)begin
        waddr_bias <= 8'd0;
    end
    else begin
        if(curr_state == W)begin
            if(wen_bias)begin
                waddr_bias <= waddr_bias + 8'd1;
            end
        end
        else begin
            waddr_bias <= 8'd0;
        end
    end
end

always @(posedge clk) begin
    if(rst)begin
        ren <= 1'b0;
    end
    else begin
        if((curr_state == WAIT) && (next_state == R))begin
            ren <= 1'b1;
        end
        else begin
            ren <= 1'b0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        raddr <= {DP_W{1'b0}};
    end
    else begin
        if(curr_state == R)begin
            if(ren)begin
                if(raddr == calc_weight_num)begin
                    raddr <= {DP_W{1'b0}};
                end
                else begin
                    raddr <= raddr + 1'b1;
                end
            end
        end
        if(curr_state == IDLE)begin
            raddr <= {DP_W{1'b0}};
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        ren_ff  <= 1'b0;
        ren_2ff <= 1'b0;
    end
    else begin
        ren_ff  <= ren   ;
        ren_2ff <= ren_ff;
    end
end

assign m_data_0     = rdata[ 0];
assign m_data_1     = rdata[ 1];
assign m_data_2     = rdata[ 2];
assign m_data_3     = rdata[ 3];
assign m_data_4     = rdata[ 4];
assign m_data_5     = rdata[ 5];
assign m_data_6     = rdata[ 6];
assign m_data_7     = rdata[ 7];
assign m_data_8     = rdata[ 8];
assign m_data_9     = rdata[ 9];
assign m_data_10    = rdata[10];
assign m_data_11    = rdata[11];
assign m_data_12    = rdata[12];
assign m_data_13    = rdata[13];
assign m_data_14    = rdata[14];
assign m_data_15    = rdata[15];
assign m_data_valid = ren_2ff  ;
assign m_data_last  = ren_2ff  ;

always @(posedge clk ) begin
    if(rst)begin
        bias_r_cnt <= 5'd0;
    end
    else begin
        if(bias_req)begin
            bias_r_cnt <= 5'd1;
        end
        else begin
            if((bias_r_cnt >= 5'd1) && (bias_r_cnt <= 5'd8))begin
                bias_r_cnt <= bias_r_cnt + 5'd1;
            end
            else begin
                bias_r_cnt <= 5'd0;
            end
        end
    end
end

assign ren_bias = (bias_r_cnt >= 5'd1) && (bias_r_cnt <= 5'd8);

always @(posedge clk ) begin
    if(rst)begin
        raddr_bias <= 8'd0;
    end
    else begin
        if(curr_state == IDLE)begin
            raddr_bias <= 8'd0;
        end
        else begin
            if(ren_bias)begin
                if(raddr_bias == s_cout_num)begin
                    raddr_bias <= 8'd0;
                end
                else begin
                    raddr_bias <= raddr_bias + 8'd1;
                end
            end
        end
    end
end

assign bias_data = rdata_bias;

always @(posedge clk ) begin
    if(rst)begin
        ren_bias_ff  <= 1'b0;
        ren_bias_2ff <= 1'b0;

        bias_rlast    <= 1'b0;
        bias_rlast_ff <= 1'b0;
    end
    else begin
        ren_bias_ff  <= ren_bias   ;
        ren_bias_2ff <= ren_bias_ff;

        bias_rlast    <= ren_bias & (bias_r_cnt == 5'd8);
        bias_rlast_ff <= bias_rlast;
    end
end
assign bias_valid = ren_bias_2ff ;
assign bias_last  = bias_rlast_ff;

generate
    for (i = 0; i < 16; i = i+1) begin : WEIGHT_11
        spram #(
            .DP (DP),
            .DW (DW) 
        ) spram_inst (
            .clk      (clk     ),
            .wdata    (wdata   ),
            .wen      (wen[i]  ),
            .waddr    (waddr   ),
            .ren      (ren     ),
            .raddr    (raddr   ),
            .rdata    (rdata[i])
        );
    end
endgenerate

spram #(
    .DP (256),
    .DW (64 ) 
) bias (
    .clk      (clk       ),
    .wdata    (wdata_bias),
    .wen      (wen_bias  ),
    .waddr    (waddr_bias),
    .ren      (ren_bias  ),
    .raddr    (raddr_bias),
    .rdata    (rdata_bias)
);
    
endmodule