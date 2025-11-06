module conv33_weight (
    input          clk         ,
    input          rst         ,

    input          start       ,
    input          en_conv11   ,
    input  [31:0]  addr        ,
    input  [31:0]  len         ,
    input  [11:0]  weight_num  ,
    input          calc_end    ,
    input  [8:0]   cout_num    ,

    input  [127:0] s_data      ,
    (* mark_debug = "true" *)input          s_data_valid,
    (* mark_debug = "true" *)input          s_data_last ,
    (* mark_debug = "true" *)output         s_data_ready,

    (* mark_debug = "true" *)input          m_req       ,
    output [127:0] m_data_0    ,
    output [127:0] m_data_1    ,
    output [127:0] m_data_2    ,
    output [127:0] m_data_3    ,
    output [127:0] m_data_4    ,
    output [127:0] m_data_5    ,
    output [127:0] m_data_6    ,
    output [127:0] m_data_7    ,
    output [127:0] m_data_8    ,
    (* mark_debug = "true" *)output         m_data_valid,
    (* mark_debug = "true" *)output         m_data_last ,
    (* mark_debug = "true" *)input          bias_req    ,
    output [63:0]  bias_data   ,
    (* mark_debug = "true" *)output         bias_valid  ,
    (* mark_debug = "true" *)output         bias_last   ,

    output [31:0]  cmd_addr    ,
    output [31:0]  cmd_len     ,
    output         cmd_valid   ,
    input          cmd_ready    
    
);

localparam DP = 2048;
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

reg [6:0] s_cout_num;

reg [31:0]  cmd_addr_r ; 
reg [31:0]  cmd_len_r  ;  
reg         cmd_valid_r;

wire [DW - 1:0]   wdata_1;
wire              wen_1  ;
wire [DP_W - 1:0] waddr_1;
wire              ren_1  ;
wire [DP_W - 1:0] raddr_1;
wire [DW - 1:0]   rdata_1;

wire [DW - 1:0]   wdata_2;
wire              wen_2  ;
wire [DP_W - 1:0] waddr_2;
wire              ren_2  ;
wire [DP_W - 1:0] raddr_2;
wire [DW - 1:0]   rdata_2;

wire [DW - 1:0]   wdata_3;
wire              wen_3  ;
wire [DP_W - 1:0] waddr_3;
wire              ren_3  ;
wire [DP_W - 1:0] raddr_3;
wire [DW - 1:0]   rdata_3;

wire [DW - 1:0]   wdata_4;
wire              wen_4  ;
wire [DP_W - 1:0] waddr_4;
wire              ren_4  ;
wire [DP_W - 1:0] raddr_4;
wire [DW - 1:0]   rdata_4;

wire [DW - 1:0]   wdata_5;
wire              wen_5  ;
wire [DP_W - 1:0] waddr_5;
wire              ren_5  ;
wire [DP_W - 1:0] raddr_5;
wire [DW - 1:0]   rdata_5;

wire [DW - 1:0]   wdata_6;
wire              wen_6  ;
wire [DP_W - 1:0] waddr_6;
wire              ren_6  ;
wire [DP_W - 1:0] raddr_6;
wire [DW - 1:0]   rdata_6;

wire [DW - 1:0]   wdata_7;
wire              wen_7  ;
wire [DP_W - 1:0] waddr_7;
wire              ren_7  ;
wire [DP_W - 1:0] raddr_7;
wire [DW - 1:0]   rdata_7;

wire [DW - 1:0]   wdata_8;
wire              wen_8  ;
wire [DP_W - 1:0] waddr_8;
wire              ren_8  ;
wire [DP_W - 1:0] raddr_8;
wire [DW - 1:0]   rdata_8;

wire [DW - 1:0]   wdata_9;
wire              wen_9  ;
wire [DP_W - 1:0] waddr_9;
wire              ren_9  ;
wire [DP_W - 1:0] raddr_9;
wire [DW - 1:0]   rdata_9;

wire [63:0] wdata_10;
wire        wen_10  ;
reg  [ 6:0] waddr_10;
wire        ren_10  ;
reg  [ 6:0] raddr_10;
wire [63:0] rdata_10;
reg         ren_10_ff;
reg         ren_10_2ff;
reg  [ 3:0] bias_r_cnt;
reg         bias_rlast;
reg         bias_rlast_ff;

reg  [DP_W - 1:0] waddr  ;

reg [11:0] calc_weight_num;
reg [3:0] w_ram_cnt;
reg s_ready;

reg [DP_W - 1:0] raddr;
wire ren;
reg [4:0] r_cnt;
reg  ren_ff;
reg  ren_2ff;
reg  r_last;
reg  r_last_ff;

reg [127:0] m_data_0_r    ;    
reg [127:0] m_data_1_r    ;    
reg [127:0] m_data_2_r    ;    
reg [127:0] m_data_3_r    ;    
reg [127:0] m_data_4_r    ;    
reg [127:0] m_data_5_r    ;    
reg [127:0] m_data_6_r    ;    
reg [127:0] m_data_7_r    ;    
reg [127:0] m_data_8_r    ;    
reg         m_data_valid_r;
reg         m_data_last_r ; 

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
    if(rst)begin
        calc_weight_num <= 12'd0;
    end
    else begin
        if(start)begin
            calc_weight_num <= weight_num - 12'd1;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        w_ram_cnt <= 4'd0;
    end
    else begin
        if(curr_state == IDLE)begin
            if(en_conv11)begin
                w_ram_cnt <= 4'd4;
            end
            else begin
                w_ram_cnt <= 4'd0;
            end   
        end
        else if(waddr == calc_weight_num)begin
            if(en_conv11)begin
                w_ram_cnt <= 4'd9;
            end
            else begin
                w_ram_cnt <= w_ram_cnt + 4'd1;
            end
        end
    end
end

assign wen = s_data_ready & s_data_valid;

always @(posedge clk ) begin
    if(rst)begin
        waddr <= {DP_W{1'b0}};
    end
    else begin
        if(curr_state == W)begin
            if(wen)begin
                if(waddr == calc_weight_num) begin
                    waddr <= {DP_W{1'b0}};
                end
                else begin
                    waddr <= waddr + 1'b1;
                end
            end
        end
        else begin
            waddr <= {DP_W{1'b0}};
        end
    end
end

assign wen_1 = wen & (w_ram_cnt == 4'd0);
assign wen_2 = wen & (w_ram_cnt == 4'd1);
assign wen_3 = wen & (w_ram_cnt == 4'd2);
assign wen_4 = wen & (w_ram_cnt == 4'd3);
assign wen_5 = wen & (w_ram_cnt == 4'd4);
assign wen_6 = wen & (w_ram_cnt == 4'd5);
assign wen_7 = wen & (w_ram_cnt == 4'd6);
assign wen_8 = wen & (w_ram_cnt == 4'd7);
assign wen_9 = wen & (w_ram_cnt == 4'd8);

assign wdata_1 = s_data; 
assign waddr_1 = waddr ;
assign wdata_2 = s_data; 
assign waddr_2 = waddr ;
assign wdata_3 = s_data; 
assign waddr_3 = waddr ;
assign wdata_4 = s_data; 
assign waddr_4 = waddr ;
assign wdata_5 = s_data; 
assign waddr_5 = waddr ;
assign wdata_6 = s_data; 
assign waddr_6 = waddr ;
assign wdata_7 = s_data; 
assign waddr_7 = waddr ;
assign wdata_8 = s_data; 
assign waddr_8 = waddr ;
assign wdata_9 = s_data; 
assign waddr_9 = waddr ;

always @(posedge clk ) begin
    if(rst)begin
        s_ready <= 1'b0;
    end
    else begin
        if(curr_state == IDLE)begin
            s_ready <= 1'b1;
        end
        else begin
            if((w_ram_cnt == 4'd9) && (waddr_10 == s_cout_num) && (wen == 1'b1))begin
                s_ready <= 1'b0;
            end
        end
    end
end

assign s_data_ready = (curr_state == W) && (s_ready == 1'b1);

assign ren = (curr_state == R) && (r_cnt < 5'd16);
always @(posedge clk ) begin
    if(rst)begin
        r_cnt <= 5'd0;
    end
    else begin
        if(curr_state == R)begin
            if(ren)begin
                r_cnt <= r_cnt + 5'd1;
            end
        end
        else begin
            r_cnt <= 5'd0;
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

assign raddr_1 = raddr;
assign raddr_2 = raddr;
assign raddr_3 = raddr;
assign raddr_4 = raddr;
assign raddr_5 = raddr;
assign raddr_6 = raddr;
assign raddr_7 = raddr;
assign raddr_8 = raddr;
assign raddr_9 = raddr;

assign ren_1 = ren;
assign ren_2 = ren;
assign ren_3 = ren;
assign ren_4 = ren;
assign ren_5 = ren;
assign ren_6 = ren;
assign ren_7 = ren;
assign ren_8 = ren;
assign ren_9 = ren;

always @(posedge clk ) begin
    if(en_conv11)begin
        m_data_0_r <= 128'd0;
        m_data_1_r <= 128'd0;
        m_data_2_r <= 128'd0;
        m_data_3_r <= 128'd0;
        m_data_5_r <= 128'd0;
        m_data_6_r <= 128'd0;
        m_data_7_r <= 128'd0;
        m_data_8_r <= 128'd0;
    end
    else begin
        m_data_0_r <= rdata_1;
        m_data_1_r <= rdata_2;
        m_data_2_r <= rdata_3;
        m_data_3_r <= rdata_4;
        m_data_5_r <= rdata_6;
        m_data_6_r <= rdata_7;
        m_data_7_r <= rdata_8;
        m_data_8_r <= rdata_9;
    end
    m_data_4_r <= rdata_5;
end

always @(posedge clk ) begin
    if(rst)begin
        ren_ff  <= 1'b0;
        ren_2ff <= 1'b0;

        r_last    <= 1'b0;
        r_last_ff <= 1'b0;
    end
    else begin
        ren_ff  <= ren   ;
        ren_2ff <= ren_ff;

        r_last    <= r_cnt == 5'd15;
        r_last_ff <= r_last;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        m_data_valid_r <= 1'b0;
        m_data_last_r  <= 1'b0;
    end
    else begin
        m_data_valid_r <= ren_2ff  ;
        m_data_last_r  <= r_last_ff;
    end
end

assign m_data_0     = m_data_0_r    ;
assign m_data_1     = m_data_1_r    ;
assign m_data_2     = m_data_2_r    ;
assign m_data_3     = m_data_3_r    ;
assign m_data_4     = m_data_4_r    ;
assign m_data_5     = m_data_5_r    ;
assign m_data_6     = m_data_6_r    ;
assign m_data_7     = m_data_7_r    ;
assign m_data_8     = m_data_8_r    ;
assign m_data_valid = m_data_valid_r;
assign m_data_last  = m_data_last_r ;

assign wen_10 = s_data_ready & s_data_valid & (w_ram_cnt == 4'd9);
always @(posedge clk ) begin
    if(rst)begin
        waddr_10 <= 7'd0;
    end
    else begin
        if(curr_state == IDLE)begin
            waddr_10 <= 7'd0;
        end
        else begin
            if(wen_10)begin
                waddr_10 <= waddr_10 + 7'd1;
            end
        end
    end
end

assign wdata_10 = {s_data[95:64], s_data[31:0]};;

always @(posedge clk ) begin
    if(rst)begin
        bias_r_cnt <= 4'd0;
    end
    else begin
        if(bias_req)begin
            bias_r_cnt <= 4'd1;
        end
        else begin
            if((bias_r_cnt >= 4'd1) && (bias_r_cnt <= 4'd8))begin
                bias_r_cnt <= bias_r_cnt + 4'd1;
            end
            else begin
                bias_r_cnt <= 4'd0;
            end
        end 
    end
end

assign ren_10 = (bias_r_cnt >= 4'd1) && (bias_r_cnt <= 4'd8);

always @(posedge clk ) begin
    if(start)begin
        s_cout_num <= (cout_num >> 1'b1) - 7'd1;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        raddr_10 <= 7'd0;
    end
    else begin
        if(curr_state == IDLE)begin
            raddr_10 <= 7'd0;
        end
        else begin
            if(ren_10)begin
                if(raddr_10 == s_cout_num)begin
                    raddr_10 <= 7'd0;
                end
                else begin
                    raddr_10 <= raddr_10 + 7'd1;
                end
            end
        end
    end
end
assign bias_data = rdata_10;

always @(posedge clk ) begin
    if(rst)begin
        ren_10_ff  <= 1'b0;
        ren_10_2ff <= 1'b0;

        bias_rlast    <= 1'b0;
        bias_rlast_ff <= 1'b0;
    end
    else begin
        ren_10_ff  <= ren_10   ;
        ren_10_2ff <= ren_10_ff;

        bias_rlast    <= ren_10 & (bias_r_cnt == 4'd8);
        bias_rlast_ff <= bias_rlast;
    end
end
assign bias_valid = ren_10_2ff;
assign bias_last  = bias_rlast_ff;

spram #(
    .DP (DP),
    .DW (DW) 
) spram_1 (
    .clk      (clk    ),
    .wdata    (wdata_1),
    .wen      (wen_1  ),
    .waddr    (waddr_1),
    .ren      (ren_1  ),
    .raddr    (raddr_1),
    .rdata    (rdata_1)
);

spram #(
    .DP (DP),
    .DW (DW) 
) spram_2 (
    .clk      (clk    ),
    .wdata    (wdata_2),
    .wen      (wen_2  ),
    .waddr    (waddr_2),
    .ren      (ren_2  ),
    .raddr    (raddr_2),
    .rdata    (rdata_2)
);

spram #(
    .DP (DP),
    .DW (DW) 
) spram_3 (
    .clk      (clk    ),
    .wdata    (wdata_3),
    .wen      (wen_3  ),
    .waddr    (waddr_3),
    .ren      (ren_3  ),
    .raddr    (raddr_3),
    .rdata    (rdata_3)
);

spram #(
    .DP (DP),
    .DW (DW) 
) spram_4 (
    .clk      (clk    ),
    .wdata    (wdata_4),
    .wen      (wen_4  ),
    .waddr    (waddr_4),
    .ren      (ren_4  ),
    .raddr    (raddr_4),
    .rdata    (rdata_4)
);

spram #(
    .DP (DP),
    .DW (DW) 
) spram_5 (
    .clk      (clk    ),
    .wdata    (wdata_5),
    .wen      (wen_5  ),
    .waddr    (waddr_5),
    .ren      (ren_5  ),
    .raddr    (raddr_5),
    .rdata    (rdata_5)
);

spram #(
    .DP (DP),
    .DW (DW) 
) spram_6 (
    .clk      (clk    ),
    .wdata    (wdata_6),
    .wen      (wen_6  ),
    .waddr    (waddr_6),
    .ren      (ren_6  ),
    .raddr    (raddr_6),
    .rdata    (rdata_6)
);

spram #(
    .DP (DP),
    .DW (DW) 
) spram_7 (
    .clk      (clk    ),
    .wdata    (wdata_7),
    .wen      (wen_7  ),
    .waddr    (waddr_7),
    .ren      (ren_7  ),
    .raddr    (raddr_7),
    .rdata    (rdata_7)
);

spram #(
    .DP (DP),
    .DW (DW) 
) spram_8 (
    .clk      (clk    ),
    .wdata    (wdata_8),
    .wen      (wen_8  ),
    .waddr    (waddr_8),
    .ren      (ren_8  ),
    .raddr    (raddr_8),
    .rdata    (rdata_8)
);

spram #(
    .DP (DP),
    .DW (DW) 
) spram_9 (
    .clk      (clk    ),
    .wdata    (wdata_9),
    .wen      (wen_9  ),
    .waddr    (waddr_9),
    .ren      (ren_9  ),
    .raddr    (raddr_9),
    .rdata    (rdata_9)
);

spram #(
    .DP (128),
    .DW (64 ) 
) bias (
    .clk      (clk    ),
    .wdata    (wdata_10),
    .wen      (wen_10  ),
    .waddr    (waddr_10),
    .ren      (ren_10  ),
    .raddr    (raddr_10),
    .rdata    (rdata_10)
);
    
endmodule