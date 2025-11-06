module conv33_add (
    input         clk         ,
    input         rst         ,

    input         start       ,
    input         stride      ,
    input         en_relu     ,
    input  [15:0] scale       ,
    input  [ 7:0] zero        ,

    input         calc_first  ,
    input         calc_last   ,
    input  [63:0] bias_data   ,
    input         bias_valid  ,
    input         bias_last   ,

    input  [23:0] s_data_0    ,
    input  [23:0] s_data_1    ,
    input  [23:0] s_data_2    ,
    input  [23:0] s_data_3    ,
    input  [23:0] s_data_4    ,
    input  [23:0] s_data_5    ,
    input  [23:0] s_data_6    ,
    input  [23:0] s_data_7    ,
    input  [23:0] s_data_8    ,
    input  [23:0] s_data_9    ,
    input  [23:0] s_data_10   ,
    input  [23:0] s_data_11   ,
    input  [23:0] s_data_12   ,
    input  [23:0] s_data_13   ,
    input  [23:0] s_data_14   ,
    input  [23:0] s_data_15   ,
    input         s_data_valid,
    input         s_data_last ,

    output [7:0]  m_data_0    ,
    output [7:0]  m_data_1    ,
    output [7:0]  m_data_2    ,
    output [7:0]  m_data_3    ,
    output [7:0]  m_data_4    ,
    output [7:0]  m_data_5    ,
    output [7:0]  m_data_6    ,
    output [7:0]  m_data_7    ,
    output [7:0]  m_data_8    ,
    output [7:0]  m_data_9    ,
    output [7:0]  m_data_10   ,
    output [7:0]  m_data_11   ,
    output [7:0]  m_data_12   ,
    output [7:0]  m_data_13   ,
    output [7:0]  m_data_14   ,
    output [7:0]  m_data_15   ,
    output        m_data_valid,
    output        m_data_last 
);
genvar i;
localparam DP = 320;
localparam DW = 32 ;
localparam DP_W = $clog2(DP);

reg [15:0] s_scale;
reg [ 7:0] s_zero ;
reg [63:0] s_bias_data_ping [7:0];
reg [63:0] s_bias_data_pang [7:0];
wire [31:0] s_bias_data [15:0];
reg [ 2:0] bias_cnt;
reg w_bias_ping;
reg r_bias_ping;
reg [7:0] r_bias_ping_ff;

reg [23:0] s_data_0_ff  [1:0];
reg [23:0] s_data_1_ff  [1:0];
reg [23:0] s_data_2_ff  [1:0];
reg [23:0] s_data_3_ff  [1:0];
reg [23:0] s_data_4_ff  [1:0];
reg [23:0] s_data_5_ff  [1:0];
reg [23:0] s_data_6_ff  [1:0];
reg [23:0] s_data_7_ff  [1:0];
reg [23:0] s_data_8_ff  [1:0];
reg [23:0] s_data_9_ff  [1:0];
reg [23:0] s_data_10_ff [1:0];
reg [23:0] s_data_11_ff [1:0];
reg [23:0] s_data_12_ff [1:0];
reg [23:0] s_data_13_ff [1:0];
reg [23:0] s_data_14_ff [1:0];
reg [23:0] s_data_15_ff [1:0];
reg [11:0] s_data_valid_ff  ;
reg [11:0] s_data_last_ff   ;
reg [11:0] calc_last_ff     ;
reg [ 1:0] calc_first_ff    ;

wire [DW - 1:0]   wdata [15:0];
wire              wen         ;
reg  [DP_W - 1:0] waddr       ;
wire              ren         ;
reg  [DP_W - 1:0] raddr       ;
wire [DW - 1:0]   rdata [15:0];

reg [31:0] add_data [15:0];
reg [31:0] add_data_ff  [15:0];
reg [31:0] add_data_2ff [15:0];
wire [48:0] scale_data_0 [15:0];
reg [48:0] scale_data_1 [15:0];
reg [ 7:0] scale_data_2 [15:0];
reg [ 7:0] zero_data  [15:0];
reg [ 7:0] relu_data  [15:0];
reg [15:0] s_scale_ff ;
reg [ 7:0] s_zero_ff  ;
reg [15:0] s_scale_2ff;
reg [ 7:0] s_zero_2ff ;
reg [ 7:0] s_zero_3ff ;
reg [ 7:0] s_zero_4ff ;
always @(posedge clk ) begin
    if(start)begin
        s_scale <= scale;
        s_zero  <= zero ;
    end
end

always @(posedge clk ) begin
    s_data_0_ff[0]  <= s_data_0 ;
    s_data_1_ff[0]  <= s_data_1 ;
    s_data_2_ff[0]  <= s_data_2 ;
    s_data_3_ff[0]  <= s_data_3 ;
    s_data_4_ff[0]  <= s_data_4 ;
    s_data_5_ff[0]  <= s_data_5 ;
    s_data_6_ff[0]  <= s_data_6 ;
    s_data_7_ff[0]  <= s_data_7 ;
    s_data_8_ff[0]  <= s_data_8 ;
    s_data_9_ff[0]  <= s_data_9 ;
    s_data_10_ff[0] <= s_data_10;
    s_data_11_ff[0] <= s_data_11;
    s_data_12_ff[0] <= s_data_12;
    s_data_13_ff[0] <= s_data_13;
    s_data_14_ff[0] <= s_data_14;
    s_data_15_ff[0] <= s_data_15;

    s_data_0_ff[1]  <= s_data_0_ff[0] ;
    s_data_1_ff[1]  <= s_data_1_ff[0] ;
    s_data_2_ff[1]  <= s_data_2_ff[0] ;
    s_data_3_ff[1]  <= s_data_3_ff[0] ;
    s_data_4_ff[1]  <= s_data_4_ff[0] ;
    s_data_5_ff[1]  <= s_data_5_ff[0] ;
    s_data_6_ff[1]  <= s_data_6_ff[0] ;
    s_data_7_ff[1]  <= s_data_7_ff[0] ;
    s_data_8_ff[1]  <= s_data_8_ff[0] ;
    s_data_9_ff[1]  <= s_data_9_ff[0] ;
    s_data_10_ff[1] <= s_data_10_ff[0];
    s_data_11_ff[1] <= s_data_11_ff[0];
    s_data_12_ff[1] <= s_data_12_ff[0];
    s_data_13_ff[1] <= s_data_13_ff[0];
    s_data_14_ff[1] <= s_data_14_ff[0];
    s_data_15_ff[1] <= s_data_15_ff[0];
end

always @(posedge clk ) begin
    if(rst)begin
        s_data_valid_ff <= 12'd0;
        s_data_last_ff  <= 12'd0;
        calc_last_ff    <= 12'd0;
        r_bias_ping_ff  <= 8'd0 ;
        calc_first_ff   <= 2'd0 ;
    end
    else begin
        s_data_valid_ff <= {s_data_valid_ff[10:0], s_data_valid};
        s_data_last_ff  <= {s_data_last_ff[10:0] , s_data_last };
        calc_last_ff    <= {calc_last_ff[10:0]   , calc_last   };
        r_bias_ping_ff  <= {r_bias_ping_ff[6:0] , r_bias_ping };
        calc_first_ff   <= {calc_first_ff[0:0]  , calc_first  };
    end
end

assign ren = s_data_valid;
always @(posedge clk ) begin
    if(rst) begin
        raddr <= {DP_W{1'b0}};
    end
    else begin
        if(ren)begin
            raddr <= raddr + 1'b1;
        end
        else begin
            raddr <= {DP_W{1'b0}};
        end
    end
end

always @(posedge clk ) begin
    if(calc_first_ff[1])begin
        add_data[0 ] <= $signed(s_data_0_ff[1])  + $signed(32'd0);
        add_data[1 ] <= $signed(s_data_1_ff[1])  + $signed(32'd0);
        add_data[2 ] <= $signed(s_data_2_ff[1])  + $signed(32'd0);
        add_data[3 ] <= $signed(s_data_3_ff[1])  + $signed(32'd0);
        add_data[4 ] <= $signed(s_data_4_ff[1])  + $signed(32'd0);
        add_data[5 ] <= $signed(s_data_5_ff[1])  + $signed(32'd0);
        add_data[6 ] <= $signed(s_data_6_ff[1])  + $signed(32'd0);
        add_data[7 ] <= $signed(s_data_7_ff[1])  + $signed(32'd0);
        add_data[8 ] <= $signed(s_data_8_ff[1])  + $signed(32'd0);
        add_data[9 ] <= $signed(s_data_9_ff[1])  + $signed(32'd0);
        add_data[10] <= $signed(s_data_10_ff[1]) + $signed(32'd0);
        add_data[11] <= $signed(s_data_11_ff[1]) + $signed(32'd0);
        add_data[12] <= $signed(s_data_12_ff[1]) + $signed(32'd0);
        add_data[13] <= $signed(s_data_13_ff[1]) + $signed(32'd0);
        add_data[14] <= $signed(s_data_14_ff[1]) + $signed(32'd0);
        add_data[15] <= $signed(s_data_15_ff[1]) + $signed(32'd0);
    end
    else begin
        add_data[0 ] <= $signed(s_data_0_ff[1])  + $signed(rdata[0 ]);
        add_data[1 ] <= $signed(s_data_1_ff[1])  + $signed(rdata[1 ]);
        add_data[2 ] <= $signed(s_data_2_ff[1])  + $signed(rdata[2 ]);
        add_data[3 ] <= $signed(s_data_3_ff[1])  + $signed(rdata[3 ]);
        add_data[4 ] <= $signed(s_data_4_ff[1])  + $signed(rdata[4 ]);
        add_data[5 ] <= $signed(s_data_5_ff[1])  + $signed(rdata[5 ]);
        add_data[6 ] <= $signed(s_data_6_ff[1])  + $signed(rdata[6 ]);
        add_data[7 ] <= $signed(s_data_7_ff[1])  + $signed(rdata[7 ]);
        add_data[8 ] <= $signed(s_data_8_ff[1])  + $signed(rdata[8 ]);
        add_data[9 ] <= $signed(s_data_9_ff[1])  + $signed(rdata[9 ]);
        add_data[10] <= $signed(s_data_10_ff[1]) + $signed(rdata[10]);
        add_data[11] <= $signed(s_data_11_ff[1]) + $signed(rdata[11]);
        add_data[12] <= $signed(s_data_12_ff[1]) + $signed(rdata[12]);
        add_data[13] <= $signed(s_data_13_ff[1]) + $signed(rdata[13]);
        add_data[14] <= $signed(s_data_14_ff[1]) + $signed(rdata[14]);
        add_data[15] <= $signed(s_data_15_ff[1]) + $signed(rdata[15]);
    end
end
assign wdata[0 ] = add_data[0 ];
assign wdata[1 ] = add_data[1 ];
assign wdata[2 ] = add_data[2 ];
assign wdata[3 ] = add_data[3 ];
assign wdata[4 ] = add_data[4 ];
assign wdata[5 ] = add_data[5 ];
assign wdata[6 ] = add_data[6 ];
assign wdata[7 ] = add_data[7 ];
assign wdata[8 ] = add_data[8 ];
assign wdata[9 ] = add_data[9 ];
assign wdata[10] = add_data[10];
assign wdata[11] = add_data[11];
assign wdata[12] = add_data[12];
assign wdata[13] = add_data[13];
assign wdata[14] = add_data[14];
assign wdata[15] = add_data[15];

assign wen = s_data_valid_ff[2];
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
        bias_cnt <= 3'd0;
    end
    else begin
        if(bias_valid)begin
            bias_cnt <= bias_cnt + 3'd1;
        end
        else begin
            bias_cnt <= 3'd0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        w_bias_ping <= 1'b0;
    end
    else begin
        if(start)begin
            w_bias_ping <= 1'b0;
        end
        else begin
            if(bias_last)begin
                w_bias_ping <= !w_bias_ping;
            end
        end
    end
end

always @(posedge clk ) begin
    if(bias_valid)begin
        if(w_bias_ping == 1'b0)begin
            s_bias_data_ping[bias_cnt] <= bias_data;
        end
        else begin
            s_bias_data_pang[bias_cnt] <= bias_data;
        end
        
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_bias_ping <= 1'b0;
    end
    else begin
        if(start)begin
            r_bias_ping <= 1'b0;
        end
        else begin
            if(calc_last & s_data_last)begin
                r_bias_ping <= !r_bias_ping;
            end
        end
    end
end

assign s_bias_data[0 ] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[0][31: 0] : s_bias_data_pang[0][31: 0];
assign s_bias_data[1 ] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[0][63:32] : s_bias_data_pang[0][63:32];
assign s_bias_data[2 ] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[1][31: 0] : s_bias_data_pang[1][31: 0];
assign s_bias_data[3 ] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[1][63:32] : s_bias_data_pang[1][63:32];
assign s_bias_data[4 ] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[2][31: 0] : s_bias_data_pang[2][31: 0];
assign s_bias_data[5 ] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[2][63:32] : s_bias_data_pang[2][63:32];
assign s_bias_data[6 ] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[3][31: 0] : s_bias_data_pang[3][31: 0];
assign s_bias_data[7 ] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[3][63:32] : s_bias_data_pang[3][63:32];
assign s_bias_data[8 ] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[4][31: 0] : s_bias_data_pang[4][31: 0];
assign s_bias_data[9 ] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[4][63:32] : s_bias_data_pang[4][63:32];
assign s_bias_data[10] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[5][31: 0] : s_bias_data_pang[5][31: 0];
assign s_bias_data[11] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[5][63:32] : s_bias_data_pang[5][63:32];
assign s_bias_data[12] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[6][31: 0] : s_bias_data_pang[6][31: 0];
assign s_bias_data[13] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[6][63:32] : s_bias_data_pang[6][63:32];
assign s_bias_data[14] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[7][31: 0] : s_bias_data_pang[7][31: 0];
assign s_bias_data[15] = r_bias_ping_ff[7] == 1'b0 ? s_bias_data_ping[7][63:32] : s_bias_data_pang[7][63:32];


always @(posedge clk ) begin
    s_scale_ff  <= s_scale    ;
    s_scale_2ff <= s_scale_ff ;

    s_zero_ff   <= s_zero    ;
    s_zero_2ff  <= s_zero_ff ;
    s_zero_3ff  <= s_zero_2ff;
    s_zero_4ff  <= s_zero_3ff;
end

generate
    for (i = 0; i < 16; i = i + 1) begin : MUL
        mult_gen_1 mul (
          .CLK(clk),  // input wire CLK
          .A(add_data[i]),      // input wire [31 : 0] A
          .B({1'b0, s_scale_2ff}),      // input wire [16 : 0] B
          .P(scale_data_0[i])      // output wire [48 : 0] P
        );
    end
endgenerate

generate
    for (i = 0; i < 16; i = i + 1) begin : BIAS_ZERO
        always @(posedge clk ) begin
            scale_data_1[i] <= $signed(scale_data_0[i]) + $signed(s_bias_data[i]);
            zero_data[i]    <= scale_data_2[i];
        end 
    end
endgenerate

// generate
//     for (i = 0; i < 16; i = i+1) begin
//         always @(posedge clk ) begin : SCALE_2
//             if(scale_data_1[i][48] & (!en_relu))begin //这里是为了不再额外去修改其他3*3的指令特地做的取反，所以看起来和1*1卷积相应位置的判断不同
//                 scale_data_2[i] <= 49'd0;
//             end
//             else begin
//                 scale_data_2[i] <= scale_data_1[i];
//             end
//         end
//     end
// endgenerate

// generate
//     for (i = 0; i < 16; i = i+1) begin
//         always @(posedge clk ) begin : SCALE_2
//             scale_data_2[i] <= scale_data_1[i];
//         end
//     end
// endgenerate

generate
    for (i = 0; i < 16; i = i+1) begin
        always @(posedge clk ) begin : SCALE_2
            if(scale_data_1[i][48])begin 
                scale_data_2[i] <= 8'd0;
            end
            else begin
                if(scale_data_1[i][47:16] >= 8'd255)begin
                    scale_data_2[i] <= 8'd255;
                end
                else begin
                    scale_data_2[i] <= scale_data_1[i][23:16] + scale_data_1[i][15];
                end
            end
        end
    end
endgenerate

// generate
//     for (i = 0; i < 16; i = i+1) begin
//         always @(posedge clk ) begin : RELU
//             if(($signed(zero_data[i][47:16]) < ($signed({1'b0, s_zero_3ff}))) & (!en_relu))begin
//                 relu_data[i] <= s_zero_3ff;
//             end
//             else begin
//                 if(zero_data[i][48])begin
//                     relu_data[i] <= 8'd0;
//                 end
//                 else if(zero_data[i][47:16] >= 8'd255)begin
//                     relu_data[i] <= 8'd255;
//                 end
//                 else begin
//                     relu_data[i] <= zero_data[i][23:16] + zero_data[i][15];
//                 end
//             end
//         end
//     end
// endgenerate

generate
    for (i = 0; i < 16; i = i+1) begin
        always @(posedge clk ) begin : RELU
            if((zero_data[i] < s_zero_3ff) & (!en_relu))begin
                relu_data[i] <= s_zero_3ff;
            end
            else begin
                relu_data[i] <= zero_data[i];
            end
        end
    end
endgenerate

assign m_data_0  = relu_data[0 ];
assign m_data_1  = relu_data[1 ];
assign m_data_2  = relu_data[2 ];
assign m_data_3  = relu_data[3 ];
assign m_data_4  = relu_data[4 ];
assign m_data_5  = relu_data[5 ];
assign m_data_6  = relu_data[6 ];
assign m_data_7  = relu_data[7 ];
assign m_data_8  = relu_data[8 ];
assign m_data_9  = relu_data[9 ];
assign m_data_10 = relu_data[10];
assign m_data_11 = relu_data[11];
assign m_data_12 = relu_data[12];
assign m_data_13 = relu_data[13];
assign m_data_14 = relu_data[14];
assign m_data_15 = relu_data[15];
assign m_data_valid = s_data_valid_ff[11] & calc_last_ff[11];
assign m_data_last  = stride ? s_data_last_ff [10] & calc_last_ff[10] : s_data_last_ff [11] & calc_last_ff[11];

generate
    for (i = 0; i < 16; i = i+1) begin
        spram #(
            .DP (DP),
            .DW (DW) 
        ) spram_inst (
            .clk      (clk      ),
            .wdata    (wdata[i] ),
            .wen      (wen      ),
            .waddr    (waddr    ),
            .ren      (ren      ),
            .raddr    (raddr    ),
            .rdata    (rdata[i] )
        );
    end
endgenerate
    
endmodule