module sppf_out_buf (
    input          clk           ,
    input          rst           ,

    input          start         ,
    input  [3:0]   calc_cout_num ,

    input  [127:0] s_data        ,
    input          s_data_valid  ,
    input          s_data_last   ,
    output         s_data_req    ,

    output [127:0] m_data        ,
    output         m_data_valid  ,
    output         m_data_last   ,
    input          m_data_ready  ,

    output         r_data_ready   
);

localparam DW = 128;
localparam DP = 160;
localparam DP_W = $clog2(DP);

localparam WAIT   = 4'b0001;
localparam W      = 4'b0010;
localparam W_WAIT = 4'b0100;
localparam R      = 4'b1000;

reg [3:0] curr_state;
reg [3:0] next_state;

reg [3:0] s_calc_cout_num;
reg [3:0] calc_cout_cnt;

reg [127:0]  mem [DP - 1:0];
reg [7:0]    waddr;
reg [7:0]    raddr;
wire         wen  ;
wire         ren  ;
reg  [127:0] rdata;
wire [127:0] wdata;
reg          ren_ff;
reg          r_last;

reg [7:0]  w_r_cnt;

wire [128:0] pipe_s_data ;
wire         pipe_s_valid;
wire         pipe_s_ready;
wire         pipe_s_fire ;
wire [128:0] pipe_m_data ;
wire         pipe_m_valid;
wire         pipe_m_ready;

reg s_data_req_r;

reg r_data_ready_r;

always @(posedge clk ) begin
    if(rst)begin
        s_calc_cout_num <= 4'd0;
    end
    else begin
        if(start)begin
            s_calc_cout_num <= calc_cout_num;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        curr_state <= WAIT;
    end
    else begin
        curr_state <= next_state;
    end
end

always @(*) begin
    case (curr_state)
        WAIT: begin
            if(s_data_valid)begin
                next_state = W;
            end
            else begin
                next_state = WAIT;
            end
        end 
        W: begin
            if(s_data_last)begin
                next_state = W_WAIT;
            end
            else begin
                next_state = W;
            end
        end
        W_WAIT: begin
            if(calc_cout_cnt == s_calc_cout_num)begin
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
            next_state = WAIT;
        end
    endcase
end

always @(posedge clk ) begin
    if(rst)begin
        calc_cout_cnt <= 8'd0;
    end
    else begin
        if(curr_state == R)begin
            calc_cout_cnt <= 8'd0;
        end
        else begin
            if(s_data_last)begin
                calc_cout_cnt <= calc_cout_cnt + 8'd1;
            end
        end 
    end
end

assign wen = s_data_valid;
assign wdata = s_data    ;

always @(posedge clk ) begin
    if(rst)begin
        waddr <= 10'd0;
    end
    else begin
        if(curr_state == R)begin
            waddr <= 10'd0;
        end
        else begin
            if(wen)begin
                waddr <= waddr + calc_cout_num;
            end
            else begin
                if(curr_state == W_WAIT)begin
                    waddr <= calc_cout_cnt;
                end   
            end
        end
    end
end

always @(posedge clk ) begin
    if(wen)begin
        mem[waddr] <= wdata;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        w_r_cnt <= 8'd0;
    end
    else begin
        if(start)begin
            w_r_cnt <= 8'd0;
        end
        else begin
            if(wen)begin
                w_r_cnt <= w_r_cnt + 8'd1;
            end
            else if(ren)begin
                w_r_cnt <= w_r_cnt - 8'd1;
            end
        end
    end
end

assign ren = (w_r_cnt > 8'd0) && (curr_state == R) && pipe_s_ready;
always @(posedge clk ) begin
    if(rst)begin
        raddr <= 8'd0;
    end
    else begin
        if(curr_state == R)begin
            if(ren)begin
                raddr <= raddr + 1'b1;
            end
        end
        else begin
            raddr <= 8'd0;
        end
    end
end

always @(posedge clk ) begin
    if(ren)begin
        rdata <= mem[raddr];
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
assign pipe_s_data = {r_last, rdata};

assign m_data       = pipe_m_data[127:0];
assign m_data_valid = pipe_m_valid;
assign m_data_last  = pipe_m_data[128] & m_data_valid;
assign pipe_m_ready = m_data_ready;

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

always @(posedge clk ) begin
    if(rst)begin
        s_data_req_r <= 1'b0;
    end
    else begin
        if(curr_state == WAIT)begin
            s_data_req_r <= 1'b1;
        end
        else begin
            s_data_req_r <= 1'b0;
        end
    end
end

assign s_data_req = s_data_req_r;

always @(posedge clk ) begin
    if(rst)begin
        r_data_ready_r <= 1'b0;
    end
    else begin
        if((curr_state == W_WAIT) && (next_state == R))begin
            r_data_ready_r <= 1'b1;
        end
        else begin
            if(m_data_valid & m_data_ready)begin
                r_data_ready_r <= 1'b0;
            end
        end
    end
end

assign r_data_ready = r_data_ready_r;
    
endmodule