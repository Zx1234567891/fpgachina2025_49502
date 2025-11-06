module sppf_in_buf (
    input          clk           ,
    input          rst           ,
    
    input          start         ,
    input  [7:0]   col_num       , // col_num = col * channel
 
    input  [127:0] s_data        ,
    input          s_data_valid  ,
    input          s_data_last   ,
    output         s_data_ready  ,

    output [127:0] m_data        ,
    output         m_data_valid  ,
    output         m_data_last   ,
    input          m_data_req      
);

localparam DW = 128;
localparam DP = 160;
localparam DP_W = $clog2(DP);

localparam IDLE   = 4'b0001;
localparam W      = 4'b0010;
localparam WAIT_R = 4'b0100;
localparam R      = 4'b1000;

reg [3:0] curr_state;
reg [3:0] next_state;

reg s_data_ready_r;

reg [7:0]  s_col_num;

wire              wen    ;
reg  [DP_W - 1:0] waddr  ;
wire [127:0]      wdata  ;
reg               ren    ;
reg  [DP_W - 1:0] raddr  ;
wire [127:0]      rdata  ;

reg ren_ff ;
reg ren_2ff;

reg last   ;
reg last_ff;

reg s_data_end_r;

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
            if(s_data_last & s_data_valid)begin
                next_state = WAIT_R;
            end
            else begin
                next_state = W;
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
        s_col_num <= 8'd0;
    end
    else begin
        if(start)begin
            s_col_num <= col_num - 8'd1;
        end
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
            if(s_data_last & s_data_valid == 1'b1)begin
                s_data_ready_r <= 1'b0;
            end
        end
    end
end

assign s_data_ready = s_data_ready_r;

always @(posedge clk ) begin
    if(rst)begin
        waddr <= {DP_W{1'b0}};
    end
    else begin
        if(curr_state == IDLE)begin
            waddr <= {DP_W{1'b0}};
        end
        else begin
            if(wen == 1'b1)begin
                waddr <= waddr + 1'b1;
            end
        end
    end
end

assign wen   = s_data_ready & s_data_valid;
assign wdata = s_data;

always @(posedge clk ) begin
    if(rst)begin
        ren <= 1'b0;
    end
    else begin
        if((curr_state == WAIT_R) && (next_state == R))begin
            ren <= 1'b1;
        end
        else begin
            if(raddr == s_col_num)begin
                ren <= 1'b0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        raddr <= {DP_W{1'b0}};
    end
    else begin
        if(ren)begin
            raddr <= raddr + 1'b1;
        end
        else begin
            raddr <= {DP_W{1'b0}};
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        ren_2ff <= 1'b0;
        ren_ff  <= 1'b0;
        last    <= 1'b0;
        last_ff <= 1'b0;
    end
    else begin
        ren_ff  <= ren   ;
        ren_2ff <= ren_ff;

        last    <= ren & (raddr == s_col_num);
        last_ff <= last  ;
    end
end

assign m_data       = rdata  ;
assign m_data_valid = ren_2ff;
assign m_data_last  = last_ff;

spram #(
    .DP       (DP   ),
    .DW       (DW   ) 
) spram_inst (
    .clk      (clk  ),
    .wdata    (wdata  ),
    .wen      (wen    ),
    .waddr    (waddr  ),
    .ren      (ren    ),
    .raddr    (raddr  ),
    .rdata    (rdata  )
);


endmodule