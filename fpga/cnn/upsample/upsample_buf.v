module upsample_buf (
    input          clk         ,
    input          rst         ,
    input          start       ,
    input  [7:0]   channel_num ,

    input  [127:0] s_data      ,
    input          s_data_valid,
    input          s_data_last ,
    output         s_data_ready,

    output [127:0] m_data      ,
    output         m_data_valid,
    output         m_data_last ,
    input          m_data_ready,

    input          m_req        
);

localparam DW = 128;
localparam DP = 160;
localparam DP_W = $clog2(DP);

reg [DW - 1:0] mem_0 [DP - 1:0];
reg [DW - 1:0] mem_1 [DP - 1:0];

localparam IDLE   = 6'b00_0001;
localparam W      = 6'b00_0010;
localparam WAIT_R = 6'b00_0100;
localparam R1     = 6'b00_1000;
localparam WAIT   = 6'b01_0000;
localparam R2     = 6'b10_0000;

reg [5:0] curr_state;
reg [5:0] next_state;

wire m_data_last_r;
reg  s_data_ready_r;

reg [7:0]   s_channel_num;
reg [7:0]   s_channel_cnt;

wire              wen_0  ;
wire              wen_1  ;
reg  [DP_W - 1:0] waddr_0;
reg  [DP_W - 1:0] waddr_1;
wire [127:0]      wdata_0;
wire [127:0]      wdata_1;

wire              ren    ;
wire              ren_0  ;
reg  [DP_W - 1:0] raddr_0;
wire              ren_1  ;
reg  [DP_W - 1:0] raddr_1;
reg  [127:0]      rdata_0;
reg  [127:0]      rdata_1;

reg          ren_ff;
reg          r_last;

wire [128:0] pipe_s_data ;
wire         pipe_s_valid;
wire         pipe_s_ready;
wire         pipe_s_fire ;
wire [128:0] pipe_m_data ;
wire         pipe_m_valid;
wire         pipe_m_ready;

reg [8:0] w_r_cnt;
reg [8:0] w_r_cnt_temp;

reg r_ping;
reg r_ping_ff;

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
            if(s_data_valid & s_data_ready & s_data_last)begin
                next_state = WAIT_R;
            end
            else begin
                next_state = W;
            end
        end
        WAIT_R: begin
            if(m_req)begin
                next_state = R1;
            end
            else begin
                next_state = WAIT_R;
            end
        end
        R1: begin
            if(m_data_last_r & pipe_m_ready & pipe_m_valid)begin
                next_state = WAIT;
            end
            else begin
                next_state = R1;
            end
        end
        WAIT: begin
            next_state = R2;
        end
        R2: begin
            if(m_data_last & m_data_valid & m_data_ready)begin
                next_state = IDLE;
            end
            else begin
                next_state = R2;
            end
        end
        default: begin
            next_state = IDLE;
        end
    endcase
end

always @(posedge clk ) begin
    if(start)begin
        s_channel_num <= (channel_num >> 3'd4) - 8'd1;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_data_ready_r <= 1'b0;
    end
    else begin
        if((curr_state == IDLE) && (next_state == W))begin
            s_data_ready_r <= 1'b1;
        end
        else begin
            if((s_data_last & s_data_valid))begin
                s_data_ready_r <= 1'b0;
            end
        end
    end
end
assign s_data_ready = s_data_ready_r;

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

assign wen_0   = s_data_valid & s_data_ready;
assign wen_1   = s_data_valid & s_data_ready;
assign wdata_0 = s_data;
assign wdata_1 = s_data;

always @(posedge clk ) begin
    if(rst)begin
        w_r_cnt <= 9'd0;
    end
    else begin
        if(start)begin
            w_r_cnt <= 9'd0;
        end
        else begin
            if(wen_0)begin
                w_r_cnt <= w_r_cnt + 9'd1;
            end
            else if((curr_state == WAIT_R) && (next_state == R1))begin
                w_r_cnt <= {w_r_cnt[7:0], 1'b0};
            end
            else if((curr_state == WAIT) && (next_state == R2))begin
                w_r_cnt <= w_r_cnt_temp;
            end
            else if(ren)begin
                w_r_cnt <= w_r_cnt - 9'd1;
            end
        end
    end
end

always @(posedge clk ) begin
    if((curr_state == WAIT_R) && (next_state == R1))begin
        w_r_cnt_temp <= {w_r_cnt[7:0], 1'b0};
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_channel_cnt <= 8'd0;
    end
    else begin
        if((curr_state == R1) || (curr_state == R2))begin
            if(ren)begin
                if(s_channel_cnt == s_channel_num)begin
                    s_channel_cnt <= 8'd0;
                end
                else begin
                    s_channel_cnt <= s_channel_cnt + 8'd1;
                end
            end
        end
        else begin
            s_channel_cnt <= 8'd0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_ping <= 1'b0;
    end
    else begin
        if((curr_state == R1) || (curr_state == R2))begin
            if((ren == 1'b1) && (s_channel_cnt == s_channel_num))begin
                r_ping <= !r_ping;
            end
        end
        else begin
            r_ping <= 1'b0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_ping_ff <= 1'b0;
    end
    else begin
        if(start)begin
            r_ping_ff <= 1'b0;
        end
        if(pipe_s_ready)begin
            r_ping_ff <= r_ping;
        end
    end
end

assign ren   = (w_r_cnt > 8'd0) && ((curr_state == R1) || (curr_state == R2)) && pipe_s_ready;
assign ren_0 = ren & (~r_ping);
assign ren_1 = ren & r_ping;

always @(posedge clk ) begin
    if(rst)begin
        raddr_0 <= {DP_W{1'b0}};
    end
    else begin
        if((curr_state == R1) || (curr_state == R2))begin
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
        if((curr_state == R1) || (curr_state == R2))begin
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
        ren_ff <= 1'b0;
        r_last <= 1'b0;
    end
    else begin
        if((w_r_cnt == 8'b1) && (ren == 1'b1))begin
            r_last <= 1'b1;
        end
        if(r_last && pipe_s_ready)begin
            r_last <= 1'b0;
        end
        if(pipe_s_ready)begin
            ren_ff <= ren;
        end
    end
end

assign pipe_s_valid = ren_ff;
assign pipe_s_fire = pipe_s_ready & pipe_s_valid;
assign pipe_s_data = {r_last, ({128{~r_ping_ff}} & rdata_0) | ({128{r_ping_ff}} & rdata_1)};

assign m_data        = pipe_m_data[127:0];
assign m_data_valid  = pipe_m_valid;
assign m_data_last   = pipe_m_data[128] & m_data_valid & (curr_state == R2);
assign pipe_m_ready  = m_data_ready;
assign m_data_last_r = pipe_m_data[128] & m_data_valid;

always @(posedge clk ) begin
    if(wen_0)begin
        mem_0[waddr_0] <= wdata_0;
    end
end

always @(posedge clk ) begin
    if(wen_1)begin
        mem_1[waddr_1] <= wdata_1;
    end
end

always @(posedge clk ) begin
    if(ren_0)begin
        rdata_0 <= mem_0[raddr_0];
    end
end

always @(posedge clk ) begin
    if(ren_1)begin
        rdata_1 <= mem_1[raddr_1];
    end
end

stream_pipe #(
  .DATA_WIDTH 	(129)	
) stream_pipe_inst (
  .dataIn_valid    (pipe_s_valid),
  .dataIn_ready    (pipe_s_ready),
  .dataIn_payload  (pipe_s_data ),
  .dataOut_valid   (pipe_m_valid),
  .dataOut_ready   (pipe_m_ready),
  .dataOut_payload (pipe_m_data ),
  .clk             (clk),
  .reset           (rst)
);
    
endmodule