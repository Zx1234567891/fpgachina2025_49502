module sppf_in_buf_ctrl (
    input          clk                ,
    input          rst                ,

    input          start              ,
    input  [31:0]  addr               ,
    input  [11:0]  col_num            , // col_num = col * channel
    input  [4:0]   row_num            ,

    input  [127:0] s_data             ,
    input          s_data_valid       ,
    input          s_data_last        ,
    output         s_data_ready       ,

    output [127:0] m_data             ,
    output         m_data_valid       ,
    output         m_data_last        ,
    input          m_data_req         , 

    output [127:0] ping_s_data        ,
    output         ping_s_data_valid  ,
    output         ping_s_data_last   ,
    input          ping_s_data_ready  ,

    input  [127:0] ping_m_data        ,
    input          ping_m_data_valid  ,
    input          ping_m_data_last   ,
    output         ping_m_data_req    , 

    output [127:0] pang_s_data        ,
    output         pang_s_data_valid  ,
    output         pang_s_data_last   ,
    input          pang_s_data_ready  ,

    input  [127:0] pang_m_data        ,
    input          pang_m_data_valid  ,
    input          pang_m_data_last   ,
    output         pang_m_data_req    ,

    output [31:0]  m_cmd_addr         ,
    output [31:0]  m_cmd_len          ,
    output         m_cmd_valid        ,
    input          m_cmd_ready              
);

localparam IDLE = 4'b0001;
localparam ADDR = 4'b0010;
localparam DATA = 4'b0100;
localparam WAIT = 4'b1000;

reg [3:0] curr_state;
reg [3:0] next_state;

reg [4:0] s_row_num;
reg [4:0] row_cnt  ;

reg [31:0]  m_cmd_addr_r ; 
reg [31:0]  m_cmd_len_r  ;  
reg         m_cmd_valid_r;

reg w_ping;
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
            if(s_data_last & s_data_valid)begin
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
        s_row_num <= 5'd0;
    end
    else begin
        if(start)begin
            s_row_num <= row_num;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        row_cnt <= 5'd0;
    end
    else begin
        if((curr_state == DATA) && (next_state == WAIT))begin
            row_cnt <= row_cnt + 5'd1;
        end
        else begin
            if(curr_state == IDLE)begin
                row_cnt <= 5'd0;
            end
        end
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
            if((m_cmd_valid == 1'b1) && (m_cmd_ready == 1'b1))begin
                m_cmd_valid_r <= 1'b0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(start)begin
        m_cmd_addr_r <= addr;
    end
    else begin
        if((m_cmd_valid == 1'b1) && (m_cmd_ready == 1'b1))begin
            m_cmd_addr_r <= m_cmd_addr_r + m_cmd_len;
        end
    end
end

always @(posedge clk ) begin
    if(start)begin
        m_cmd_len_r <= col_num;
    end
end

assign m_cmd_addr  = m_cmd_addr_r ;
assign m_cmd_len   = m_cmd_len_r  ;
assign m_cmd_valid = m_cmd_valid_r;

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

assign ping_s_data       = s_data;
assign ping_s_data_valid = w_ping == 1'b0 ? s_data_valid :   1'd0;
assign ping_s_data_last  = w_ping == 1'b0 ? s_data_last  :   1'd0;

assign pang_s_data       = s_data;
assign pang_s_data_valid = w_ping == 1'b1 ? s_data_valid :   1'd0;
assign pang_s_data_last  = w_ping == 1'b1 ? s_data_last  :   1'd0;

assign s_data_ready = w_ping == 1'b0 ? ping_s_data_ready : pang_s_data_ready;

assign m_data       = r_ping == 1'b0 ? ping_m_data       : pang_m_data    ; 
assign m_data_valid = r_ping == 1'b0 ? ping_m_data_valid : pang_m_data_valid; 
assign m_data_last  = r_ping == 1'b0 ? ping_m_data_last  : pang_m_data_last ; 

assign ping_m_data_req = r_ping == 1'b0 ? m_data_req : 1'b0;
assign pang_m_data_req = r_ping == 1'b1 ? m_data_req : 1'b0;
    
endmodule