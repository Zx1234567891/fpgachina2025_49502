module add_in_buf_ctrl (
    input          clk                ,
    input          rst                ,

    input          start              ,
    input  [31:0]  addr_0             ,
    input  [31:0]  addr_1             ,
    input  [11:0]  col_num            , // col_num = col * channel
    input  [7:0]   row_num            ,

    input  [127:0] s_data_0           ,
    (* mark_debug = "true" *)input          s_data_0_valid     ,
    (* mark_debug = "true" *)input          s_data_0_last      ,
    (* mark_debug = "true" *)output         s_data_0_ready     ,

    input  [127:0] s_data_1           ,
    (* mark_debug = "true" *)input          s_data_1_valid     ,
    (* mark_debug = "true" *)input          s_data_1_last      ,
    (* mark_debug = "true" *)output         s_data_1_ready     ,

    output [127:0] m_data_0           ,
    output [127:0] m_data_1           ,
    output         m_data_valid       ,
    output         m_data_last        ,
    input          m_data_req         , 

    output [127:0] ping_s_data_0      ,
    output         ping_s_data_0_valid,
    output         ping_s_data_0_last ,
    input          ping_s_data_0_ready,

    output [127:0] ping_s_data_1      ,
    output         ping_s_data_1_valid,
    output         ping_s_data_1_last ,
    input          ping_s_data_1_ready,

    input          ping_s_data_end    ,

    input  [127:0] ping_m_data_0      ,
    input  [127:0] ping_m_data_1      ,
    input          ping_m_data_valid  ,
    input          ping_m_data_last   ,
    output         ping_m_data_req    , 

    output [127:0] pang_s_data_0      ,
    output         pang_s_data_0_valid,
    output         pang_s_data_0_last ,
    input          pang_s_data_0_ready,

    output [127:0] pang_s_data_1      ,
    output         pang_s_data_1_valid,
    output         pang_s_data_1_last ,
    input          pang_s_data_1_ready,

    input          pang_s_data_end    ,

    input  [127:0] pang_m_data_0      ,
    input  [127:0] pang_m_data_1      ,
    input          pang_m_data_valid  ,
    input          pang_m_data_last   ,
    output         pang_m_data_req    ,

    (* mark_debug = "true" *)output [31:0]  m_cmd_addr_0       ,
    (* mark_debug = "true" *)output [31:0]  m_cmd_len_0        ,
    (* mark_debug = "true" *)output         m_cmd_valid_0      ,
    (* mark_debug = "true" *)input          m_cmd_ready_0      ,   

    (* mark_debug = "true" *)output [31:0]  m_cmd_addr_1       ,
    (* mark_debug = "true" *)output [31:0]  m_cmd_len_1        ,
    (* mark_debug = "true" *)output         m_cmd_valid_1      ,
    (* mark_debug = "true" *)input          m_cmd_ready_1             
);

localparam IDLE = 4'b0001;
localparam ADDR = 4'b0010;
localparam DATA = 4'b0100;
localparam WAIT = 4'b1000;

(* mark_debug = "true" *)reg [3:0] curr_state;
reg [3:0] next_state;

reg cmd_0_fire;
reg cmd_1_fire;

reg [7:0] s_row_num;
(* mark_debug = "true" *)reg [7:0] row_cnt  ;

reg [31:0]  m_cmd_addr_0_r ; 
reg [31:0]  m_cmd_len_0_r  ;  
reg         m_cmd_valid_0_r;

reg [31:0]  m_cmd_addr_1_r ; 
reg [31:0]  m_cmd_len_1_r  ;  
reg         m_cmd_valid_1_r;

(* mark_debug = "true" *)reg w_ping;
(* mark_debug = "true" *)reg r_ping;

reg [127:0] t_m_data_0    ;
reg [127:0] t_m_data_1    ;
reg         t_m_data_valid;
reg         t_m_data_last ;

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
            if(cmd_0_fire & cmd_1_fire)begin
                next_state = DATA;
            end
            else begin
                next_state = ADDR;
            end
        end
        DATA: begin
            if(ping_s_data_end | pang_s_data_end)begin
                next_state = WAIT;
            end
            else begin
                next_state = DATA;
            end
        end
        WAIT: begin
            if(row_cnt == s_row_num)begin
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
    if(rst)begin
        s_row_num <= 8'd0;
    end
    else begin
        if(start)begin
            s_row_num <= row_num;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        row_cnt <= 8'd0;
    end
    else begin
        if((curr_state == DATA) && (next_state == WAIT))begin
            row_cnt <= row_cnt + 8'd1;
        end
        else begin
            if(curr_state == IDLE)begin
                row_cnt <= 8'd0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        m_cmd_valid_0_r <= 1'b0;
    end
    else begin
        if((curr_state != ADDR) && (next_state == ADDR))begin
            m_cmd_valid_0_r <= 1'b1;
        end
        else begin
            if((m_cmd_valid_0 == 1'b1) && (m_cmd_ready_0 == 1'b1))begin
                m_cmd_valid_0_r <= 1'b0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        m_cmd_valid_1_r <= 1'b0;
    end
    else begin
        if((curr_state != ADDR) && (next_state == ADDR))begin
            m_cmd_valid_1_r <= 1'b1;
        end
        else begin
            if((m_cmd_valid_1 == 1'b1) && (m_cmd_ready_1 == 1'b1))begin
                m_cmd_valid_1_r <= 1'b0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(start)begin
        m_cmd_addr_0_r <= addr_0;
    end
    else begin
        if((m_cmd_valid_0 == 1'b1) && (m_cmd_ready_0 == 1'b1))begin
            m_cmd_addr_0_r <= m_cmd_addr_0_r + m_cmd_len_0;
        end
    end
end

always @(posedge clk ) begin
    if(start)begin
        m_cmd_addr_1_r <= addr_1;
    end
    else begin
        if((m_cmd_valid_1 == 1'b1) && (m_cmd_ready_1 == 1'b1))begin
            m_cmd_addr_1_r <= m_cmd_addr_1_r + m_cmd_len_1;
        end
    end
end

always @(posedge clk ) begin
    if(start)begin
        m_cmd_len_0_r <= col_num;
        m_cmd_len_1_r <= col_num;
    end
end

assign m_cmd_addr_0  = m_cmd_addr_0_r ;
assign m_cmd_len_0   = m_cmd_len_0_r  ;
assign m_cmd_valid_0 = m_cmd_valid_0_r;

assign m_cmd_addr_1  = m_cmd_addr_1_r ;
assign m_cmd_len_1   = m_cmd_len_1_r  ;
assign m_cmd_valid_1 = m_cmd_valid_1_r;

always @(posedge clk ) begin
    if(rst)begin
        cmd_0_fire <= 1'b0;
    end
    else begin
        if(curr_state == ADDR)begin
            if((m_cmd_valid_0 == 1'b1) && (m_cmd_ready_0 == 1'b1))begin
                cmd_0_fire <= 1'b1;
            end
        end
        else begin
            cmd_0_fire <= 1'b0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        cmd_1_fire <= 1'b0;
    end
    else begin
        if(curr_state == ADDR)begin
            if((m_cmd_valid_1 == 1'b1) && (m_cmd_ready_1 == 1'b1))begin
                cmd_1_fire <= 1'b1;
            end
        end
        else begin
            cmd_1_fire <= 1'b0;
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
            if(curr_state == WAIT)begin
                w_ping <= !w_ping;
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
            if(m_data_last)begin
                r_ping <= !r_ping;
            end
        end
    end
end

assign ping_s_data_0       = s_data_0;
assign ping_s_data_0_valid = w_ping == 1'b0 ? s_data_0_valid :   1'd0;
assign ping_s_data_0_last  = w_ping == 1'b0 ? s_data_0_last  :   1'd0;

assign ping_s_data_1       = s_data_1;
assign ping_s_data_1_valid = w_ping == 1'b0 ? s_data_1_valid :   1'd0;
assign ping_s_data_1_last  = w_ping == 1'b0 ? s_data_1_last  :   1'd0;

assign pang_s_data_0       = s_data_0;
assign pang_s_data_0_valid = w_ping == 1'b1 ? s_data_0_valid :   1'd0;
assign pang_s_data_0_last  = w_ping == 1'b1 ? s_data_0_last  :   1'd0;

assign pang_s_data_1       = s_data_1;
assign pang_s_data_1_valid = w_ping == 1'b1 ? s_data_1_valid :   1'd0;
assign pang_s_data_1_last  = w_ping == 1'b1 ? s_data_1_last  :   1'd0;

assign s_data_0_ready = w_ping == 1'b0 ? ping_s_data_0_ready : pang_s_data_0_ready;
assign s_data_1_ready = w_ping == 1'b0 ? ping_s_data_1_ready : pang_s_data_1_ready;

assign m_data_0     = t_m_data_0    ; 
assign m_data_1     = t_m_data_1    ; 
assign m_data_valid = t_m_data_valid; 
assign m_data_last  = t_m_data_last ; 

assign ping_m_data_req = r_ping == 1'b0 ? m_data_req : 1'b0;
assign pang_m_data_req = r_ping == 1'b1 ? m_data_req : 1'b0;

always @(posedge clk ) begin
    t_m_data_0     <= r_ping == 1'b0 ? ping_m_data_0     : pang_m_data_0    ;
    t_m_data_1     <= r_ping == 1'b0 ? ping_m_data_1     : pang_m_data_1    ;
end

always @(posedge clk ) begin
    if(rst)begin
        t_m_data_valid <= 1'b0; 
        t_m_data_last  <= 1'b0; 
    end
    else begin
        t_m_data_valid <= r_ping == 1'b0 ? ping_m_data_valid : pang_m_data_valid; 
        t_m_data_last  <= r_ping == 1'b0 ? ping_m_data_last  : pang_m_data_last ; 
    end
end
    
endmodule