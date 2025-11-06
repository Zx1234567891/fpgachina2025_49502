module conv33_calc (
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
    input          weight_valid,
    input          weight_last ,

    input  [127:0] data_0      ,
    input  [127:0] data_1      ,
    input  [127:0] data_2      ,
    input          data_valid  ,
    input          data_last   ,

    output [23:0]  m_data_0    ,
    output [23:0]  m_data_1    ,
    output [23:0]  m_data_2    ,
    output [23:0]  m_data_3    ,
    output [23:0]  m_data_4    ,
    output [23:0]  m_data_5    ,
    output [23:0]  m_data_6    ,
    output [23:0]  m_data_7    ,
    output [23:0]  m_data_8    ,
    output [23:0]  m_data_9    ,
    output [23:0]  m_data_10   ,
    output [23:0]  m_data_11   ,
    output [23:0]  m_data_12   ,
    output [23:0]  m_data_13   ,
    output [23:0]  m_data_14   ,
    output [23:0]  m_data_15   ,
    output         m_data_valid,
    output         m_data_last ,

    output         mul_last      
);

genvar i;
genvar j;

reg [3:0]  weight_cnt;
reg [71:0] weight_mem_0 [15:0][15:0];
// reg [71:0] weight_mem_1 [15:0][15:0];
reg        weight_w_ping;
reg        weight_r_ping;

reg [127:0] data_0_ff_0;
reg [127:0] data_1_ff_0;
reg [127:0] data_2_ff_0;

reg [127:0] data_0_ff_1;
reg [127:0] data_1_ff_1;
reg [127:0] data_2_ff_1;

reg [127:0] data_0_ff_2;
reg [127:0] data_1_ff_2;
reg [127:0] data_2_ff_2;

reg [7:0] data_0_0 [15:0];
reg [7:0] data_0_1 [15:0];
reg [7:0] data_0_2 [15:0];
reg [7:0] data_1_0 [15:0];
reg [7:0] data_1_1 [15:0];
reg [7:0] data_1_2 [15:0];
reg [7:0] data_2_0 [15:0];
reg [7:0] data_2_1 [15:0];
reg [7:0] data_2_2 [15:0];

wire [7:0] weight_0_0 [15:0][15:0];
wire [7:0] weight_0_1 [15:0][15:0];
wire [7:0] weight_0_2 [15:0][15:0];
wire [7:0] weight_1_0 [15:0][15:0];
wire [7:0] weight_1_1 [15:0][15:0];
wire [7:0] weight_1_2 [15:0][15:0];
wire [7:0] weight_2_0 [15:0][15:0];
wire [7:0] weight_2_1 [15:0][15:0];
wire [7:0] weight_2_2 [15:0][15:0];

reg [16:0] data_last_ff;
reg [16:0] data_valid_ff;

wire [15:0] mul_0_0 [15:0][15:0];
wire [15:0] mul_0_1 [15:0][15:0];
wire [15:0] mul_0_2 [15:0][15:0];
wire [15:0] mul_1_0 [15:0][15:0];
wire [15:0] mul_1_1 [15:0][15:0];
wire [15:0] mul_1_2 [15:0][15:0];
wire [15:0] mul_2_0 [15:0][15:0];
wire [15:0] mul_2_1 [15:0][15:0];
wire [15:0] mul_2_2 [15:0][15:0];

reg [17:0] add_0 [15:0][15:0];
reg [17:0] add_1 [15:0][15:0];
reg [17:0] add_2 [15:0][15:0];

reg [19:0] add_pipe_0[15:0][15:0];

reg [20:0] add_pipe_1_0[15:0];
reg [20:0] add_pipe_1_1[15:0];
reg [20:0] add_pipe_1_2[15:0];
reg [20:0] add_pipe_1_3[15:0];
reg [20:0] add_pipe_1_4[15:0];
reg [20:0] add_pipe_1_5[15:0];
reg [20:0] add_pipe_1_6[15:0];
reg [20:0] add_pipe_1_7[15:0];

reg [21:0] add_pipe_2_0[15:0];
reg [21:0] add_pipe_2_1[15:0];
reg [21:0] add_pipe_2_2[15:0];
reg [21:0] add_pipe_2_3[15:0];

reg [22:0] add_pipe_3_0[15:0];
reg [22:0] add_pipe_3_1[15:0];

reg [23:0] add_pipe_4[15:0];


// always @(posedge clk ) begin
//     if(rst)begin
//         weight_w_ping <= 1'b0;
//     end
//     else begin
//         if(start)begin
//             weight_w_ping <= 1'b0;
//         end
//         else begin
//             if(weight_last)begin
//                 weight_w_ping <= !weight_w_ping;
//             end
//         end
//     end
// end

always @(posedge clk ) begin
    if(rst)begin
        weight_cnt <= 4'd0;
    end
    else begin
        if(weight_valid)begin
            weight_cnt <= weight_cnt + 4'd1;
        end
        else begin
            weight_cnt <= 4'd0;
        end
    end
end

always @(posedge clk ) begin
    // if(weight_w_ping == 1'b0)begin
        if(weight_valid)begin
            weight_mem_0[ 0][weight_cnt] <= {weight_0[  7:  0], weight_1[  7:  0], weight_2[  7:  0], weight_3[  7:  0], weight_4[  7:  0], weight_5[  7:  0], weight_6[  7:  0], weight_7[  7:  0], weight_8[  7:  0]};
            weight_mem_0[ 1][weight_cnt] <= {weight_0[ 15:  8], weight_1[ 15:  8], weight_2[ 15:  8], weight_3[ 15:  8], weight_4[ 15:  8], weight_5[ 15:  8], weight_6[ 15:  8], weight_7[ 15:  8], weight_8[ 15:  8]};
            weight_mem_0[ 2][weight_cnt] <= {weight_0[ 23: 16], weight_1[ 23: 16], weight_2[ 23: 16], weight_3[ 23: 16], weight_4[ 23: 16], weight_5[ 23: 16], weight_6[ 23: 16], weight_7[ 23: 16], weight_8[ 23: 16]};
            weight_mem_0[ 3][weight_cnt] <= {weight_0[ 31: 24], weight_1[ 31: 24], weight_2[ 31: 24], weight_3[ 31: 24], weight_4[ 31: 24], weight_5[ 31: 24], weight_6[ 31: 24], weight_7[ 31: 24], weight_8[ 31: 24]};
            weight_mem_0[ 4][weight_cnt] <= {weight_0[ 39: 32], weight_1[ 39: 32], weight_2[ 39: 32], weight_3[ 39: 32], weight_4[ 39: 32], weight_5[ 39: 32], weight_6[ 39: 32], weight_7[ 39: 32], weight_8[ 39: 32]};
            weight_mem_0[ 5][weight_cnt] <= {weight_0[ 47: 40], weight_1[ 47: 40], weight_2[ 47: 40], weight_3[ 47: 40], weight_4[ 47: 40], weight_5[ 47: 40], weight_6[ 47: 40], weight_7[ 47: 40], weight_8[ 47: 40]};
            weight_mem_0[ 6][weight_cnt] <= {weight_0[ 55: 48], weight_1[ 55: 48], weight_2[ 55: 48], weight_3[ 55: 48], weight_4[ 55: 48], weight_5[ 55: 48], weight_6[ 55: 48], weight_7[ 55: 48], weight_8[ 55: 48]};
            weight_mem_0[ 7][weight_cnt] <= {weight_0[ 63: 56], weight_1[ 63: 56], weight_2[ 63: 56], weight_3[ 63: 56], weight_4[ 63: 56], weight_5[ 63: 56], weight_6[ 63: 56], weight_7[ 63: 56], weight_8[ 63: 56]};
            weight_mem_0[ 8][weight_cnt] <= {weight_0[ 71: 64], weight_1[ 71: 64], weight_2[ 71: 64], weight_3[ 71: 64], weight_4[ 71: 64], weight_5[ 71: 64], weight_6[ 71: 64], weight_7[ 71: 64], weight_8[ 71: 64]};
            weight_mem_0[ 9][weight_cnt] <= {weight_0[ 79: 72], weight_1[ 79: 72], weight_2[ 79: 72], weight_3[ 79: 72], weight_4[ 79: 72], weight_5[ 79: 72], weight_6[ 79: 72], weight_7[ 79: 72], weight_8[ 79: 72]};
            weight_mem_0[10][weight_cnt] <= {weight_0[ 87: 80], weight_1[ 87: 80], weight_2[ 87: 80], weight_3[ 87: 80], weight_4[ 87: 80], weight_5[ 87: 80], weight_6[ 87: 80], weight_7[ 87: 80], weight_8[ 87: 80]};
            weight_mem_0[11][weight_cnt] <= {weight_0[ 95: 88], weight_1[ 95: 88], weight_2[ 95: 88], weight_3[ 95: 88], weight_4[ 95: 88], weight_5[ 95: 88], weight_6[ 95: 88], weight_7[ 95: 88], weight_8[ 95: 88]};
            weight_mem_0[12][weight_cnt] <= {weight_0[103: 96], weight_1[103: 96], weight_2[103: 96], weight_3[103: 96], weight_4[103: 96], weight_5[103: 96], weight_6[103: 96], weight_7[103: 96], weight_8[103: 96]};
            weight_mem_0[13][weight_cnt] <= {weight_0[111:104], weight_1[111:104], weight_2[111:104], weight_3[111:104], weight_4[111:104], weight_5[111:104], weight_6[111:104], weight_7[111:104], weight_8[111:104]};
            weight_mem_0[14][weight_cnt] <= {weight_0[119:112], weight_1[119:112], weight_2[119:112], weight_3[119:112], weight_4[119:112], weight_5[119:112], weight_6[119:112], weight_7[119:112], weight_8[119:112]};
            weight_mem_0[15][weight_cnt] <= {weight_0[127:120], weight_1[127:120], weight_2[127:120], weight_3[127:120], weight_4[127:120], weight_5[127:120], weight_6[127:120], weight_7[127:120], weight_8[127:120]};
        end       
    // end
    // else begin
    //     if(weight_valid)begin
    //         weight_mem_1[ 0][weight_cnt] <= {weight_0[  7:  0], weight_1[  7:  0], weight_2[  7:  0], weight_3[  7:  0], weight_4[  7:  0], weight_5[  7:  0], weight_6[  7:  0], weight_7[  7:  0], weight_8[  7:  0]};
    //         weight_mem_1[ 1][weight_cnt] <= {weight_0[ 15:  8], weight_1[ 15:  8], weight_2[ 15:  8], weight_3[ 15:  8], weight_4[ 15:  8], weight_5[ 15:  8], weight_6[ 15:  8], weight_7[ 15:  8], weight_8[ 15:  8]};
    //         weight_mem_1[ 2][weight_cnt] <= {weight_0[ 23: 16], weight_1[ 23: 16], weight_2[ 23: 16], weight_3[ 23: 16], weight_4[ 23: 16], weight_5[ 23: 16], weight_6[ 23: 16], weight_7[ 23: 16], weight_8[ 23: 16]};
    //         weight_mem_1[ 3][weight_cnt] <= {weight_0[ 31: 24], weight_1[ 31: 24], weight_2[ 31: 24], weight_3[ 31: 24], weight_4[ 31: 24], weight_5[ 31: 24], weight_6[ 31: 24], weight_7[ 31: 24], weight_8[ 31: 24]};
    //         weight_mem_1[ 4][weight_cnt] <= {weight_0[ 39: 32], weight_1[ 39: 32], weight_2[ 39: 32], weight_3[ 39: 32], weight_4[ 39: 32], weight_5[ 39: 32], weight_6[ 39: 32], weight_7[ 39: 32], weight_8[ 39: 32]};
    //         weight_mem_1[ 5][weight_cnt] <= {weight_0[ 47: 40], weight_1[ 47: 40], weight_2[ 47: 40], weight_3[ 47: 40], weight_4[ 47: 40], weight_5[ 47: 40], weight_6[ 47: 40], weight_7[ 47: 40], weight_8[ 47: 40]};
    //         weight_mem_1[ 6][weight_cnt] <= {weight_0[ 55: 48], weight_1[ 55: 48], weight_2[ 55: 48], weight_3[ 55: 48], weight_4[ 55: 48], weight_5[ 55: 48], weight_6[ 55: 48], weight_7[ 55: 48], weight_8[ 55: 48]};
    //         weight_mem_1[ 7][weight_cnt] <= {weight_0[ 63: 56], weight_1[ 63: 56], weight_2[ 63: 56], weight_3[ 63: 56], weight_4[ 63: 56], weight_5[ 63: 56], weight_6[ 63: 56], weight_7[ 63: 56], weight_8[ 63: 56]};
    //         weight_mem_1[ 8][weight_cnt] <= {weight_0[ 71: 64], weight_1[ 71: 64], weight_2[ 71: 64], weight_3[ 71: 64], weight_4[ 71: 64], weight_5[ 71: 64], weight_6[ 71: 64], weight_7[ 71: 64], weight_8[ 71: 64]};
    //         weight_mem_1[ 9][weight_cnt] <= {weight_0[ 79: 72], weight_1[ 79: 72], weight_2[ 79: 72], weight_3[ 79: 72], weight_4[ 79: 72], weight_5[ 79: 72], weight_6[ 79: 72], weight_7[ 79: 72], weight_8[ 79: 72]};
    //         weight_mem_1[10][weight_cnt] <= {weight_0[ 87: 80], weight_1[ 87: 80], weight_2[ 87: 80], weight_3[ 87: 80], weight_4[ 87: 80], weight_5[ 87: 80], weight_6[ 87: 80], weight_7[ 87: 80], weight_8[ 87: 80]};
    //         weight_mem_1[11][weight_cnt] <= {weight_0[ 95: 88], weight_1[ 95: 88], weight_2[ 95: 88], weight_3[ 95: 88], weight_4[ 95: 88], weight_5[ 95: 88], weight_6[ 95: 88], weight_7[ 95: 88], weight_8[ 95: 88]};
    //         weight_mem_1[12][weight_cnt] <= {weight_0[103: 96], weight_1[103: 96], weight_2[103: 96], weight_3[103: 96], weight_4[103: 96], weight_5[103: 96], weight_6[103: 96], weight_7[103: 96], weight_8[103: 96]};
    //         weight_mem_1[13][weight_cnt] <= {weight_0[111:104], weight_1[111:104], weight_2[111:104], weight_3[111:104], weight_4[111:104], weight_5[111:104], weight_6[111:104], weight_7[111:104], weight_8[111:104]};
    //         weight_mem_1[14][weight_cnt] <= {weight_0[119:112], weight_1[119:112], weight_2[119:112], weight_3[119:112], weight_4[119:112], weight_5[119:112], weight_6[119:112], weight_7[119:112], weight_8[119:112]};
    //         weight_mem_1[15][weight_cnt] <= {weight_0[127:120], weight_1[127:120], weight_2[127:120], weight_3[127:120], weight_4[127:120], weight_5[127:120], weight_6[127:120], weight_7[127:120], weight_8[127:120]};
    //     end       
    // end
end

// always @(posedge clk ) begin
//     if(rst)begin
//         weight_r_ping <= 1'b0;
//     end
//     else begin
//         if(start)begin
//             weight_r_ping <= 1'b0;
//         end
//         else begin
//             if(data_last_ff[4])begin
//                 weight_r_ping <= !weight_r_ping;
//             end
//         end
//     end
// end

always @(posedge clk ) begin
    if(rst)begin
        data_last_ff  <= 17'd0;
        data_valid_ff <= 17'd0;
    end
    else begin
        data_last_ff  <= {data_last_ff[15:0] , data_last };
        data_valid_ff <= {data_valid_ff[15:0], data_valid};
    end
end

always @(posedge clk ) begin
    data_0_ff_0 <= data_0     ;
    data_1_ff_0 <= data_1     ;
    data_2_ff_0 <= data_2     ;

    data_0_ff_1 <= data_0_ff_0;
    data_1_ff_1 <= data_1_ff_0;
    data_2_ff_1 <= data_2_ff_0;

    data_0_ff_2 <= data_0_ff_1;
    data_1_ff_2 <= data_1_ff_1;
    data_2_ff_2 <= data_2_ff_1;
end

assign mul_last = data_last_ff[4];

generate
    for (i = 0; i < 16; i = i+1) begin: DATA_IN
        always @(posedge clk ) begin 
            data_0_0[i] <= data_0_ff_2[i*8 +: 8];
            data_0_1[i] <= data_0_ff_1[i*8 +: 8];
            data_0_2[i] <= data_0_ff_0[i*8 +: 8];
            data_1_0[i] <= data_1_ff_2[i*8 +: 8];
            data_1_1[i] <= data_1_ff_1[i*8 +: 8];
            data_1_2[i] <= data_1_ff_0[i*8 +: 8];
            data_2_0[i] <= data_2_ff_2[i*8 +: 8];
            data_2_1[i] <= data_2_ff_1[i*8 +: 8];
            data_2_2[i] <= data_2_ff_0[i*8 +: 8];
        end
    end
endgenerate

// generate
//     for (i = 0; i < 16; i = i+1) begin:WEIGHT_IN_I
//         for (j = 0; j < 16; j = j+1) begin:WEIGHT_IN_J
//             assign weight_0_0[i][j] = weight_r_ping == 1'b0 ? weight_mem_0[i][j][ 71: 64] : weight_mem_1[i][j][ 71: 64];
//             assign weight_0_1[i][j] = weight_r_ping == 1'b0 ? weight_mem_0[i][j][ 63: 56] : weight_mem_1[i][j][ 63: 56];
//             assign weight_0_2[i][j] = weight_r_ping == 1'b0 ? weight_mem_0[i][j][ 55: 48] : weight_mem_1[i][j][ 55: 48];
//             assign weight_1_0[i][j] = weight_r_ping == 1'b0 ? weight_mem_0[i][j][ 47: 40] : weight_mem_1[i][j][ 47: 40];
//             assign weight_1_1[i][j] = weight_r_ping == 1'b0 ? weight_mem_0[i][j][ 39: 32] : weight_mem_1[i][j][ 39: 32];
//             assign weight_1_2[i][j] = weight_r_ping == 1'b0 ? weight_mem_0[i][j][ 31: 24] : weight_mem_1[i][j][ 31: 24];
//             assign weight_2_0[i][j] = weight_r_ping == 1'b0 ? weight_mem_0[i][j][ 23: 16] : weight_mem_1[i][j][ 23: 16];
//             assign weight_2_1[i][j] = weight_r_ping == 1'b0 ? weight_mem_0[i][j][ 15:  8] : weight_mem_1[i][j][ 15:  8];
//             assign weight_2_2[i][j] = weight_r_ping == 1'b0 ? weight_mem_0[i][j][  7:  0] : weight_mem_1[i][j][  7:  0];
//         end
//     end
// endgenerate
generate
    for (i = 0; i < 16; i = i+1) begin:WEIGHT_IN_I
        for (j = 0; j < 16; j = j+1) begin:WEIGHT_IN_J
            assign weight_0_0[i][j] = weight_mem_0[i][j][ 71: 64];
            assign weight_0_1[i][j] = weight_mem_0[i][j][ 63: 56];
            assign weight_0_2[i][j] = weight_mem_0[i][j][ 55: 48];
            assign weight_1_0[i][j] = weight_mem_0[i][j][ 47: 40];
            assign weight_1_1[i][j] = weight_mem_0[i][j][ 39: 32];
            assign weight_1_2[i][j] = weight_mem_0[i][j][ 31: 24];
            assign weight_2_0[i][j] = weight_mem_0[i][j][ 23: 16];
            assign weight_2_1[i][j] = weight_mem_0[i][j][ 15:  8];
            assign weight_2_2[i][j] = weight_mem_0[i][j][  7:  0];
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i+1) begin: MUL_I
        for (j = 0; j < 8; j = j+1) begin: MUL_J
            conv_mul_dsp conv_mul_inst_0(
                .clk (clk                 ),
                .a   (weight_0_0[i][j*2  ]),
                .b   (weight_0_0[i][j*2+1]),
                .c   (data_0_0[i]         ),
                .p_a (mul_0_0[i][j*2  ]   ),
                .p_b (mul_0_0[i][j*2+1]   )    
            ); 
            conv_mul_dsp conv_mul_inst_1(
                .clk (clk                 ),
                .a   (weight_0_1[i][j*2  ]),
                .b   (weight_0_1[i][j*2+1]),
                .c   (data_0_1[i]         ),
                .p_a (mul_0_1[i][j*2  ]   ),
                .p_b (mul_0_1[i][j*2+1]   )    
            ); 
            conv_mul_dsp conv_mul_inst_2(
                .clk (clk                 ),
                .a   (weight_0_2[i][j*2  ]),
                .b   (weight_0_2[i][j*2+1]),
                .c   (data_0_2[i]         ),
                .p_a (mul_0_2[i][j*2  ]   ),
                .p_b (mul_0_2[i][j*2+1]   )    
            ); 
            conv_mul_dsp conv_mul_inst_3(
                .clk (clk                 ),
                .a   (weight_1_0[i][j*2  ]),
                .b   (weight_1_0[i][j*2+1]),
                .c   (data_1_0[i]         ),
                .p_a (mul_1_0[i][j*2  ]   ),
                .p_b (mul_1_0[i][j*2+1]   )    
            ); 
            conv_mul_dsp conv_mul_inst_4(
                .clk (clk                 ),
                .a   (weight_1_1[i][j*2  ]),
                .b   (weight_1_1[i][j*2+1]),
                .c   (data_1_1[i]         ),
                .p_a (mul_1_1[i][j*2  ]   ),
                .p_b (mul_1_1[i][j*2+1]   )    
            ); 
            conv_mul_dsp conv_mul_inst_5(
                .clk (clk                 ),
                .a   (weight_1_2[i][j*2  ]),
                .b   (weight_1_2[i][j*2+1]),
                .c   (data_1_2[i]         ),
                .p_a (mul_1_2[i][j*2  ]   ),
                .p_b (mul_1_2[i][j*2+1]   )    
            ); 
            conv_mul_dsp conv_mul_inst_6(
                .clk (clk                 ),
                .a   (weight_2_0[i][j*2  ]),
                .b   (weight_2_0[i][j*2+1]),
                .c   (data_2_0[i]         ),
                .p_a (mul_2_0[i][j*2  ]   ),
                .p_b (mul_2_0[i][j*2+1]   )    
            ); 
            conv_mul_dsp conv_mul_inst_7(
                .clk (clk                 ),
                .a   (weight_2_1[i][j*2  ]),
                .b   (weight_2_1[i][j*2+1]),
                .c   (data_2_1[i]         ),
                .p_a (mul_2_1[i][j*2  ]   ),
                .p_b (mul_2_1[i][j*2+1]   )    
            ); 
            conv_mul_dsp conv_mul_inst_8(
                .clk (clk                 ),
                .a   (weight_2_2[i][j*2  ]),
                .b   (weight_2_2[i][j*2+1]),
                .c   (data_2_2[i]         ),
                .p_a (mul_2_2[i][j*2  ]   ),
                .p_b (mul_2_2[i][j*2+1]   )    
            ); 
        end     
    end
endgenerate

generate
    for (i = 0; i < 16; i = i+1) begin: ADD_PIPE_0_I
        for (j = 0; j < 16; j = j+1) begin: ADD_PIPE_0_J
            always @(posedge clk ) begin
                add_0[i][j] <= $signed(mul_0_0[i][j]) + $signed(mul_0_1[i][j]) + $signed(mul_0_2[i][j]);
                add_1[i][j] <= $signed(mul_1_0[i][j]) + $signed(mul_1_1[i][j]) + $signed(mul_1_2[i][j]);
                add_2[i][j] <= $signed(mul_2_0[i][j]) + $signed(mul_2_1[i][j]) + $signed(mul_2_2[i][j]);
                add_pipe_0[i][j] <= $signed(add_0[i][j]) + $signed(add_1[i][j]) + $signed(add_2[i][j]);
            end
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i+1) begin : ADD_CIN
        always @(posedge clk ) begin
            add_pipe_1_0[i] <= $signed(add_pipe_0[ 0][i]) + $signed(add_pipe_0[ 1][i]);
            add_pipe_1_1[i] <= $signed(add_pipe_0[ 2][i]) + $signed(add_pipe_0[ 3][i]);
            add_pipe_1_2[i] <= $signed(add_pipe_0[ 4][i]) + $signed(add_pipe_0[ 5][i]);
            add_pipe_1_3[i] <= $signed(add_pipe_0[ 6][i]) + $signed(add_pipe_0[ 7][i]);
            add_pipe_1_4[i] <= $signed(add_pipe_0[ 8][i]) + $signed(add_pipe_0[ 9][i]);
            add_pipe_1_5[i] <= $signed(add_pipe_0[10][i]) + $signed(add_pipe_0[11][i]);
            add_pipe_1_6[i] <= $signed(add_pipe_0[12][i]) + $signed(add_pipe_0[13][i]);
            add_pipe_1_7[i] <= $signed(add_pipe_0[14][i]) + $signed(add_pipe_0[15][i]);

            add_pipe_2_0[i] <= $signed(add_pipe_1_0[i]) + $signed(add_pipe_1_1[i]);
            add_pipe_2_1[i] <= $signed(add_pipe_1_2[i]) + $signed(add_pipe_1_3[i]);
            add_pipe_2_2[i] <= $signed(add_pipe_1_4[i]) + $signed(add_pipe_1_5[i]);
            add_pipe_2_3[i] <= $signed(add_pipe_1_6[i]) + $signed(add_pipe_1_7[i]);

            add_pipe_3_0[i] <= $signed(add_pipe_2_0[i]) + $signed(add_pipe_2_1[i]);
            add_pipe_3_1[i] <= $signed(add_pipe_2_2[i]) + $signed(add_pipe_2_3[i]);

            add_pipe_4[i]   <= $signed(add_pipe_3_0[i]) + $signed(add_pipe_3_1[i]); 
        end
    end
endgenerate

assign m_data_0  = add_pipe_4[0 ];
assign m_data_1  = add_pipe_4[1 ];
assign m_data_2  = add_pipe_4[2 ];
assign m_data_3  = add_pipe_4[3 ];
assign m_data_4  = add_pipe_4[4 ];
assign m_data_5  = add_pipe_4[5 ];
assign m_data_6  = add_pipe_4[6 ];
assign m_data_7  = add_pipe_4[7 ];
assign m_data_8  = add_pipe_4[8 ];
assign m_data_9  = add_pipe_4[9 ];
assign m_data_10 = add_pipe_4[10];
assign m_data_11 = add_pipe_4[11];
assign m_data_12 = add_pipe_4[12];
assign m_data_13 = add_pipe_4[13];
assign m_data_14 = add_pipe_4[14];
assign m_data_15 = add_pipe_4[15];
assign m_data_valid = data_valid_ff[14] & data_valid_ff[12];
assign m_data_last  = data_last_ff [12];


    
endmodule