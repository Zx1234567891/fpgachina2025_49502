module conv11_data_out_buf (
    input          clk          ,
    input          rst          ,

    input          start        ,
    input  [6:0]   calc_cout_num,

    input  [7:0]   s_data_0     ,
    input  [7:0]   s_data_1     ,
    input  [7:0]   s_data_2     ,
    input  [7:0]   s_data_3     ,
    input  [7:0]   s_data_4     ,
    input  [7:0]   s_data_5     ,
    input  [7:0]   s_data_6     ,
    input  [7:0]   s_data_7     ,
    input  [7:0]   s_data_8     ,
    input  [7:0]   s_data_9     ,
    input  [7:0]   s_data_10    ,
    input  [7:0]   s_data_11    ,
    input  [7:0]   s_data_12    ,
    input  [7:0]   s_data_13    ,
    input  [7:0]   s_data_14    ,
    input  [7:0]   s_data_15    ,
    input          s_data_valid ,
    input          s_data_last  ,
    output         s_data_ready ,

    output [127:0] m_data       ,
    output         m_data_valid ,
    output         m_data_last  ,
    input          m_data_ready ,

    output         r_data_ready   
);

localparam WRITE = 3'b001;
localparam W_WAIT= 3'b010;
localparam READ  = 3'b100;

(* mark_debug = "true" *)reg [2:0] curr_state;
reg [2:0] next_state;

reg [6:0] s_calc_cout_num;
(* mark_debug = "true" *)reg [6:0] calc_cout_cnt;

reg [127:0]  mem [399:0];
reg [8:0]    waddr;
reg [8:0]    raddr;
wire         wen  ;
wire         ren  ;
reg  [127:0] rdata;
wire [127:0] wdata;
reg          ren_ff;
reg          r_last;
(* mark_debug = "true" *)reg [8:0]  w_r_cnt;

wire [128:0] pipe_s_data ;
wire         pipe_s_valid;
wire         pipe_s_ready;
wire         pipe_s_fire ;
wire [128:0] pipe_m_data ;
wire         pipe_m_valid;
wire         pipe_m_ready;

reg s_data_ready_r;

reg r_data_ready_r;

always @(posedge clk ) begin
    if(rst)begin
        s_calc_cout_num <= 7'd0;
    end
    else begin
        if(start)begin
            s_calc_cout_num <= calc_cout_num;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        curr_state <= WRITE;
    end
    else begin
        curr_state <= next_state;
    end
end

always @(*) begin
    case (curr_state)
        WRITE: begin
            if(s_data_last)begin
                next_state = W_WAIT;
            end
            else begin
                next_state = WRITE;
            end
        end
        W_WAIT: begin
            if(calc_cout_cnt == s_calc_cout_num)begin
                next_state = READ;
            end
            else begin
                next_state = WRITE;
            end
        end
        READ: begin
            if((w_r_cnt == 9'd1) && (pipe_s_fire == 1'b1))begin
                next_state = WRITE;
            end
            else begin
                next_state = READ;
            end
        end
        default: begin
            next_state = WRITE;
        end
    endcase
end

always @(posedge clk ) begin
    if(rst)begin
        calc_cout_cnt <= 7'd0;
    end
    else begin
        if(curr_state == READ)begin
            calc_cout_cnt <= 7'd0;
        end
        else begin
            if(s_data_last)begin
                calc_cout_cnt <= calc_cout_cnt + 7'd1;
            end
        end 
    end
end

assign wen = s_data_valid;
assign wdata = {s_data_15, s_data_14, s_data_13, s_data_12, s_data_11, s_data_10, s_data_9, s_data_8, s_data_7, s_data_6, s_data_5, s_data_4, s_data_3, s_data_2, s_data_1, s_data_0};
    
always @(posedge clk ) begin
    if(rst)begin
        waddr <= 9'd0;
    end
    else begin
        if(curr_state == READ)begin
            waddr <= 9'd0;
        end
        else begin
            if(curr_state == WRITE)begin
                if(wen)begin
                    waddr <= waddr + calc_cout_num;
                end
            end
            else begin
                waddr <= calc_cout_cnt;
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
        w_r_cnt <= 9'd0;
    end
    else begin
        if(start)begin
            w_r_cnt <= 9'd0;
        end
        else begin
            if(wen)begin
                w_r_cnt <= w_r_cnt + 9'd1;
            end
            else if(ren)begin
                w_r_cnt <= w_r_cnt - 9'd1;
            end
        end
    end
end

assign ren = (w_r_cnt > 10'd0) && (curr_state == READ) && pipe_s_ready;
always @(posedge clk ) begin
    if(rst)begin
        raddr <= 9'd0;
    end
    else begin
        if(curr_state == READ)begin
            if(ren)begin
                raddr <= raddr + 1'b1;
            end
        end
        else begin
            raddr <= 9'd0;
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
        if((w_r_cnt == 10'b1) && (ren == 1'b1))begin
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
        s_data_ready_r <= 1'b1;
    end
    else begin
        if((curr_state == READ) && (next_state == WRITE))begin
            s_data_ready_r <= 1'b1;
        end
        else begin
            if(s_data_valid)begin
                s_data_ready_r <= 1'b0;
            end  
        end
    end
end

assign s_data_ready = s_data_ready_r;

always @(posedge clk ) begin
    if(rst)begin
        r_data_ready_r <= 1'b0;
    end
    else begin
        if((curr_state == W_WAIT) && (next_state == READ))begin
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