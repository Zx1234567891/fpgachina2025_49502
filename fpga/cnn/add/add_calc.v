module add_calc (
    input          clk         ,
    input          rst         ,

    input          start       ,

    input  [15:0]  scale_0     ,
    input  [15:0]  scale_1     ,
    input  [31:0]  scale_2     ,
    input  [ 7:0]  zero_0      ,
    input  [ 7:0]  zero_1      ,

    input  [127:0] s_data_0    ,
    input  [127:0] s_data_1    ,
    input          s_data_valid,
    input          s_data_last ,

    output [127:0] m_data      ,
    output         m_data_valid,
    output         m_data_last  
);

genvar i;

reg [15:0] s_scale_0 [2:0];
reg [15:0] s_scale_1 [2:0];
reg [31:0] s_scale_2 [3:0];
reg [ 7:0] s_zero_0 ;
reg [ 7:0] s_zero_1 ;

reg [7:0] pipe_1_0 [15:0];
reg [7:0] pipe_1_1 [15:0];

reg [7:0] pipe_1_0_ff [15:0];
reg [7:0] pipe_1_1_ff [15:0];

reg [7:0] pipe_1_0_2ff [15:0];
reg [7:0] pipe_1_1_2ff [15:0];

reg [23:0] pipe_2_0 [15:0];
reg [23:0] pipe_2_1 [15:0];

reg [23:0] pipe_2_0_ff [15:0];
reg [23:0] pipe_2_1_ff [15:0];

reg [24:0] pipe_3 [15:0];

reg [24:0] pipe_3_ff  [15:0];
reg [24:0] pipe_3_2ff [15:0];
reg [24:0] pipe_3_3ff [15:0];

wire [56:0] pipe_4  [15:0];
// reg [56:0] pipe_4_ff [15:0];

reg [7:0]  pipe_5  [15:0];

reg [11:0] s_data_valid_ff;
reg [11:0] s_data_last_ff ;

reg [127:0] m_data_r;

always @(posedge clk ) begin
    if(start)begin
        s_scale_0[0] <= scale_0;
        s_scale_1[0] <= scale_1;
        s_scale_2[0] <= scale_2;
        s_zero_0     <= zero_0 ;
        s_zero_1     <= zero_1 ;
    end
end

always @(posedge clk ) begin
    s_scale_0[1] <= s_scale_0[0];
    s_scale_1[1] <= s_scale_1[0];
    s_scale_2[1] <= s_scale_2[0];

    s_scale_0[2] <= s_scale_0[1];
    s_scale_1[2] <= s_scale_1[1];
    s_scale_2[2] <= s_scale_2[1];
    s_scale_2[3] <= s_scale_2[2];
end

generate
    for (i = 0; i < 16; i = i+1) begin: PIPE_1
        always @(posedge clk ) begin 
            if(s_data_0[i*8 +: 8] < s_zero_0)begin
                pipe_1_0[i] <= 8'd0;
            end
            else begin
                pipe_1_0[i] <= s_data_0[i*8 +: 8] - s_zero_0;
            end
            if(s_data_1[i*8 +: 8] < s_zero_1)begin
                pipe_1_1[i] <= 8'd0;
            end
            else begin
                pipe_1_1[i] <= s_data_1[i*8 +: 8] - s_zero_1;
            end
            pipe_1_0_ff[i] <= pipe_1_0[i];
            pipe_1_1_ff[i] <= pipe_1_1[i];

            pipe_1_0_2ff[i] <= pipe_1_0_ff[i];
            pipe_1_1_2ff[i] <= pipe_1_1_ff[i];
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i+1) begin: PIPE_2
        always @(posedge clk ) begin 
            pipe_2_0[i] <= pipe_1_0_2ff[i] * s_scale_0[2];
            pipe_2_1[i] <= pipe_1_1_2ff[i] * s_scale_1[2];

            pipe_2_0_ff[i] <= pipe_2_0[i];
            pipe_2_1_ff[i] <= pipe_2_1[i];
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i+1) begin: PIPE_3
        always @(posedge clk ) begin 
            pipe_3[i] <= pipe_2_0_ff[i] + pipe_2_1_ff[i];

            pipe_3_ff [i] <= pipe_3[i]    ;
            pipe_3_2ff[i] <= pipe_3_ff[i] ;
            pipe_3_3ff[i] <= pipe_3_2ff[i];
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i+1) begin: PIPE_4
        // always @(posedge clk ) begin 
        //     pipe_4[i] <= pipe_3_3ff[i] * s_scale_2[3];
        //     pipe_4_ff[i] <= pipe_4[i];
        // end
        mult_gen_0 mul_25_32 (
          .CLK(clk),  // input wire CLK
          .A(pipe_3[i]),      // input wire [24 : 0] A
          .B(s_scale_2[3]),      // input wire [31 : 0] B
          .P(pipe_4[i])      // output wire [56 : 0] P
        );
    end
endgenerate

generate
    for (i = 0; i < 16; i = i+1) begin: PIPE_5
        always @(posedge clk ) begin 
            if((|pipe_4[i][56:40]) || (&pipe_4[i][39:32]))begin
                pipe_5[i] <= 8'd255;
            end
            else begin
                pipe_5[i] <= pipe_4[i][39:32] + pipe_4[i][31];
            end
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i+1) begin : OUT
        always @(*) begin 
            m_data_r[i*8 +: 8] = pipe_5[i];
        end
    end
endgenerate

assign m_data = m_data_r;

always @(posedge clk ) begin
    if(rst)begin
        s_data_valid_ff <= 12'd0;
        s_data_last_ff  <= 12'd0;
    end
    else begin
        s_data_valid_ff <= {s_data_valid_ff[10:0], s_data_valid};
        s_data_last_ff  <= {s_data_last_ff [10:0], s_data_last };
    end
end

assign m_data_valid = s_data_valid_ff[11];
assign m_data_last  = s_data_last_ff [11];
    
endmodule