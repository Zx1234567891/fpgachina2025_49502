module conv33_data_out_buf_ctrl (
    input         clk              ,
    input         rst              ,

    input         start            ,
    input         stride           ,
    input  [31:0] addr             ,
    input  [12:0] m_data_len       , 
    input  [6:0]  calc_cout_num    ,
    input  [9:0]  row_num          ,

    input  [7:0]  s_data_0         ,
    input  [7:0]  s_data_1         ,
    input  [7:0]  s_data_2         ,
    input  [7:0]  s_data_3         ,
    input  [7:0]  s_data_4         ,
    input  [7:0]  s_data_5         ,
    input  [7:0]  s_data_6         ,
    input  [7:0]  s_data_7         ,
    input  [7:0]  s_data_8         ,
    input  [7:0]  s_data_9         ,
    input  [7:0]  s_data_10        ,
    input  [7:0]  s_data_11        ,
    input  [7:0]  s_data_12        ,
    input  [7:0]  s_data_13        ,
    input  [7:0]  s_data_14        ,
    input  [7:0]  s_data_15        ,
    input         s_data_valid     ,
    input         s_data_last      ,
    output        s_data_ready     ,

    output [127:0]m_data           ,
    output        m_data_valid     ,
    output        m_data_last      ,
    input         m_data_ready     ,

    output [31:0] cmd_addr         ,
    output [31:0] cmd_len          ,
    output        cmd_valid        ,
    input         cmd_ready        ,

    output [7:0]  ping_s_data_0    ,
    output [7:0]  ping_s_data_1    ,
    output [7:0]  ping_s_data_2    ,
    output [7:0]  ping_s_data_3    ,
    output [7:0]  ping_s_data_4    ,
    output [7:0]  ping_s_data_5    ,
    output [7:0]  ping_s_data_6    ,
    output [7:0]  ping_s_data_7    ,
    output [7:0]  ping_s_data_8    ,
    output [7:0]  ping_s_data_9    ,
    output [7:0]  ping_s_data_10   ,
    output [7:0]  ping_s_data_11   ,
    output [7:0]  ping_s_data_12   ,
    output [7:0]  ping_s_data_13   ,
    output [7:0]  ping_s_data_14   ,
    output [7:0]  ping_s_data_15   ,
    output        ping_s_data_valid,
    output        ping_s_data_last ,
    input         ping_s_data_ready,

    input  [127:0]ping_m_data      ,
    input         ping_m_data_valid,
    input         ping_m_data_last ,
    output        ping_m_data_ready,

    input         ping_r_data_ready,

    output [7:0]  pang_s_data_0    ,
    output [7:0]  pang_s_data_1    ,
    output [7:0]  pang_s_data_2    ,
    output [7:0]  pang_s_data_3    ,
    output [7:0]  pang_s_data_4    ,
    output [7:0]  pang_s_data_5    ,
    output [7:0]  pang_s_data_6    ,
    output [7:0]  pang_s_data_7    ,
    output [7:0]  pang_s_data_8    ,
    output [7:0]  pang_s_data_9    ,
    output [7:0]  pang_s_data_10   ,
    output [7:0]  pang_s_data_11   ,
    output [7:0]  pang_s_data_12   ,
    output [7:0]  pang_s_data_13   ,
    output [7:0]  pang_s_data_14   ,
    output [7:0]  pang_s_data_15   ,
    output        pang_s_data_valid,
    output        pang_s_data_last ,
    input         pang_s_data_ready,

    input  [127:0]pang_m_data      ,
    input         pang_m_data_valid,
    input         pang_m_data_last ,
    output        pang_m_data_ready,

    input         pang_r_data_ready,

    output        calc_end          
);

localparam IDLE  = 4'b0001;
localparam ADDR  = 4'b0010;
localparam WR    = 4'b0100;
localparam WAIT  = 4'b1000;

(* mark_debug = "true" *)reg [3:0] curr_state;
reg [3:0] next_state;

reg [31:0] s_cmd_addr ;
reg [31:0] s_cmd_len  ;
reg        s_cmd_valid;

reg [6:0]  s_calc_cout_num;
reg [9:0]  s_row_num      ;
(* mark_debug = "true" *)reg [6:0]  s_calc_cout_cnt;
(* mark_debug = "true" *)reg [9:0]  s_row_cnt      ;

(* mark_debug = "true" *)reg w_ping;
(* mark_debug = "true" *)reg r_ping;

(* mark_debug = "true" *)reg s_calc_end;

reg s_stride;
reg s_data_valid_ff;

wire [128: 0] din ;
(* mark_debug = "true" *)wire wr_en        ;
(* mark_debug = "true" *)wire rd_en        ;
wire [128: 0] dout;
(* mark_debug = "true" *)wire full         ;
(* mark_debug = "true" *)wire empty        ;

(* mark_debug = "true" *)reg m_req;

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
            s_cmd_addr <= s_cmd_addr + m_data_len;
        end
    end
end

always @(posedge clk ) begin
    if(start)begin
        s_cmd_len <= m_data_len;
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
        s_calc_cout_num <= calc_cout_num - 1'b1;
        if(stride)begin
            s_row_num       <= row_num[9:1] - 10'd1     ;
        end
        else begin
            s_row_num       <= row_num - 10'd1         ;
        end
        
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_calc_cout_cnt <= 7'd0;
    end
    else begin
        if(start)begin
            s_calc_cout_cnt <= 7'd0;
        end
        else begin
            if(s_data_last)begin
                if(s_calc_cout_cnt == s_calc_cout_num)begin
                    s_calc_cout_cnt <= 7'd0;
                end
                else begin
                    s_calc_cout_cnt <= s_calc_cout_cnt + 7'd1;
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
            if((s_data_last == 1'b1) && (s_calc_cout_cnt == s_calc_cout_num))begin
                w_ping <= !w_ping;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_row_cnt <= 9'd0;
    end
    else begin
        if(curr_state == IDLE)begin
            s_row_cnt <= 9'd0;
        end
        else begin
            if(m_data_last & m_data_valid & m_data_ready)begin
                s_row_cnt <= s_row_cnt + 9'd1;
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

always @(posedge clk ) begin
    if(rst)begin
        s_data_valid_ff <= 1'b0;
    end
    else begin
        s_data_valid_ff <= s_data_valid;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_stride <= 1'b1;
    end
    else begin
        if(stride)begin
            if(s_data_valid)begin
                if(s_data_valid_ff == 1'b0)begin
                    s_stride <= 1'b0;
                end
                else begin
                    s_stride <= !s_stride;
                end
            end
        end
        else begin
            s_stride <= 1'b1;
        end
    end
end

assign calc_end = s_calc_end;

assign ping_s_data_0     = s_data_0 ;
assign ping_s_data_1     = s_data_1 ;
assign ping_s_data_2     = s_data_2 ;
assign ping_s_data_3     = s_data_3 ;
assign ping_s_data_4     = s_data_4 ;
assign ping_s_data_5     = s_data_5 ;
assign ping_s_data_6     = s_data_6 ;
assign ping_s_data_7     = s_data_7 ;
assign ping_s_data_8     = s_data_8 ;
assign ping_s_data_9     = s_data_9 ;
assign ping_s_data_10    = s_data_10;
assign ping_s_data_11    = s_data_11;
assign ping_s_data_12    = s_data_12;
assign ping_s_data_13    = s_data_13;
assign ping_s_data_14    = s_data_14;
assign ping_s_data_15    = s_data_15;
assign ping_s_data_valid = w_ping == 1'b0 ? s_data_valid & s_stride: 1'd0;
assign ping_s_data_last  = w_ping == 1'b0 ? s_data_last  & ping_s_data_valid: 1'd0;

assign pang_s_data_0     = s_data_0 ;
assign pang_s_data_1     = s_data_1 ;
assign pang_s_data_2     = s_data_2 ;
assign pang_s_data_3     = s_data_3 ;
assign pang_s_data_4     = s_data_4 ;
assign pang_s_data_5     = s_data_5 ;
assign pang_s_data_6     = s_data_6 ;
assign pang_s_data_7     = s_data_7 ;
assign pang_s_data_8     = s_data_8 ;
assign pang_s_data_9     = s_data_9 ;
assign pang_s_data_10    = s_data_10;
assign pang_s_data_11    = s_data_11;
assign pang_s_data_12    = s_data_12;
assign pang_s_data_13    = s_data_13;
assign pang_s_data_14    = s_data_14;
assign pang_s_data_15    = s_data_15;
assign pang_s_data_valid = w_ping == 1'b1 ? s_data_valid & s_stride: 1'd0;
assign pang_s_data_last  = w_ping == 1'b1 ? s_data_last  & pang_s_data_valid: 1'd0;

assign s_data_ready = w_ping == 1'b0 ? ping_s_data_ready : pang_s_data_ready;

assign din   = r_ping == 1'b0 ? {ping_m_data_last, ping_m_data}       : {pang_m_data_last, pang_m_data}      ;
assign wr_en = r_ping == 1'b0 ? ping_m_data_valid && (curr_state == WAIT) : pang_m_data_valid && (curr_state == WAIT);

assign ping_m_data_ready = r_ping == 1'b0 ? m_req && (curr_state == WAIT) : 1'b0;
assign pang_m_data_ready = r_ping == 1'b1 ? m_req && (curr_state == WAIT) : 1'b0;


assign rd_en = m_data_valid & m_data_ready;
assign m_data_valid = !empty;
assign m_data_last = dout[128];
assign m_data = dout[127:0];


sync_fifo_129_512 sync_fifo_129_512_inst (
  .clk(clk),      // input wire clk
  .srst(rst),    // input wire srst
  .din(din),      // input wire [128 : 0] din
  .wr_en(wr_en),  // input wire wr_en
  .rd_en(rd_en),  // input wire rd_en
  .dout(dout),    // output wire [128 : 0] dout
  .full(full),    // output wire full
  .empty(empty)  // output wire empty
);

always @(posedge clk ) begin
    if(rst)begin
        m_req <= 1'b0;
    end
    else begin
        if((curr_state == WR) && (next_state == WAIT))begin
            m_req <= 1'b1;
        end
        else begin
            if(wr_en)begin
                m_req <= 1'b0;
            end
        end
    end
end
    
    
endmodule