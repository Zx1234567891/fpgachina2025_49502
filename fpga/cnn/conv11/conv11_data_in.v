module conv11_data_in (
    input          clk         ,
    input          rst         ,

    input          start           ,
    input  [8:0]   col_num         , //col_num = col
    input  [9:0]   channel_in_num  ,
    input  [8:0]   channel_out_num ,
    
    input  [127:0] s_data      ,
    (* mark_debug = "true" *)input          s_data_valid,
    (* mark_debug = "true" *)input          s_data_last ,
    (* mark_debug = "true" *)output         s_data_req  ,

    output [127:0] m_data      ,
    (* mark_debug = "true" *)output         m_data_valid,
    (* mark_debug = "true" *)output         m_data_last ,
    (* mark_debug = "true" *)output         m_data_end  ,
    (* mark_debug = "true" *)input          m_data_req   
);

localparam WRITE = 3'b001;
localparam WAIT  = 3'b010;
localparam READ  = 3'b100;

localparam DW   = 128;
localparam DP   = 640;
localparam DP_W = $clog2(DP);

(* mark_debug = "true" *)reg [2:0] curr_state;
reg [2:0] next_state;

wire [DW - 1:0]   wdata;
(* mark_debug = "true" *)wire              wen  ;
(* mark_debug = "true" *)reg  [DP_W - 1:0] waddr;
(* mark_debug = "true" *)wire              ren  ;
(* mark_debug = "true" *)reg  [DP_W - 1:0] raddr;
wire [DW - 1:0]   rdata;

reg r_flag;
reg r_flag_ff ;
reg r_flag_2ff;
reg r_last   ;
reg r_last_ff;

reg [8:0]   s_col_num         ;
// reg [8:0]   s_row_num         ;
reg [5:0]   s_channel_in_num  ;
reg [4:0]   s_channel_out_num ;
(* mark_debug = "true" *)reg [5:0]   channel_in_cnt    ;
(* mark_debug = "true" *)reg [4:0]   channel_out_cnt   ;
(* mark_debug = "true" *)reg [8:0]   r_cnt       ;
reg [5:0]   rd_addr_add ;
(* mark_debug = "true" *)reg         m_data_end_r;
reg [127:0] m_data_r      ;      
reg         m_data_valid_r;
reg         m_data_last_r ; 

reg s_data_req_r   ;
reg s_data_req_flag;


always @(posedge clk ) begin
    if(rst)begin
        curr_state <= WRITE;
    end
    else begin
        curr_state <= next_state;
    end
end

always @(*) begin
    case (curr_state)
        WRITE: begin
            if(s_data_last & s_data_valid)begin
                next_state = WAIT;
            end
            else begin
                next_state = WRITE;
            end
        end 
        WAIT: begin
            if(m_data_req)begin
                next_state = READ;
            end
            else begin
                next_state = WAIT;
            end
        end
        READ: begin
            if(m_data_end)begin
                next_state = WRITE;
            end
            else if(m_data_last)begin
                next_state = WAIT;
            end
            else begin
                next_state = READ;
            end
        end
        default: begin
            next_state = WRITE;
        end
    endcase
end

always @(posedge clk ) begin
    if(rst)begin
        s_col_num         <= 9'd0;       
        s_channel_in_num  <= 6'd0;
        s_channel_out_num <= 5'd0;
        rd_addr_add       <= 6'd0;
    end
    else begin
        if(start)begin
            s_col_num         <= col_num  - 1'b1;       
            s_channel_in_num  <= (channel_in_num >> 3'd4) - 1'b1;
            s_channel_out_num <= channel_out_num >> 3'd4;
            rd_addr_add       <= channel_in_num >> 3'd4;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_data_req_flag <= 1'b1;
    end
    else begin
        if((curr_state != WRITE) && (next_state == WRITE))begin
            s_data_req_flag <= 1'b1;
        end
        else begin
            if(s_data_valid)begin
                s_data_req_flag <= 1'b0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_data_req_r <= 1'b0;
    end
    else begin
        if((s_data_req_r == 1'b0) && (s_data_req_flag == 1'b1) && (s_data_valid == 1'b0))begin
            s_data_req_r <= 1'b1;
        end
        else begin
            if(s_data_valid == 1'b1)begin
                s_data_req_r <= 1'b0;
            end
        end
    end
end

assign s_data_req = s_data_req_r;

assign wen   = s_data_valid;
assign wdata = s_data      ;

always @(posedge clk ) begin
    if(rst)begin
        waddr <= {DP_W{1'b0}};
    end
    else begin
        if(s_data_valid)begin
            waddr <= waddr + 1'b1;
        end
        else begin
            waddr <= {DP_W{1'b0}};
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        channel_in_cnt <= 6'd0;
    end
    else begin
        if(curr_state == WRITE)begin
            channel_in_cnt <= 6'd0;
        end
        else begin
            if(curr_state == READ)begin
                if(r_last)begin
                    if(channel_in_cnt == s_channel_in_num)begin
                        channel_in_cnt <= 6'd0;
                    end
                    else begin
                        channel_in_cnt <= channel_in_cnt + 6'd1;
                    end
                end
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        channel_out_cnt <= 5'd0;
    end
    else begin
        if(curr_state == WRITE)begin
            channel_out_cnt <= 5'd0;
        end
        else begin
            if(curr_state == READ)begin
                if(r_last)begin
                    if(channel_in_cnt == s_channel_in_num)begin
                        channel_out_cnt <= channel_out_cnt + 5'd1;
                    end
                end 
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_flag <= 1'b0;
    end
    else begin
        if(curr_state == WAIT)begin
            if(m_data_req)begin
                r_flag <= 1'b1;
            end
        end
        else begin
            if(r_cnt == s_col_num)begin
                r_flag <= 1'b0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_cnt <= 9'd0;
    end
    else begin
        if(r_flag)begin
            r_cnt <= r_cnt + 9'd1;
        end
        else begin
            r_cnt <= 9'd0;
        end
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
            raddr <= channel_in_cnt;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_flag_ff  <= 1'b0;
        r_flag_2ff <= 1'b0;
        r_last     <= 1'b0;
        r_last_ff  <= 1'b0;
    end
    else begin
        r_flag_ff  <= r_flag   ;
        r_flag_2ff <= r_flag_ff;
        r_last     <= (r_cnt == s_col_num) & (r_flag == 1'b1);
        r_last_ff  <= r_last;
    end
end
      

always @(posedge clk ) begin
    if(rst)begin
        m_data_valid_r <= 1'b0;
        m_data_last_r  <= 1'b0;
        m_data_end_r   <= 1'b0;
    end
    else begin
        if((r_last_ff == 1'b1) && (channel_out_cnt == s_channel_out_num))begin
            m_data_end_r <= 1'b1;
        end
        else begin
            m_data_end_r <= 1'b0;
        end
        m_data_valid_r <= r_flag_2ff;
        m_data_last_r  <= r_last_ff ;
    end
end

always @(posedge clk ) begin
    m_data_r <= rdata;
end

assign ren = r_flag;

assign m_data = m_data_r;
assign m_data_valid = m_data_valid_r;
assign m_data_last  = m_data_last_r ;
assign m_data_end   = m_data_end_r  ;

spram #(
    .DP       (DP   ),
    .DW       (DW   ) 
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