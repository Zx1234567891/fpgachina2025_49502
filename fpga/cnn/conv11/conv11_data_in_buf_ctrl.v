module conv11_data_in_buf_ctrl (
    input          clk              ,
    input          rst              ,

    input          start            ,
    input  [31:0]  base_addr        ,
    input  [13:0]  col_num          , //col_num = col * channel
    input  [9:0]   row_num          ,

    input  [127:0] s_data           ,
    input          s_data_valid     ,
    input          s_data_last      ,
    output         s_data_ready     ,

    input          m_req            ,
    output [127:0] m_data           ,
    output         m_data_valid     ,
    output         m_data_last      ,

    output [127:0] ping_s_data      ,
    output         ping_s_data_valid,
    output         ping_s_data_last ,
    input          ping_s_data_ready,

    output         ping_m_req       ,
    input  [127:0] ping_m_data      ,
    input          ping_m_data_valid,
    input          ping_m_data_last ,

    output [127:0] pang_s_data      ,
    output         pang_s_data_valid,
    output         pang_s_data_last ,
    input          pang_s_data_ready,

    output         pang_m_req       ,
    input  [127:0] pang_m_data      ,
    input          pang_m_data_valid,
    input          pang_m_data_last ,

    output [31:0]  cmd_addr         ,
    output [31:0]  cmd_len          ,
    output         cmd_valid        ,
    input          cmd_ready          
);

localparam IDLE  = 4'b0001;
localparam WADDR = 4'b0010;
localparam WDATA = 4'b0100;
localparam WAIT  = 4'b1000;

(* mark_debug = "true" *)reg [3:0] curr_state;
reg [3:0] next_state;

reg [31:0] data_addr;
reg        cmd_valid_r;

(* mark_debug = "true" *)reg w_ping;
(* mark_debug = "true" *)reg r_ping;

(* mark_debug = "true" *)reg [9:0] row_cnt;
reg       pe_last;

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
                next_state = WADDR;
            end
            else begin
                next_state = IDLE;
            end
        end 
        WADDR: begin
            if(cmd_ready & cmd_valid)begin
                next_state = WDATA;
            end
            else begin
                next_state = WADDR;
            end
        end
        WDATA: begin
            if(s_data_last & s_data_valid)begin
                next_state = WAIT;
            end
            else begin
                next_state = WDATA;
            end
        end
        WAIT: begin
            if(row_cnt == row_num)begin
                next_state = IDLE;
            end
            else begin
                next_state = WADDR;
            end
        end
        default: begin
            next_state = IDLE;
        end
    endcase
end

always @(posedge clk ) begin
    if(start)begin
        data_addr <= base_addr;
    end
    else begin
        if(cmd_valid & cmd_ready)begin
            data_addr <= data_addr + col_num;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        cmd_valid_r <= 1'b0;
    end
    else begin
        if((curr_state != WADDR) && (next_state == WADDR))begin
            cmd_valid_r <= 1'b1;
        end
        else begin
            if(cmd_valid & cmd_ready)begin
                cmd_valid_r <= 1'b0;
            end
        end
    end
end

assign cmd_valid = cmd_valid_r;
assign cmd_addr  = data_addr  ;
assign cmd_len   = col_num    ;

always @(posedge clk ) begin
    if(rst)begin
        w_ping <= 1'b0;
    end
    else begin
        if(s_data_last & s_data_valid)begin
            w_ping <= !w_ping;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_ping <= 1'b0;
    end
    else begin
        if(m_data_last)begin
            r_ping <= !r_ping;
        end
    end
end

assign ping_s_data       = s_data;
assign ping_s_data_valid = w_ping == 1'b0 ? s_data_valid :   1'b0;
assign ping_s_data_last  = w_ping == 1'b0 ? s_data_last  :   1'b0;

assign pang_s_data       = s_data;
assign pang_s_data_valid = w_ping == 1'b1 ? s_data_valid :   1'b0;
assign pang_s_data_last  = w_ping == 1'b1 ? s_data_last  :   1'b0;

assign s_data_ready = w_ping == 1'b0 ? ping_s_data_ready : pang_s_data_ready;

assign ping_m_req = r_ping == 1'b0 ? m_req : 1'b0;
assign pang_m_req = r_ping == 1'b1 ? m_req : 1'b0;

assign m_data_valid = r_ping == 1'b0 ? ping_m_data_valid : pang_m_data_valid;
assign m_data_last  = r_ping == 1'b0 ? ping_m_data_last  : pang_m_data_last ;
assign m_data       = r_ping == 1'b0 ? ping_m_data       : pang_m_data      ;

always @(posedge clk ) begin
    if(rst)begin
        row_cnt <= 10'd0;
    end
    else begin
        if((curr_state == WDATA) && (next_state == WAIT))begin
            row_cnt <= row_cnt + 10'd1;
        end
        else begin
            if(curr_state == IDLE)begin
                row_cnt <= 10'd0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        pe_last <= 1'b0;
    end
    else begin
        if(row_cnt == row_num)begin
            pe_last <= 1'b1;
        end
        else begin
            pe_last <= 1'b0;
        end
    end
end

endmodule