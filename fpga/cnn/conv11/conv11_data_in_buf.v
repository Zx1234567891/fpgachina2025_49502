module conv11_data_in_buf (
    input          clk         ,
    input          rst         ,

    input  [9:0]   col_num     , //col_num = col * channel / 16

    input  [127:0] s_data      ,
    (* mark_debug = "true" *)input          s_data_valid,
    (* mark_debug = "true" *)input          s_data_last ,
    (* mark_debug = "true" *)output         s_data_ready,

    (* mark_debug = "true" *)input          m_req       ,
    output [127:0] m_data      ,
    (* mark_debug = "true" *)output         m_data_valid,
    (* mark_debug = "true" *)output         m_data_last  
);

localparam DW = 128;
localparam DP = 640;
localparam DP_W = $clog2(DP);

localparam W = 4'b0001;
localparam S = 4'b0010;
localparam R = 4'b0100;
localparam L = 4'b1000;

(* mark_debug = "true" *)reg [3:0] curr_state;
reg [3:0] next_state;

wire [DW - 1:0]   wdata;
(* mark_debug = "true" *)wire              wen  ;
(* mark_debug = "true" *)reg  [DP_W - 1:0] waddr;
(* mark_debug = "true" *)wire              ren  ;
(* mark_debug = "true" *)reg  [DP_W - 1:0] raddr;
wire [DW - 1:0]   rdata;

reg ren_ff ;
reg ren_2ff;

reg r_last    ;
reg r_last_ff ;
reg r_last_2ff;

always @(posedge clk ) begin
    if(rst)begin
        curr_state <= W;
    end
    else begin
        curr_state <= next_state;
    end
end

always @(*) begin
    case (curr_state)
        W: begin
            if(s_data_last & s_data_valid & s_data_ready)begin
                next_state = S;
            end
            else begin
                next_state = W;
            end
        end
        S: begin
            if(m_req)begin
                next_state = R;
            end
            else begin
                next_state = S;
            end
        end 
        R: begin
            if(r_last)begin
                next_state = L;
            end
            else begin
                next_state = R;
            end
        end
        L: begin
            if(m_data_last)begin
                next_state = W;
            end
            else begin
                next_state = L;
            end
        end
        default: begin
            next_state = W;
        end
    endcase
end


assign wen = s_data_valid & s_data_ready;
assign wdata = s_data;
always @(posedge clk ) begin
    if(rst)begin
        waddr <= {DP_W{1'b0}};
    end
    else begin
        if(curr_state == W)begin
            if(wen)begin
                waddr <= waddr + 1'b1;
            end
        end
        else begin
            waddr <= {DP_W{1'b0}};
        end
    end
end

assign s_data_ready = (curr_state == W);

assign ren = (curr_state == R);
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
        r_last <= 1'b0;
    end
    else begin
        if(raddr == col_num - 10'd2)begin
            r_last <= 1'b1;
        end
        else begin
            r_last <= 1'b0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        ren_ff  <= 1'b0;
        ren_2ff <= 1'b0;
    end
    else begin
        ren_ff  <= ren;
        ren_2ff <= ren_ff;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_last_ff  <= 1'b0;
        r_last_2ff <= 1'b0;
    end
    else begin
        r_last_ff  <= r_last   ;
        r_last_2ff <= r_last_ff;
    end
end

assign m_data       = rdata     ;
assign m_data_valid = ren_2ff   ;
assign m_data_last  = r_last_2ff;

spram #(
    .DP       (640),
    .DW       (128) 
) spram_inst (
    .clk      (clk  ),
    .wdata    (wdata),
    .wen      (wen  ),
    .waddr    (waddr),
    .ren      (ren  ),
    .raddr    (raddr),
    .rdata    (rdata)
);


endmodule