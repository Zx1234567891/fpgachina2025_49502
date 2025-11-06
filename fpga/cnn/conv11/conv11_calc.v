module conv11_calc (
    input          clk         ,
    input          rst         ,

    input          start       ,

    input  [127:0] weight_0    ,
    input  [127:0] weight_1    ,
    input  [127:0] weight_2    ,
    input  [127:0] weight_3    ,
    input  [127:0] weight_4    ,
    input  [127:0] weight_5    ,
    input  [127:0] weight_6    ,
    input  [127:0] weight_7    ,
    input  [127:0] weight_8    ,
    input  [127:0] weight_9    ,
    input  [127:0] weight_10   ,
    input  [127:0] weight_11   ,
    input  [127:0] weight_12   ,
    input  [127:0] weight_13   ,
    input  [127:0] weight_14   ,
    input  [127:0] weight_15   ,
    input          weight_valid,
    input          weight_last ,

    input  [127:0] s_data      ,
    input          s_data_valid,
    input          s_data_last ,

    output [19:0]  m_data_0    ,
    output [19:0]  m_data_1    ,
    output [19:0]  m_data_2    ,
    output [19:0]  m_data_3    ,
    output [19:0]  m_data_4    ,
    output [19:0]  m_data_5    ,
    output [19:0]  m_data_6    ,
    output [19:0]  m_data_7    ,
    output [19:0]  m_data_8    ,
    output [19:0]  m_data_9    ,
    output [19:0]  m_data_10   ,
    output [19:0]  m_data_11   ,
    output [19:0]  m_data_12   ,
    output [19:0]  m_data_13   ,
    output [19:0]  m_data_14   ,
    output [19:0]  m_data_15   ,
    output         m_data_valid,
    output         m_data_last ,

    output         mul_last     
);

genvar i;
genvar j;

reg [7:0]  weight_mem_0 [15:0][15:0];
reg [7:0]  weight_mem_1 [15:0][15:0];
reg        weight_w_ping;
reg        weight_r_ping;

wire [7:0] weight [15:0][15:0];

reg [11:0] data_last_ff;
reg [11:0] data_valid_ff;
reg [7:0]  data [15:0];
wire [15:0] mul [15:0][15:0];

reg [16:0] add_pipe_0[7:0][15:0];
reg [17:0] add_pipe_1[3:0][15:0];
reg [18:0] add_pipe_2[1:0][15:0];
reg [19:0] add_pipe_3[15:0];

always @(posedge clk ) begin
    if(rst)begin
        weight_w_ping <= 1'b0;
    end
    else begin
        if(start)begin
            weight_w_ping <= 1'b0;
        end
        else begin
            if(weight_last)begin
                weight_w_ping <= !weight_w_ping;
            end
        end
    end
end

generate
    for (i = 0; i < 16; i = i+1) begin
        always @(posedge clk ) begin : WEIGHT_MEM
            if(weight_valid == 1'b1)begin
                if(weight_w_ping == 1'b0)begin
                    weight_mem_0[i][ 0] <= weight_0[(i*8) +: 8] ;
                    weight_mem_0[i][ 1] <= weight_1[(i*8) +: 8] ;
                    weight_mem_0[i][ 2] <= weight_2[(i*8) +: 8] ;
                    weight_mem_0[i][ 3] <= weight_3[(i*8) +: 8] ;
                    weight_mem_0[i][ 4] <= weight_4[(i*8) +: 8] ;
                    weight_mem_0[i][ 5] <= weight_5[(i*8) +: 8] ;
                    weight_mem_0[i][ 6] <= weight_6[(i*8) +: 8] ;
                    weight_mem_0[i][ 7] <= weight_7[(i*8) +: 8] ;
                    weight_mem_0[i][ 8] <= weight_8[(i*8) +: 8] ;
                    weight_mem_0[i][ 9] <= weight_9[(i*8) +: 8] ;
                    weight_mem_0[i][10] <= weight_10[(i*8) +: 8];
                    weight_mem_0[i][11] <= weight_11[(i*8) +: 8];
                    weight_mem_0[i][12] <= weight_12[(i*8) +: 8];
                    weight_mem_0[i][13] <= weight_13[(i*8) +: 8];
                    weight_mem_0[i][14] <= weight_14[(i*8) +: 8];
                    weight_mem_0[i][15] <= weight_15[(i*8) +: 8];
                end
                else begin
                    weight_mem_1[i][ 0] <= weight_0[(i*8) +: 8] ;
                    weight_mem_1[i][ 1] <= weight_1[(i*8) +: 8] ;
                    weight_mem_1[i][ 2] <= weight_2[(i*8) +: 8] ;
                    weight_mem_1[i][ 3] <= weight_3[(i*8) +: 8] ;
                    weight_mem_1[i][ 4] <= weight_4[(i*8) +: 8] ;
                    weight_mem_1[i][ 5] <= weight_5[(i*8) +: 8] ;
                    weight_mem_1[i][ 6] <= weight_6[(i*8) +: 8] ;
                    weight_mem_1[i][ 7] <= weight_7[(i*8) +: 8] ;
                    weight_mem_1[i][ 8] <= weight_8[(i*8) +: 8] ;
                    weight_mem_1[i][ 9] <= weight_9[(i*8) +: 8] ;
                    weight_mem_1[i][10] <= weight_10[(i*8) +: 8];
                    weight_mem_1[i][11] <= weight_11[(i*8) +: 8];
                    weight_mem_1[i][12] <= weight_12[(i*8) +: 8];
                    weight_mem_1[i][13] <= weight_13[(i*8) +: 8];
                    weight_mem_1[i][14] <= weight_14[(i*8) +: 8];
                    weight_mem_1[i][15] <= weight_15[(i*8) +: 8];
                end
            end
        end
    end
endgenerate

always @(posedge clk ) begin
    if(rst)begin
        weight_r_ping <= 1'b0;
    end
    else begin
        if(start)begin
            weight_r_ping <= 1'b0;
        end
        else begin
            if(data_last_ff[0])begin
                weight_r_ping <= !weight_r_ping;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        data_last_ff  <= 12'd0;
        data_valid_ff <= 12'd0;
    end
    else begin
        data_last_ff  <= {data_last_ff[10:0] , s_data_last };
        data_valid_ff <= {data_valid_ff[10:0], s_data_valid};
    end
end

generate
    for (i = 0; i < 16; i = i+1) begin: DATA_IN
        always @(posedge clk ) begin 
            data[i] <= s_data[i*8 +: 8];
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i+1) begin:WEIGHT_IN_I
        for (j = 0; j < 16; j = j+1) begin:WEIGHT_IN_J
            assign weight[i][j] = weight_r_ping == 1'b0 ? weight_mem_0[i][j] : weight_mem_1[i][j];
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i+1) begin: MUL_I
        for (j = 0; j < 8; j = j+1) begin: MUL_J
            conv_mul_dsp conv_mul_inst(
                .clk (clk             ),
                .a   (weight[i][j*2  ]),
                .b   (weight[i][j*2+1]),
                .c   (data[i]         ),
                .p_a (mul[i][j*2  ]   ),
                .p_b (mul[i][j*2+1]   )    
            ); 
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i+1) begin
        always @(posedge clk ) begin:ADD_PIPE
            add_pipe_0[0][i] <= $signed(mul[ 0][i]) + $signed(mul[ 1][i]);
            add_pipe_0[1][i] <= $signed(mul[ 2][i]) + $signed(mul[ 3][i]);
            add_pipe_0[2][i] <= $signed(mul[ 4][i]) + $signed(mul[ 5][i]);
            add_pipe_0[3][i] <= $signed(mul[ 6][i]) + $signed(mul[ 7][i]);
            add_pipe_0[4][i] <= $signed(mul[ 8][i]) + $signed(mul[ 9][i]);
            add_pipe_0[5][i] <= $signed(mul[10][i]) + $signed(mul[11][i]);
            add_pipe_0[6][i] <= $signed(mul[12][i]) + $signed(mul[13][i]);
            add_pipe_0[7][i] <= $signed(mul[14][i]) + $signed(mul[15][i]);

            add_pipe_1[0][i] <= $signed(add_pipe_0[ 0][i]) + $signed(add_pipe_0[ 1][i]);
            add_pipe_1[1][i] <= $signed(add_pipe_0[ 2][i]) + $signed(add_pipe_0[ 3][i]);
            add_pipe_1[2][i] <= $signed(add_pipe_0[ 4][i]) + $signed(add_pipe_0[ 5][i]);
            add_pipe_1[3][i] <= $signed(add_pipe_0[ 6][i]) + $signed(add_pipe_0[ 7][i]);

            add_pipe_2[0][i] <= $signed(add_pipe_1[ 0][i]) + $signed(add_pipe_1[ 1][i]);
            add_pipe_2[1][i] <= $signed(add_pipe_1[ 2][i]) + $signed(add_pipe_1[ 3][i]);

            add_pipe_3[i]    <= $signed(add_pipe_2[ 0][i]) + $signed(add_pipe_2[ 1][i]);
        end
    end
endgenerate

assign m_data_0  = add_pipe_3[0 ];
assign m_data_1  = add_pipe_3[1 ];
assign m_data_2  = add_pipe_3[2 ];
assign m_data_3  = add_pipe_3[3 ];
assign m_data_4  = add_pipe_3[4 ];
assign m_data_5  = add_pipe_3[5 ];
assign m_data_6  = add_pipe_3[6 ];
assign m_data_7  = add_pipe_3[7 ];
assign m_data_8  = add_pipe_3[8 ];
assign m_data_9  = add_pipe_3[9 ];
assign m_data_10 = add_pipe_3[10];
assign m_data_11 = add_pipe_3[11];
assign m_data_12 = add_pipe_3[12];
assign m_data_13 = add_pipe_3[13];
assign m_data_14 = add_pipe_3[14];
assign m_data_15 = add_pipe_3[15];

assign m_data_valid = data_valid_ff[9];
assign m_data_last  = data_last_ff [9];
assign mul_last     = data_last_ff [1];
 
endmodule