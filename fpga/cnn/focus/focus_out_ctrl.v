module focus_out_ctrl (
    input          clk              ,
    input          rst              ,
    input          start            ,
    input  [8:0]   row_num          ,
    input  [11:0]  len              ,
    input  [31:0]  addr             ,

    output [127:0] m_data           ,
    (* mark_debug = "true" *)output         m_data_valid     ,
    (* mark_debug = "true" *)output         m_data_last      ,
    (* mark_debug = "true" *)input          m_data_ready     ,

    input  [127:0] ping_m_data      ,
    input          ping_m_data_valid,
    input          ping_m_data_last ,
    output         ping_m_data_ready,

    input  [127:0] pang_m_data      ,
    input          pang_m_data_valid,
    input          pang_m_data_last ,
    output         pang_m_data_ready,

    output [31:0]  m_cmd_addr       ,
    output [31:0]  m_cmd_len        ,
    output         m_cmd_valid      ,
    input          m_cmd_ready      ,

    output         ping_m_req       ,
    output         pang_m_req       ,

    output         calc_end            
);

localparam IDLE = 4'b0001;
localparam ADDR = 4'b0010;
localparam DATA = 4'b0100;
localparam WAIT = 4'b1000;

(* mark_debug = "true" *)reg [3:0] curr_state;
reg [3:0] next_state;

(* mark_debug = "true" *)reg [8:0] s_row_num;
(* mark_debug = "true" *)reg [8:0] s_row_cnt;

(* mark_debug = "true" *)reg [31:0] m_cmd_addr_r ; 
(* mark_debug = "true" *)reg [31:0] m_cmd_len_r  ;  
(* mark_debug = "true" *)reg        m_cmd_valid_r;

(* mark_debug = "true" *)reg r_ping;
(* mark_debug = "true" *)reg m_req_r;

(* mark_debug = "true" *)reg calc_end_r;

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
            if(m_data_valid & m_data_last & m_data_ready)begin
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
        m_cmd_len_r <= {19'd0, len, 1'b0};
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
        s_row_cnt <= 9'd0;
    end
    else begin
        if((curr_state == DATA) && (next_state == WAIT))begin
            s_row_cnt <= s_row_cnt + 9'd1;
        end
        else begin
            if(curr_state == IDLE)begin
                s_row_cnt <= 9'd0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_ping <= 1'b0;
    end
    else begin
        if(start)begin
            r_ping <= 1'b0;
        end
        else begin
            if(m_data_valid & m_data_last & m_data_ready)begin
                r_ping <= !r_ping;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        m_req_r <= 1'b0;
    end
    else begin
        if((curr_state == ADDR) && (next_state == DATA))begin
            m_req_r <= 1'b1;
        end
        else begin
            if(m_data_valid)begin
                m_req_r <= 1'b0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        calc_end_r <= 1'b0;
    end
    else begin
        if((curr_state == WAIT) && (next_state == IDLE))begin
            calc_end_r <= 1'b1;
        end
        else begin
            calc_end_r <= 1'b0;
        end
    end
end

assign m_data       = r_ping == 1'b0 ? ping_m_data       : pang_m_data      ;
assign m_data_valid = r_ping == 1'b0 ? ping_m_data_valid && (curr_state == DATA) : pang_m_data_valid && (curr_state == DATA);
assign m_data_last  = r_ping == 1'b0 ? ping_m_data_last  : pang_m_data_last ;

assign ping_m_data_ready = r_ping == 1'b0 ? m_data_ready && (curr_state == DATA) : 1'b0;
assign pang_m_data_ready = r_ping == 1'b1 ? m_data_ready && (curr_state == DATA) : 1'b0;

assign ping_m_req = r_ping == 1'b0 ? m_req_r : 1'b0;
assign pang_m_req = r_ping == 1'b1 ? m_req_r : 1'b0;

assign calc_end = calc_end_r;
    
endmodule