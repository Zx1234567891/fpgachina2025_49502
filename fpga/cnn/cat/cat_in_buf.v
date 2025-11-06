module cat_in_buf (
    input          clk           ,
    input          rst           ,
    
    input          start         ,
    input  [8:0]   col_num       , // col_num = col * channel
    input  [8:0]   channel_num   ,
 
    input  [127:0] s_data_0      ,
    input          s_data_0_valid,
    input          s_data_0_last ,
    output         s_data_0_ready,

    input  [127:0] s_data_1      ,
    input          s_data_1_valid,
    input          s_data_1_last ,
    output         s_data_1_ready,

    output         s_data_end    ,

    output [127:0] m_data        ,
    output         m_data_valid_0,
    output         m_data_valid_1,
    output         m_data_last   ,
    input          m_data_req     
);

localparam DW = 128;
localparam DP = 320;
localparam DP_W = $clog2(DP);

localparam IDLE   = 5'b0_0001;
localparam W      = 5'b0_0010;
localparam WAIT_W = 5'b0_0100;
localparam WAIT_R = 5'b0_1000;
localparam R      = 5'b1_0000;

(* mark_debug = "true" *)reg [4:0] curr_state;
reg [4:0] next_state;

reg s_data_0_ready_r;
reg s_data_1_ready_r;

reg [9:0]  s_col_num;
(* mark_debug = "true" *)reg [9:0]  col_cnt  ;
reg [8:0]  s_channel_num;
(* mark_debug = "true" *)reg [8:0]  channel_cnt;

wire              wen_0  ;
wire              wen_1  ;
reg  [DP_W - 1:0] waddr_0;
reg  [DP_W - 1:0] waddr_1;
wire [127:0]      wdata_0;
wire [127:0]      wdata_1;

(* mark_debug = "true" *)reg               ren    ;
wire              ren_0  ;
(* mark_debug = "true" *)reg  [DP_W - 1:0] raddr_0;
wire              ren_1  ;
(* mark_debug = "true" *)reg  [DP_W - 1:0] raddr_1;
wire [127:0]      rdata_0;
wire [127:0]      rdata_1;

reg ren_1_ff ;
reg ren_1_2ff;
reg ren_2_ff ;
reg ren_2_2ff;

reg last   ;
reg last_ff;

reg s_data_end_r;
reg r_ping;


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
            next_state = W;
        end 
        W: begin
            if((s_data_0_last & s_data_0_valid) & (s_data_1_last & s_data_1_valid))begin
                next_state = WAIT_R;
            end
            else if((s_data_0_last & s_data_0_valid) | (s_data_1_last & s_data_1_valid))begin
                next_state = WAIT_W;
            end
            else begin
                next_state = W;
            end
        end
        WAIT_W: begin
            if((s_data_0_last & s_data_0_valid) | (s_data_1_last & s_data_1_valid))begin
                next_state = WAIT_R;
            end
            else begin
                next_state = WAIT_W;
            end
        end
        WAIT_R: begin
            if(m_data_req)begin
                next_state = R;
            end
            else begin
                next_state = WAIT_R;
            end
        end
        R: begin
            if(m_data_last)begin
                next_state = IDLE;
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
    if(rst)begin
        s_col_num <= 10'd0;
        s_channel_num <= 9'd0;
    end
    else begin
        if(start)begin
            s_col_num <= {col_num, 1'b0} - 10'd1;
            s_channel_num <= (channel_num >> 3'd4) - 9'd1;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_data_0_ready_r <= 1'b0;
    end
    else begin
        if((curr_state == IDLE) && (next_state == W))begin
            s_data_0_ready_r <= 1'b1;
        end
        else begin
            if((s_data_0_last & s_data_0_valid))begin
                s_data_0_ready_r <= 1'b0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_data_1_ready_r <= 1'b0;
    end
    else begin
        if((curr_state == IDLE) && (next_state == W))begin
            s_data_1_ready_r <= 1'b1;
        end
        else begin
            if((s_data_1_last & s_data_1_valid))begin
                s_data_1_ready_r <= 1'b0;
            end
        end
    end
end

assign s_data_0_ready = s_data_0_ready_r;
assign s_data_1_ready = s_data_1_ready_r;

always @(posedge clk ) begin
    if(rst)begin
        waddr_0 <= {DP_W{1'b0}};
    end
    else begin
        if(curr_state == IDLE)begin
            waddr_0 <= {DP_W{1'b0}};
        end
        else begin
            if(wen_0 == 1'b1)begin
                waddr_0 <= waddr_0 + 1'b1;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        waddr_1 <= {DP_W{1'b0}};
    end
    else begin
        if(curr_state == IDLE)begin
            waddr_1 <= {DP_W{1'b0}};
        end
        else begin
            if(wen_1 == 1'b1)begin
                waddr_1 <= waddr_1 + 1'b1;
            end
        end
    end
end

assign wen_0   = s_data_0_ready & s_data_0_valid;
assign wen_1   = s_data_1_ready & s_data_1_valid;
assign wdata_0 = s_data_0;
assign wdata_1 = s_data_1;

always @(posedge clk ) begin
    if(rst)begin
        ren <= 1'b0;
    end
    else begin
        if((curr_state == WAIT_R) && (next_state == R))begin
            ren <= 1'b1;
        end
        else begin
            if(col_cnt == s_col_num)begin
                ren <= 1'b0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        channel_cnt <= 9'd0;
    end
    else begin
        if(ren == 1'b1)begin
            if(channel_cnt == s_channel_num)begin
                channel_cnt <= 9'd0;
            end
            else begin
                channel_cnt <= channel_cnt + 9'd1;
            end
        end
        else begin
            channel_cnt <= 9'd0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        col_cnt <= 10'd0;
    end
    else begin
        if(ren)begin
            col_cnt <= col_cnt + 10'd1;
        end
        else begin
            col_cnt <= 10'd0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_ping <= 1'b0;
    end
    else begin
        if(curr_state == R)begin
            if(channel_cnt == s_channel_num)begin
                r_ping <= !r_ping;
            end
        end
        else begin
            r_ping <= 1'b0;
        end
    end
end

assign ren_0 = ren && !r_ping;
assign ren_1 = ren &&  r_ping;

always @(posedge clk ) begin
    if(rst)begin
        raddr_0 <= {DP_W{1'b0}};
    end
    else begin
        if(curr_state == R)begin
            if(ren_0)begin
                raddr_0 <= raddr_0 + 1'b1;
            end
        end
        else begin
            raddr_0 <= {DP_W{1'b0}};
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        raddr_1 <= {DP_W{1'b0}};
    end
    else begin
        if(curr_state == R)begin
            if(ren_1)begin
                raddr_1 <= raddr_1 + 1'b1;
            end
        end
        else begin
            raddr_1 <= {DP_W{1'b0}};
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        ren_1_2ff <= 1'b0;
        ren_1_ff  <= 1'b0;
        ren_2_2ff <= 1'b0;
        ren_2_ff  <= 1'b0;
        last      <= 1'b0;
        last_ff   <= 1'b0;
    end
    else begin
        ren_1_ff  <= ren_0   ;
        ren_1_2ff <= ren_1_ff;

        ren_2_ff  <= ren_1   ;
        ren_2_2ff <= ren_2_ff;

        last    <= ren_1 & (col_cnt == s_col_num);
        last_ff <= last  ;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_data_end_r <= 1'b0;
    end
    else begin
        if((s_data_0_last & s_data_0_valid) & (s_data_1_last & s_data_1_valid))begin
            s_data_end_r <= 1'b1;
        end
        else if((curr_state == WAIT_W) && ((s_data_0_last & s_data_0_valid) | (s_data_1_last & s_data_1_valid)))begin
            s_data_end_r <= 1'b1;
        end
        else begin
            s_data_end_r <= 1'b0;
        end
    end
end

assign s_data_end = s_data_end_r;

assign m_data         = ren_1_2ff ? rdata_0 : rdata_1;
assign m_data_valid_0 = ren_1_2ff;
assign m_data_valid_1 = ren_2_2ff;
assign m_data_last    = last_ff  ;

spram #(
    .DP       (DP   ),
    .DW       (DW   ) 
) spram_0_inst (
    .clk      (clk  ),
    .wdata    (wdata_0),
    .wen      (wen_0  ),
    .waddr    (waddr_0),
    .ren      (ren_0  ),
    .raddr    (raddr_0),
    .rdata    (rdata_0)
);

spram #(
    .DP       (DP   ),
    .DW       (DW   ) 
) spram_1_inst (
    .clk      (clk  ),
    .wdata    (wdata_1),
    .wen      (wen_1  ),
    .waddr    (waddr_1),
    .ren      (ren_1  ),
    .raddr    (raddr_1),
    .rdata    (rdata_1)
);
    
endmodule