module conv33_ctrl (
    input          clk          ,
    input          rst          ,
 
    input          start        ,
    input          stride       ,
    input  [9:0]   row_num      ,
    input  [8:0]   calc_num     ,
    input  [6:0]   clac_cin_num ,
    (* mark_debug = "true" *)input          weight_valid ,
    (* mark_debug = "true" *)input          weight_last  ,
    (* mark_debug = "true" *)input          data_in_valid,
    (* mark_debug = "true" *)input          data_in_last ,
    (* mark_debug = "true" *)input          calc_ready   ,

    output         calc_first   ,
    output         calc_last    ,

    (* mark_debug = "true" *)output         data_req     ,
    (* mark_debug = "true" *)output         weight_req   ,
    (* mark_debug = "true" *)output         bias_req     ,

    (* mark_debug = "true" *)input          mul_last              
);

localparam IDLE = 4'b0001;
localparam WAIT = 4'b0010;
localparam CALC = 4'b0100;
localparam TEMP = 4'b1000;

(* mark_debug = "true" *)reg [3:0] curr_state;
reg [3:0] next_state;

reg data_req_r;
// reg calc_ready_ff ;
// reg calc_ready_2ff;
// wire calc_ready_rise;

reg [8:0] s_calc_num;
reg [8:0] s_calc_num_minus2;
reg [9:0] s_row_num ;
reg [6:0] s_calc_in_num;

(* mark_debug = "true" *)reg [8:0] calc_cnt;
(* mark_debug = "true" *)reg [6:0] calc_in_cnt;
(* mark_debug = "true" *)reg [9:0] row_cnt ;
(* mark_debug = "true" *)reg [1:0] weight_cnt;
reg weight_ready;
reg s_weight_req;
reg last;

reg bias_req_s;

reg [16:0] calc_last_ff ;
reg [16:0] calc_first_ff;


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
            if(last)begin
                next_state = IDLE;
            end
            else if(calc_ready & weight_ready)begin
                next_state = CALC;
            end
            else begin
                next_state = WAIT;
            end
        end
        CALC: begin
            if(data_in_last)begin
                if(calc_cnt == s_calc_num)begin
                    next_state = WAIT;
                end
                else begin
                    next_state = TEMP;
                end            
            end
            else begin
                next_state = CALC;
            end
        end
        TEMP: begin
            if(weight_ready)begin
                next_state = CALC;
            end
            else begin
                next_state = TEMP;
            end
        end
        default: begin
            next_state = IDLE;
        end
    endcase
end

always @(posedge clk ) begin
    if(rst)begin
        data_req_r <= 1'b0;
    end
    else begin
        if((curr_state != CALC) && (next_state == CALC))begin
            data_req_r <= 1'b1;
        end
        else begin
            if(data_req & data_in_valid)begin
                data_req_r <= 1'b0;
            end
        end
    end
end

assign data_req = data_req_r;

always @(posedge clk ) begin
    if(rst)begin
        s_calc_num <=  9'd0;
        s_row_num  <= 10'd0;
        s_calc_num_minus2 <= 9'd0;
        s_calc_in_num <= 7'd0;
    end
    else begin
        if(start)begin
            s_calc_num <= calc_num - 1'b1;
            if(stride)begin
                s_row_num  <= row_num[9:1]  - 1'b1;
            end
            else begin
                s_row_num  <= row_num  - 1'b1;
            end       
            s_calc_num_minus2 <= calc_num - 2'd3;
            s_calc_in_num <= clac_cin_num - 7'd1;
        end
    end
end

always @(posedge clk ) begin
    if(curr_state == IDLE)begin
        calc_cnt <= 9'd0;
    end
    else begin
        if(data_in_last)begin
            if(calc_cnt == s_calc_num)begin
                calc_cnt <= 9'd0;
            end
            else begin
                calc_cnt <= calc_cnt + 1'b1;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        calc_in_cnt <= 7'd0;
    end
    else begin
        if(curr_state == IDLE)begin
            calc_in_cnt <= 7'd0;
        end
        else begin
            if(data_in_last)begin
                if(calc_in_cnt == s_calc_in_num)begin
                    calc_in_cnt <= 7'd0;
                end
                else begin
                    calc_in_cnt <= calc_in_cnt + 7'd1;
                end
            end
        end
    end
end

always @(posedge clk ) begin
    if(curr_state == IDLE)begin
        row_cnt <= 10'd0;
    end
    else begin
        if((data_in_last == 1'b1) && (calc_cnt == s_calc_num))begin
            row_cnt <= row_cnt + 1'b1;
        end
    end
end

// always @(posedge clk ) begin
//     if(rst)begin
//         weight_cnt <= 2'd0;
//     end
//     else begin
//         if(curr_state == IDLE)begin
//             weight_cnt <= 2'd0;
//         end
//         else begin
//             weight_cnt <= weight_cnt + weight_last - mul_last;
//         end
        
//     end
// end

// always @(posedge clk ) begin
//     if(rst)begin
//         s_weight_req <= 1'b0;
//     end
//     else begin
//         if(curr_state == IDLE)begin
//             s_weight_req <= 1'b0;
//         end
//         else begin
//             if((s_weight_req == 1'b0) && (weight_valid == 1'b0))begin
//                 if(weight_cnt < 2'd2)begin
//                     s_weight_req <= 1'b1;
//                 end
//             end
//             else begin
//                 if(weight_req & weight_valid)begin
//                     s_weight_req <= 1'b0;
//                 end
//             end
//         end 
//     end
// end

reg weight_req_f;
always @(posedge clk ) begin
    if(rst)begin
        weight_req_f <= 1'b0;
    end
    else begin
        if(curr_state == IDLE)begin
            weight_req_f <= 1'b0;
        end
        else if((curr_state == CALC) && (next_state == WAIT))begin
            weight_req_f <= 1'b1;
        end
        else begin
            if(weight_req & weight_valid)begin
                weight_req_f <= 1'b0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_weight_req <= 1'b0;
    end
    else begin
        if((curr_state == IDLE) && (next_state == WAIT))begin
            s_weight_req <= 1'b1;
        end
        else begin
            if(mul_last && (curr_state == TEMP))begin
                s_weight_req <= 1'b1;
            end
            else if(weight_req_f & (!last) && (curr_state == WAIT))begin
                s_weight_req <= 1'b1;
            end
            else begin
                if(weight_req & weight_valid)begin
                    s_weight_req <= 1'b0;
                end
            end
        end 
    end
end

// always @(posedge clk ) begin
//     if(rst)begin
//         weight_ready <= 1'b0;
//     end
//     else begin
//         if(weight_cnt >= 2'd1)begin
//             weight_ready <= 1'b1;
//         end
//         else begin
//             weight_ready <= 1'b0;
//         end
//     end
// end

always @(posedge clk ) begin
    if(rst)begin
        weight_ready <= 1'b0;
    end
    else begin
        if(weight_last == 2'd1)begin
            weight_ready <= 1'b1;
        end
        else begin
            if(curr_state == CALC)begin
                weight_ready <= 1'b0;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        last <= 1'b0;
    end
    else begin
        if(curr_state == IDLE)begin
            last <= 1'b0;
        end
        else begin
            if((calc_cnt == s_calc_num) && (row_cnt == s_row_num) && (data_in_last == 1'b1))begin
                last <= 1'b1;
            end
        end
    end
end

assign weight_req = s_weight_req;
assign calc_first = calc_first_ff[14];
assign calc_last  = calc_last_ff [14];

always @(posedge clk ) begin
    if(rst)begin
        calc_first_ff <= 17'd0;
        calc_last_ff  <= 17'd0;
    end
    else begin
        calc_first_ff <= {calc_first_ff[15:0], calc_in_cnt == 9'd0 & data_in_valid};
        calc_last_ff  <= {calc_last_ff [15:0], calc_in_cnt == s_calc_in_num & data_in_valid};
    end
end

always @(posedge clk ) begin
    if(rst)begin
        bias_req_s    <= 1'b0;
    end
    else begin
        bias_req_s    <= (calc_last_ff[0]) & (~calc_last_ff[1]);
    end
end
assign bias_req = bias_req_s;
    
endmodule