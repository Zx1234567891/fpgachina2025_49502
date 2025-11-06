module cat_ctrl (
    input        clk         ,
    input        rst         ,

    input        start       ,
    input  [7:0] row_num     ,

    (* mark_debug = "true" *)input        m_req       ,
    (* mark_debug = "true" *)input        s_data_valid,
    (* mark_debug = "true" *)input        s_data_last ,
    (* mark_debug = "true" *)output       s_req        
);

localparam IDLE = 4'b0001;
localparam WAIT = 4'b0010;
localparam W    = 4'b0100;
localparam LAST = 4'b1000;

(* mark_debug = "true" *)reg [3:0] curr_state;
reg [3:0] next_state;

(* mark_debug = "true" *)reg [7:0] row_cnt;
reg [7:0] s_row_num;

(* mark_debug = "true" *)reg s_req_r;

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
                next_state = WAIT;
            end
            else begin
                next_state = IDLE;
            end
        end 
        WAIT: begin
            if(m_req)begin
                next_state = W;
            end
            else begin
                next_state = WAIT;
            end
        end
        W: begin
            if(s_data_last)begin
                next_state = LAST;
            end
            else begin
                next_state = W;
            end
        end
        LAST: begin
            if(s_row_num == row_cnt)begin
                next_state = IDLE;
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
    if(rst)begin
        s_req_r <= 1'b0;
    end
    else begin
        if((curr_state == WAIT) && (next_state == W))begin
            s_req_r <= 1'b1;
        end
        else begin
            if(s_req_r & s_data_valid)begin
                s_req_r <= 1'b0;
            end
        end
    end
end

assign s_req = s_req_r;

always @(posedge clk ) begin
    if(start)begin
        s_row_num <= row_num;
    end
end

always @(posedge clk ) begin
    if(curr_state == IDLE)begin
        row_cnt <= 8'd0;
    end
    else begin
        if((curr_state == W) && (next_state == LAST))begin
            row_cnt <= row_cnt + 8'd1;
        end
    end
end
    
endmodule