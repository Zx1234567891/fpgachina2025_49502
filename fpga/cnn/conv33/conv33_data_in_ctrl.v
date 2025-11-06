module conv33_data_in_ctrl (
    input          clk             ,
    input          rst             ,

    input          start           ,
    input          stride          ,
    input  [7:0]   zero1           ,
    input  [8:0]   col_num         , //col_num = col
    input  [8:0]   row_num         ,
    input  [8:0]   channel_in_num  ,
    input  [8:0]   channel_out_num ,
    
    input  [127:0] s_data          ,
    (* mark_debug = "true" *)input          s_data_valid    ,
    (* mark_debug = "true" *)input          s_data_last     ,
    (* mark_debug = "true" *)output         s_req           ,

    output [127:0] m_data_0        ,
    output [127:0] m_data_1        ,
    output [127:0] m_data_2        ,
    (* mark_debug = "true" *)output         m_data_valid    ,
    (* mark_debug = "true" *)output         m_data_last     ,
    (* mark_debug = "true" *)input          m_req            
);

localparam IDLE     = 6'b00_0001;
localparam W_FIRST  = 6'b00_0010;
localparam R_FIRST  = 6'b00_0100;
localparam W_CENTER = 6'b00_1000;
localparam R_CENTER = 6'b01_0000;
localparam R_LAST   = 6'b10_0000;

localparam DW = 128;
localparam DP = 512;
localparam DP_W = $clog2(DP);

(* mark_debug = "true" *)reg [8:0] s_col_num;

(* mark_debug = "true" *)reg [5:0] curr_state;
reg [5:0] next_state;

reg  [DW - 1:0]   wdata_1;
reg               wen_1  ;
reg  [DP_W - 1:0] waddr_1;
wire              ren_1  ;
wire [DP_W - 1:0] raddr_1;
wire [DW - 1:0]   rdata_1;

reg  [DW - 1:0]   wdata_2;
reg               wen_2  ;
reg  [DP_W - 1:0] waddr_2;
wire              ren_2  ;
wire [DP_W - 1:0] raddr_2;
wire [DW - 1:0]   rdata_2;

reg  [DW - 1:0]   wdata_3;
reg               wen_3  ;
reg  [DP_W - 1:0] waddr_3;
wire              ren_3  ;
wire [DP_W - 1:0] raddr_3;
wire [DW - 1:0]   rdata_3;

reg  [DW - 1:0]   wdata_4;
reg               wen_4  ;
reg  [DP_W - 1:0] waddr_4;
wire              ren_4  ;
wire [DP_W - 1:0] raddr_4;
wire [DW - 1:0]   rdata_4;

reg  [DW - 1:0]   wdata_5;
reg               wen_5  ;
reg  [DP_W - 1:0] waddr_5;
wire              ren_5  ;
wire [DP_W - 1:0] raddr_5;
wire [DW - 1:0]   rdata_5;

wire [DW - 1:0]   wdata  ;
wire              wen    ;
reg  [DP_W - 1:0] waddr  ;

(* mark_debug = "true" *)reg [2:0] w_ram_cnt;
(* mark_debug = "true" *)reg [2:0] r_ram_cnt;

(* mark_debug = "true" *)reg [2:0] wr_cnt;

(* mark_debug = "true" *)reg s_req_r;
(* mark_debug = "true" *)reg s_data_last_ff;

(* mark_debug = "true" *)reg              r_flag;
reg              r_flag_ff ;
reg              r_flag_2ff;
(* mark_debug = "true" *)wire             ren   ;
reg [DP_W - 1:0] raddr ;
(* mark_debug = "true" *)reg [8:0]        r_cnt ;
reg [8:0]        r_cnt_ff  ;
reg [8:0]        r_cnt_2ff ;

(* mark_debug = "true" *)reg [7:0] channel_in_cnt ;  
(* mark_debug = "true" *)reg [8:0] channel_out_cnt; 
reg [4:0] calc_in_num ;
reg [4:0] rd_addr_add ;
reg [4:0] calc_out_num;
(* mark_debug = "true" *)reg [4:0] calc_in_cnt ;
(* mark_debug = "true" *)reg [4:0] calc_out_cnt;
reg [8:0] calc_row_num;
(* mark_debug = "true" *)reg [8:0] row_cnt     ;

reg [127:0] m_data_0_r;    
reg [127:0] m_data_1_r;    
reg [127:0] m_data_2_r;    
reg         m_data_valid_r;
reg         m_data_last_r ; 

reg [7:0] s_zero;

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
                next_state = W_FIRST;
            end
            else begin
                next_state = IDLE;
            end
        end 
        W_FIRST: begin
            if((s_data_last_ff == 1'b1) && (w_ram_cnt == 2'd2))begin
                next_state = R_FIRST;
            end
            else begin
                next_state = W_FIRST;
            end
        end
        R_FIRST: begin
            if((calc_in_cnt == calc_in_num) && (calc_out_cnt == calc_out_num) && (m_data_last == 1'b1))begin
                next_state = W_CENTER;
            end
            else begin
                next_state = R_FIRST;
            end
        end
        W_CENTER: begin
            if(wr_cnt >= 3'd3)begin
                next_state = R_CENTER;
            end
            else begin
                next_state = W_CENTER;
            end
        end
        R_CENTER: begin
            if((calc_in_cnt == calc_in_num) && (calc_out_cnt == calc_out_num) && (m_data_last == 1'b1))begin
                if(calc_row_num == row_cnt)begin
                    if(stride)begin
                        next_state = IDLE;
                    end
                    else begin
                        next_state = R_LAST;
                    end      
                end
                else begin
                    next_state = W_CENTER;
                end   
            end
            else begin
                next_state = R_CENTER;
            end
        end
        R_LAST: begin
            if((calc_in_cnt == calc_in_num) && (calc_out_cnt == calc_out_num) && (m_data_last == 1'b1))begin
                next_state = IDLE;
            end
            else begin
                next_state = R_LAST;
            end
        end
        default: begin
            next_state = IDLE;
        end
    endcase
end

always @(posedge clk ) begin
    if(rst)begin
        s_data_last_ff <= 1'b0;
    end
    else begin
        s_data_last_ff <= s_data_last;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        w_ram_cnt <= 3'd0;
    end
    else begin
        if(curr_state == IDLE)begin
            w_ram_cnt <= 3'd1;
        end
        else begin
            if(s_data_last_ff)begin
                if(w_ram_cnt == 3'd4)begin
                    w_ram_cnt <= 3'd0;
                end
                else begin
                    w_ram_cnt <= w_ram_cnt + 3'd1;
                end
            end
        end
    end
end

assign wdata = s_data      ;
assign wen   = s_data_valid;

always @(posedge clk ) begin
    if(rst)begin
        waddr <= {DP_W{1'b0}};
    end
    else begin
        if(wen)begin
            waddr <= waddr + 1'b1;
        end
        else begin
            waddr <= {DP_W{1'b0}};
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        wen_1 <= 1'b0;
        wen_2 <= 1'b0;
        wen_3 <= 1'b0;
        wen_4 <= 1'b0;
        wen_5 <= 1'b0;
    end
    else begin
        wen_1 <= wen & (w_ram_cnt == 3'd0);
        wen_2 <= wen & (w_ram_cnt == 3'd1);
        wen_3 <= wen & (w_ram_cnt == 3'd2);
        wen_4 <= wen & (w_ram_cnt == 3'd3);
        wen_5 <= wen & (w_ram_cnt == 3'd4);
    end
end

always @(posedge clk ) begin
    wdata_1 <= wdata; 
    waddr_1 <= waddr;

    wdata_2 <= wdata; 
    waddr_2 <= waddr;

    wdata_3 <= wdata; 
    waddr_3 <= waddr;

    wdata_4 <= wdata; 
    waddr_4 <= waddr;

    wdata_5 <= wdata; 
    waddr_5 <= waddr;
end

always @(posedge clk ) begin
    if(rst)begin
        s_req_r <= 1'b0;
    end
    else begin
        if(s_data_valid == 1'b1)begin
            s_req_r <= 1'b0;
        end
        else if(wr_cnt <= 3'd4)begin
            s_req_r <= 1'b1;
        end
        else if(s_req_r & s_data_valid)begin
            s_req_r <= 1'b0;
        end
    end
end

assign s_req = s_req_r;

always @(posedge clk ) begin
    if(rst)begin
        calc_in_num <= 5'd0;
        rd_addr_add <= 5'd0;
        s_col_num   <= 9'd0;
    end
    else begin
        if(start)begin
            calc_in_num <= (channel_in_num >> 3'd4) - 4'd1;
            rd_addr_add <= channel_in_num >> 3'd4;
            s_col_num   <= col_num + 9'd1;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        calc_out_num <= 5'd0;
    end
    else begin
        if(start)begin
            calc_out_num <= (channel_out_num >> 3'd4) - 6'd1;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        calc_in_cnt <= 5'd0;
    end
    else begin
        if((curr_state == R_FIRST) || (curr_state == R_CENTER) || (curr_state == R_LAST))begin
            if(m_data_last)begin
                if(calc_in_cnt == calc_in_num)begin
                    calc_in_cnt <= 5'd0;
                end
                else begin
                    calc_in_cnt <= calc_in_cnt + 5'd1;
                end
            end
        end
        else begin
            calc_in_cnt <= 5'd0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        calc_out_cnt <= 5'd0;
    end
    else begin
        if((calc_in_cnt == calc_in_num) && (m_data_last == 1'b1))begin
            if(calc_out_cnt == calc_out_num)begin
                calc_out_cnt <= 5'd0;
            end
            else begin
                calc_out_cnt <= calc_out_cnt + 5'd1;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_flag <= 1'b0;

        r_flag_ff  <= 1'b0;
        r_flag_2ff <= 1'b0;
    end
    else begin
        if((curr_state == R_FIRST) || (curr_state == R_CENTER) || (curr_state == R_LAST))begin
            if(m_req)begin
                r_flag <= 1'b1;
            end
            else begin
                if(r_cnt == s_col_num)begin
                    r_flag <= 1'b0;
                end
            end
        end
        else begin
            r_flag <= 1'b0;
        end

        r_flag_ff  <= r_flag   ;
        r_flag_2ff <= r_flag_ff;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_cnt <= 9'd0;
        r_cnt_ff  <= 9'd0;
        r_cnt_2ff <= 9'd0;
    end
    else begin
        if(r_flag)begin
            r_cnt <= r_cnt + 1'b1;
        end
        else begin
            r_cnt <= 9'd0;
        end

        r_cnt_ff  <= r_cnt   ;
        r_cnt_2ff <= r_cnt_ff;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        raddr <= {DP_W{1'b0}};
    end
    else begin
        if(ren)begin
            raddr <= raddr + rd_addr_add;
        end
        else begin
            raddr <= calc_in_cnt;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_ram_cnt <= 3'd0;
    end
    else begin
        if(curr_state == IDLE)begin
            r_ram_cnt <= 3'd0;
        end
        else begin
            if((curr_state == W_CENTER) && (next_state == R_CENTER))begin
                if(stride == 1'b1)begin
                    if(r_ram_cnt == 3'd4)begin
                        r_ram_cnt <= 3'd1;
                    end
                    else if(r_ram_cnt == 3'd3)begin
                        r_ram_cnt <= 3'd0;
                    end
                    else begin
                        r_ram_cnt <= r_ram_cnt + 3'd2;
                    end
                end
                else begin
                    if(r_ram_cnt == 3'd4)begin
                        r_ram_cnt <= 3'd0;
                    end
                    else begin
                        r_ram_cnt <= r_ram_cnt + 3'd1;
                    end
                end
            end
            else if((curr_state == R_CENTER) && (next_state == R_LAST))begin
                if(r_ram_cnt == 3'd4)begin
                    r_ram_cnt <= 3'd0;
                end
                else begin
                    r_ram_cnt <= r_ram_cnt + 3'd1;
                end
            end
        end
    end
end

assign raddr_1 = raddr;
assign raddr_2 = raddr;
assign raddr_3 = raddr;
assign raddr_4 = raddr;
assign raddr_5 = raddr;

assign ren = r_cnt > 9'd0 && r_cnt < s_col_num;
assign ren_1 = ren && ((r_ram_cnt == 3'd0) || (r_ram_cnt == 3'd3) || (r_ram_cnt == 3'd4));
assign ren_2 = ren && ((r_ram_cnt == 3'd0) || (r_ram_cnt == 3'd1) || (r_ram_cnt == 3'd4));
assign ren_3 = ren && ((r_ram_cnt == 3'd0) || (r_ram_cnt == 3'd1) || (r_ram_cnt == 3'd2));
assign ren_4 = ren && ((r_ram_cnt == 3'd1) || (r_ram_cnt == 3'd2) || (r_ram_cnt == 3'd3));
assign ren_5 = ren && ((r_ram_cnt == 3'd2) || (r_ram_cnt == 3'd3) || (r_ram_cnt == 3'd4));

always @(posedge clk ) begin
    if(start)begin
        s_zero = zero1;
    end
end

always @(posedge clk ) begin
    if((r_cnt_2ff == 9'd0) || (r_cnt_2ff == s_col_num))begin
        m_data_0_r <= {16{s_zero}};
        m_data_1_r <= {16{s_zero}};
        m_data_2_r <= {16{s_zero}};
    end
    else begin
        if(curr_state == R_FIRST)begin
            m_data_0_r <= {16{s_zero}};
            m_data_1_r <= rdata_2;
            m_data_2_r <= rdata_3;
        end
        else begin
            if(r_ram_cnt == 3'd0)begin
                if(curr_state == R_LAST)begin
                    m_data_0_r <= rdata_1;
                    m_data_1_r <= rdata_2;
                    m_data_2_r <= {16{s_zero}};
                end
                else begin
                    m_data_0_r <= rdata_1;
                    m_data_1_r <= rdata_2;
                    m_data_2_r <= rdata_3;
                end
            end
            else if(r_ram_cnt == 3'd1)begin
                if(curr_state == R_LAST)begin
                    m_data_0_r <= rdata_2;
                    m_data_1_r <= rdata_3;
                    m_data_2_r <= {16{s_zero}};
                end
                else begin
                    m_data_0_r <= rdata_2;
                    m_data_1_r <= rdata_3;
                    m_data_2_r <= rdata_4;
                end
            end
            else if(r_ram_cnt == 3'd2)begin
                if(curr_state == R_LAST)begin
                    m_data_0_r <= rdata_3;
                    m_data_1_r <= rdata_4;
                    m_data_2_r <= {16{s_zero}};
                end
                else begin
                    m_data_0_r <= rdata_3;
                    m_data_1_r <= rdata_4;
                    m_data_2_r <= rdata_5;
                end
            end
            else if(r_ram_cnt == 3'd3)begin
                if(curr_state == R_LAST)begin
                    m_data_0_r <= rdata_4;
                    m_data_1_r <= rdata_5;
                    m_data_2_r <= {16{s_zero}};
                end
                else begin
                    m_data_0_r <= rdata_4;
                    m_data_1_r <= rdata_5;
                    m_data_2_r <= rdata_1;
                end
            end
            else if(r_ram_cnt == 3'd4)begin
                if(curr_state == R_LAST)begin
                    m_data_0_r <= rdata_5;
                    m_data_1_r <= rdata_1;
                    m_data_2_r <= {16{s_zero}};
                end
                else begin
                    m_data_0_r <= rdata_5;
                    m_data_1_r <= rdata_1;
                    m_data_2_r <= rdata_2;
                end
            end
            else begin
                m_data_0_r <= 128'd0;
                m_data_1_r <= 128'd0;
                m_data_2_r <= 128'd0;
            end
        end
    end 
end

always @(posedge clk ) begin
    if(rst)begin
        m_data_valid_r <= 1'b0;
        m_data_last_r  <= 1'b0;
    end
    else begin
        m_data_valid_r <= r_flag_2ff;
        m_data_last_r  <= r_cnt_2ff == s_col_num && r_flag_2ff;
    end
end

assign m_data_0     = m_data_0_r;    
assign m_data_1     = m_data_1_r;    
assign m_data_2     = m_data_2_r;    
assign m_data_valid = m_data_valid_r;
assign m_data_last  = m_data_last_r ; 

always @(posedge clk ) begin
    if(rst)begin
        calc_row_num <= 9'd0;
    end
    else begin
        if(start)begin
            calc_row_num <= row_num - 9'd2;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        row_cnt <= 9'd0;
    end
    else begin
        if(curr_state == IDLE)begin
            row_cnt <= 9'd0;
        end
        else begin
            if((calc_in_cnt == calc_in_num) && (calc_out_cnt == calc_out_num) && (m_data_last == 1'b1))begin
                if(stride)begin
                    row_cnt <= row_cnt + 9'd2;
                end
                else begin
                    row_cnt <= row_cnt + 9'd1;
                end              
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        wr_cnt <= 3'd0;
    end
    else begin
        if(curr_state == IDLE)begin
            wr_cnt <= 3'd1;
        end
        else begin
            if(stride == 1'b1)begin
                if((s_data_last == 1'b1) && ((calc_in_cnt == calc_in_num) && (calc_out_cnt == calc_out_num) && (m_data_last == 1'b1)))begin
                    wr_cnt <= wr_cnt - 3'd1;
                end
                else if((s_data_last == 1'b1) && (!((calc_in_cnt == calc_in_num) && (calc_out_cnt == calc_out_num) && (m_data_last == 1'b1))))begin
                    wr_cnt <= wr_cnt + 3'd1;
                end
                else if((s_data_last == 1'b0) && ((calc_in_cnt == calc_in_num) && (calc_out_cnt == calc_out_num) && (m_data_last == 1'b1)))begin
                    wr_cnt <= wr_cnt - 3'd2;
                end                
            end
            else begin
                if((s_data_last == 1'b1) && (!((calc_in_cnt == calc_in_num) && (calc_out_cnt == calc_out_num) && (m_data_last == 1'b1))))begin
                    wr_cnt <= wr_cnt + 3'd1;
                end
                else if((s_data_last == 1'b0) && ((calc_in_cnt == calc_in_num) && (calc_out_cnt == calc_out_num) && (m_data_last == 1'b1)))begin
                    wr_cnt <= wr_cnt - 3'd1;
                end    
            end
        end
    end
end

spram #(
    .DP    (DP),
    .DW    (DW) 
) ram_1(
    .clk   (clk    ),
    .wdata (wdata_1),
    .wen   (wen_1  ),
    .waddr (waddr_1),
    .ren   (ren_1  ),
    .raddr (raddr_1),
    .rdata (rdata_1)
);

spram #(
    .DP    (DP),
    .DW    (DW) 
) ram_2(
    .clk   (clk    ),
    .wdata (wdata_2),
    .wen   (wen_2  ),
    .waddr (waddr_2),
    .ren   (ren_2  ),
    .raddr (raddr_2),
    .rdata (rdata_2)
);

spram #(
    .DP    (DP),
    .DW    (DW) 
) ram_3(
    .clk   (clk    ),
    .wdata (wdata_3),
    .wen   (wen_3  ),
    .waddr (waddr_3),
    .ren   (ren_3  ),
    .raddr (raddr_3),
    .rdata (rdata_3)
);

spram #(
    .DP    (DP),
    .DW    (DW) 
) ram_4(
    .clk   (clk    ),
    .wdata (wdata_4),
    .wen   (wen_4  ),
    .waddr (waddr_4),
    .ren   (ren_4  ),
    .raddr (raddr_4),
    .rdata (rdata_4)
);

spram #(
    .DP    (DP),
    .DW    (DW) 
) ram_5(
    .clk   (clk    ),
    .wdata (wdata_5),
    .wen   (wen_5  ),
    .waddr (waddr_5),
    .ren   (ren_5  ),
    .raddr (raddr_5),
    .rdata (rdata_5)
);


    
endmodule