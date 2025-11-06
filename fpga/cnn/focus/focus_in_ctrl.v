module focus_in_ctrl (
    input          clk              ,
    input          rst              ,
    input          start            ,
    (* mark_debug = "true" *)input  [9:0]   row_num          ,
    (* mark_debug = "true" *)input  [11:0]  len              ,
    (* mark_debug = "true" *)input  [31:0]  addr             ,

    input  [127:0] s_data           ,
    (* mark_debug = "true" *)input          s_data_valid     ,
    (* mark_debug = "true" *)input          s_data_last      ,
    (* mark_debug = "true" *)output         s_data_ready     ,

    output [127:0] ping_s_data      ,
    output         ping_s_data_valid,
    output         ping_s_data_last ,
    input          ping_s_data_ready,

    output [127:0] pang_s_data      ,
    output         pang_s_data_valid,
    output         pang_s_data_last ,
    input          pang_s_data_ready,

    output [31:0]  m_cmd_addr       ,
    output [31:0]  m_cmd_len        ,
    output         m_cmd_valid      ,
    input          m_cmd_ready       
);

localparam IDLE = 4'b0001;
localparam ADDR = 4'b0010;
localparam DATA = 4'b0100;
localparam WAIT = 4'b1000;

(* mark_debug = "true" *)reg [3:0] curr_state;
reg [3:0] next_state;

(* mark_debug = "true" *)reg [9:0] s_row_num;
(* mark_debug = "true" *)reg [9:0] s_row_cnt;

(* mark_debug = "true" *)reg [31:0] m_cmd_addr_r ; 
(* mark_debug = "true" *)reg [31:0] m_cmd_len_r  ;  
(* mark_debug = "true" *)reg        m_cmd_valid_r;

(* mark_debug = "true" *)reg w_ping;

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
            if(m_cmd_valid & m_cmd_ready)begin
                next_state = DATA;
            end
            else begin
                next_state = ADDR;
            end
        end
        DATA: begin
            if(s_data_valid & s_data_last & s_data_ready)begin
                next_state = WAIT;
            end
            else begin
                next_state = DATA;
            end
        end
        WAIT: begin
            if(s_row_num == s_row_cnt)begin
                next_state = IDLE;
            end
            else begin
                next_state = ADDR;
            end
        end
        default: begin
            next_state = IDLE;
        end 
    endcase
end

always @(posedge clk ) begin
    if(start)begin
        m_cmd_addr_r <= addr;
    end
    else begin
        if(m_cmd_valid & m_cmd_ready)begin
            m_cmd_addr_r <= m_cmd_addr_r + m_cmd_len_r;
        end
    end
end

always @(posedge clk ) begin
    if(start)begin
        m_cmd_len_r <= len;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        m_cmd_valid_r <= 1'b0;
    end
    else begin
        if((curr_state != ADDR) && (next_state == ADDR))begin
            m_cmd_valid_r <= 1'b1;
        end
        else begin
            if(m_cmd_valid_r & m_cmd_ready)begin
                m_cmd_valid_r <= 1'b0;
            end
        end
    end
end

assign m_cmd_addr  = m_cmd_addr_r ;
assign m_cmd_len   = m_cmd_len_r  ;
assign m_cmd_valid = m_cmd_valid_r;

always @(posedge clk ) begin
    if(start)begin
        s_row_num <= row_num;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_row_cnt <= 10'd0;
    end
    else begin
        if((curr_state == DATA) && (next_state == WAIT))begin
            s_row_cnt <= s_row_cnt + 10'd1;
        end
        else begin
            if(curr_state == IDLE)begin
                s_row_cnt <= 10'd0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        w_ping <= 1'b0;
    end
    else begin
        if(start)begin
            w_ping <= 1'b0;
        end
        else begin
            if(s_data_valid & s_data_last & s_data_ready & s_row_cnt[0])begin
                w_ping <= !w_ping;
            end
        end
    end
end

assign ping_s_data       = s_data;
assign ping_s_data_valid = w_ping == 1'b0 ? s_data_valid && (curr_state == DATA) :   1'd0;
assign ping_s_data_last  = w_ping == 1'b0 ? s_data_last  :   1'd0;

assign pang_s_data       = s_data;
assign pang_s_data_valid = w_ping == 1'b1 ? s_data_valid && (curr_state == DATA) :   1'd0;
assign pang_s_data_last  = w_ping == 1'b1 ? s_data_last  :   1'd0;

assign s_data_ready = w_ping == 1'b0 ? ping_s_data_ready && (curr_state == DATA) : pang_s_data_ready && (curr_state == DATA);
    
endmodule