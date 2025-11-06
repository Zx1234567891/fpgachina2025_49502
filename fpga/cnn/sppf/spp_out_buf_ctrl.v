module sppf_out_buf_ctrl (
    input          clk                ,
    input          rst                ,
    
    input          start              ,
    input  [11:0]  col_num            , // col_num = col * channel
    input  [4:0]   row_num            ,
    input  [3:0]   calc_cout_num      ,
    input  [31:0]  addr               ,

    input  [127:0] s_data             ,
    input          s_data_valid       ,
    input          s_data_last        ,
    output         s_data_req         ,

    output [127:0] m_data             ,
    output         m_data_valid       ,
    output         m_data_last        ,
    input          m_data_ready       ,

    output [31:0]  cmd_addr           ,
    output [31:0]  cmd_len            ,
    output         cmd_valid          ,
    input          cmd_ready          ,

    output [127:0] ping_s_data        ,
    output         ping_s_data_valid  ,
    output         ping_s_data_last   ,
    input          ping_s_data_req    ,

    input  [127:0] ping_m_data        ,
    input          ping_m_data_valid  ,
    input          ping_m_data_last   ,
    output         ping_m_data_ready  ,

    input          ping_r_data_ready  ,

    output [127:0] pang_s_data        ,
    output         pang_s_data_valid  ,
    output         pang_s_data_last   ,
    input          pang_s_data_req    ,

    input  [127:0] pang_m_data        ,
    input          pang_m_data_valid  ,
    input          pang_m_data_last   ,
    output         pang_m_data_ready  ,

    input          pang_r_data_ready  ,

    output         calc_end            
);

localparam IDLE  = 4'b0001;
localparam ADDR  = 4'b0010;
localparam WR    = 4'b0100;
localparam WAIT  = 4'b1000;

reg [3:0] curr_state;
reg [3:0] next_state;

reg [31:0] s_cmd_addr ;
reg [31:0] s_cmd_len  ;
reg        s_cmd_valid;

reg [4:0]  s_row_num      ;
reg [4:0]  s_row_cnt      ;
reg [3:0] s_calc_cout_num ;
reg [3:0] calc_cout_cnt   ;

reg w_ping;
reg r_ping;

reg s_calc_end;

reg s_data_valid_ff;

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
            if(cmd_valid & cmd_ready)begin
                next_state = WR;
            end
            else begin
                next_state = ADDR;
            end
        end
        WR: begin
            if(ping_r_data_ready | pang_r_data_ready)begin
                next_state = WAIT;
            end
            else begin
                next_state = WR;
            end
        end
        WAIT: begin
            if(m_data_valid & m_data_ready & m_data_last)begin
                if(s_row_cnt == s_row_num)begin
                    next_state = IDLE;
                end
                else begin
                    next_state = ADDR;
                end       
            end
            else begin
                next_state = WAIT;
            end
        end
        default: begin
            next_state = IDLE;
        end
    endcase
end

always @(posedge clk ) begin
    if(start)begin
        s_cmd_addr <= addr;
    end
    else begin
        if(cmd_valid & cmd_ready)begin
            s_cmd_addr <= s_cmd_addr + col_num;
        end
    end
end

always @(posedge clk ) begin
    if(start)begin
        s_cmd_len <= col_num;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_cmd_valid <= 1'b0;
    end
    else begin
        if((curr_state != ADDR) && (next_state == ADDR))begin
            s_cmd_valid <= 1'b1;
        end
        else begin
            if(cmd_valid & cmd_ready)begin
                s_cmd_valid <= 1'b0;
            end
        end
    end
end

assign cmd_addr  = s_cmd_addr ;
assign cmd_len   = s_cmd_len  ;
assign cmd_valid = s_cmd_valid;

always @(posedge clk ) begin
    if(start)begin
        s_row_num <= row_num - 5'd1     ;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_calc_cout_num <= 4'd0;
    end
    else begin
        if(start)begin
            s_calc_cout_num <= calc_cout_num - 4'd1;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        calc_cout_cnt <= 8'd0;
    end
    else begin
        if(start)begin
            calc_cout_cnt <= 8'd0;
        end
        else begin
            if(s_data_last)begin
                if(calc_cout_cnt == s_calc_cout_num)begin
                    calc_cout_cnt <= 8'd0;
                end
                else begin
                    calc_cout_cnt <= calc_cout_cnt + 8'd1;
                end 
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
            if((s_data_last == 1'b1) && (calc_cout_cnt == s_calc_cout_num))begin
                w_ping <= !w_ping;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_row_cnt <= 5'd0;
    end
    else begin
        if(curr_state == IDLE)begin
            s_row_cnt <= 5'd0;
        end
        else begin
            if(m_data_last & m_data_valid & m_data_ready)begin
                s_row_cnt <= s_row_cnt + 5'd1;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_ping <= 1'b0;
    end
    else begin
        if(curr_state == IDLE)begin
            r_ping <= 1'b0;
        end
        else begin
            if(m_data_valid & m_data_ready & m_data_last)begin
                r_ping <= !r_ping;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_calc_end <= 1'b0;
    end
    else begin
        if((curr_state == WAIT) && (next_state == IDLE))begin
            s_calc_end <= 1'b1;
        end
        else begin
            s_calc_end <= 1'b0;
        end
    end
end

assign calc_end = s_calc_end;

assign ping_s_data       = s_data;
assign ping_s_data_valid = w_ping == 1'b0 ? s_data_valid :   1'd0;
assign ping_s_data_last  = w_ping == 1'b0 ? s_data_last  :   1'd0;

assign pang_s_data       = s_data;
assign pang_s_data_valid = w_ping == 1'b1 ? s_data_valid :   1'd0;
assign pang_s_data_last  = w_ping == 1'b1 ? s_data_last  :   1'd0;

assign s_data_req = w_ping == 1'b0 ? ping_s_data_req : pang_s_data_req;

assign m_data       = r_ping == 1'b0 ? ping_m_data       : pang_m_data      ;
assign m_data_valid = r_ping == 1'b0 ? ping_m_data_valid && (curr_state == WAIT) : pang_m_data_valid && (curr_state == WAIT);
assign m_data_last  = r_ping == 1'b0 ? ping_m_data_last  : pang_m_data_last ;

assign ping_m_data_ready = r_ping == 1'b0 ? m_data_ready && (curr_state == WAIT): 1'b0;
assign pang_m_data_ready = r_ping == 1'b1 ? m_data_ready && (curr_state == WAIT): 1'b0;
    
endmodule