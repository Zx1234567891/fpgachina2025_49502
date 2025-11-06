module conv33_data_out_buf (
    input         clk          ,
    input         rst          ,

    input         start        ,
    input  [6:0]  calc_cout_num,

    input  [7:0]  s_data_0     ,
    input  [7:0]  s_data_1     ,
    input  [7:0]  s_data_2     ,
    input  [7:0]  s_data_3     ,
    input  [7:0]  s_data_4     ,
    input  [7:0]  s_data_5     ,
    input  [7:0]  s_data_6     ,
    input  [7:0]  s_data_7     ,
    input  [7:0]  s_data_8     ,
    input  [7:0]  s_data_9     ,
    input  [7:0]  s_data_10    ,
    input  [7:0]  s_data_11    ,
    input  [7:0]  s_data_12    ,
    input  [7:0]  s_data_13    ,
    input  [7:0]  s_data_14    ,
    input  [7:0]  s_data_15    ,
    (* mark_debug = "true" *)input         s_data_valid ,
    (* mark_debug = "true" *)input         s_data_last  ,
    (* mark_debug = "true" *)output        s_data_ready ,

    output [127:0]m_data       ,
    (* mark_debug = "true" *)output        m_data_valid ,
    (* mark_debug = "true" *)output        m_data_last  ,
    (* mark_debug = "true" *)input         m_data_ready ,

    (* mark_debug = "true" *)output        r_data_ready 

);

localparam IDLE  = 5'b00001;
localparam WRITE = 5'b00010;
localparam W_WAIT= 5'b00100;
localparam R_WAIT= 5'b01000;
localparam READ  = 5'b10000;

(* mark_debug = "true" *)reg [4:0] curr_state;
reg [4:0] next_state;

reg [6:0] s_calc_cout_num;
(* mark_debug = "true" *)reg [6:0] calc_cout_cnt;

reg [127:0] mem [319:0];
reg [8:0]   waddr;
reg [8:0]   raddr;
(* mark_debug = "true" *)wire        wen  ;
(* mark_debug = "true" *)wire        ren  ;
reg  [127:0]rdata;
reg  [127:0]rdata_ff;
wire [127:0]wdata;
reg          ren_ff;
(* mark_debug = "true" *)reg          r_last;
reg          ren_2ff  ;
reg          r_last_ff;

reg [31:0] s_cmd_addr ;
reg [31:0] s_cmd_len  ;
reg        s_cmd_valid;
(* mark_debug = "true" *)reg [8:0]  w_r_cnt;

(* mark_debug = "true" *)reg s_data_ready_r;

(* mark_debug = "true" *)reg r_data_ready_r;

always @(posedge clk ) begin
    if(rst)begin
        s_calc_cout_num <= 7'd0;
    end
    else begin
        if(start)begin
            s_calc_cout_num <= calc_cout_num;
        end
    end
end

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
            next_state = WRITE;
        end
        WRITE: begin
            if(s_data_last)begin
                next_state = W_WAIT;
            end
            else begin
                next_state = WRITE;
            end
        end
        W_WAIT: begin
            if(calc_cout_cnt == s_calc_cout_num)begin
                next_state = R_WAIT;
            end
            else begin
                next_state = WRITE;
            end
        end
        R_WAIT: begin
            if(m_data_ready == 1'b1)begin
                next_state = READ;
            end
            else begin
                next_state = R_WAIT;
            end
        end
        READ: begin
            if(m_data_valid & m_data_last)begin
                next_state = IDLE;
            end
            else begin
                next_state = READ;
            end
        end
        default: begin
            next_state = IDLE;
        end
    endcase
end

always @(posedge clk ) begin
    if(rst)begin
        calc_cout_cnt <= 7'd0;
    end
    else begin
        if(curr_state == READ)begin
            calc_cout_cnt <= 7'd0;
        end
        else begin
            if(s_data_last)begin
                calc_cout_cnt <= calc_cout_cnt + 7'd1;
            end
        end 
    end
end

assign wen = s_data_valid;
assign wdata = {s_data_15, s_data_14, s_data_13, s_data_12, s_data_11, s_data_10, s_data_9, s_data_8, s_data_7, s_data_6, s_data_5, s_data_4, s_data_3, s_data_2, s_data_1, s_data_0};

always @(posedge clk ) begin
    if(rst)begin
        waddr <= 9'd0;
    end
    else begin
        if(curr_state == READ)begin
            waddr <= 9'd0;
        end
        else begin
            if(curr_state == WRITE)begin
                if(wen)begin
                    waddr <= waddr + calc_cout_num;
                end
            end
            else begin
                waddr <= calc_cout_cnt;
            end
        end
    end
end

always @(posedge clk ) begin
    if(wen)begin
        mem[waddr] <= wdata;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        w_r_cnt <= 9'd0;
    end
    else begin
        if(start)begin
            w_r_cnt <= 9'd0;
        end
        else begin
            if(wen)begin
                w_r_cnt <= w_r_cnt + 9'd1;
            end
            else if(ren)begin
                w_r_cnt <= w_r_cnt - 9'd1;
            end
        end
    end
end
assign ren = (w_r_cnt > 9'd0) && (curr_state == READ);
always @(posedge clk ) begin
    if(rst)begin
        raddr <= 9'd0;
    end
    else begin
        if(curr_state == READ)begin
            if(ren)begin
                raddr <= raddr + 1'b1;
            end
        end
        else begin
            raddr <= 9'd0;
        end
    end
end

always @(posedge clk ) begin
    if(ren)begin
        rdata <= mem[raddr];
    end
end

always @(posedge clk ) begin
    rdata_ff <= rdata;
end

always @(posedge clk ) begin
    if(rst)begin
        ren_ff <= 1'b0;
        r_last <= 1'b0;

        ren_2ff   <= 1'b0;
        r_last_ff <= 1'b0;
    end
    else begin
        if(w_r_cnt == 10'b1 & ren)begin
            r_last <= 1'b1;
        end
        else begin
            r_last <= 1'b0;
        end
        ren_ff    <= ren   ;
        ren_2ff   <= ren_ff;
        r_last_ff <= r_last;
    end
end
assign m_data       = rdata_ff ;
assign m_data_valid = ren_2ff  ;
assign m_data_last  = r_last_ff;

always @(posedge clk ) begin
    if(rst)begin
        s_data_ready_r <= 1'b0;
    end
    else begin
        if((curr_state != WRITE) && (next_state == WRITE))begin
            s_data_ready_r <= 1'b1;
        end
        else begin
            if(s_data_valid)begin
                s_data_ready_r <= 1'b0;
            end  
        end
    end
end

assign s_data_ready = s_data_ready_r;

always @(posedge clk ) begin
    if(rst)begin
        r_data_ready_r <= 1'b0;
    end
    else begin
        if((curr_state == W_WAIT) && (next_state == R_WAIT))begin
            r_data_ready_r <= 1'b1;
        end
        else begin
            if(m_data_valid & m_data_ready)begin
                r_data_ready_r <= 1'b0;
            end
        end
    end
end

assign r_data_ready = r_data_ready_r;
    
endmodule