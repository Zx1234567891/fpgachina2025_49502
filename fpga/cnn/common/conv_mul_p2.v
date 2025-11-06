(* use_dsp = "yes" *) module conv_mul_2 (
    input         clk,
    input  [7:0]  a  ,
    input  [7:0]  b  ,
    input  [7:0]  c  ,
    output [15:0] p_a,
    output [15:0] p_b    
);

reg [7:0] a_ff;
reg [7:0] b_ff;
reg [7:0] c_1_ff;
reg [7:0] c_2_ff;

reg [7:0] mul_a;
reg [7:0] mul_b;
reg [7:0] mul_c_1;
reg [7:0] mul_c_2;

reg [7:0] mul_a_ff;
reg [7:0] mul_b_ff;
reg [7:0] mul_c_1_ff;
reg [7:0] mul_c_2_ff;

reg [7:0] mul_a_2ff;
reg [7:0] mul_b_2ff;
reg [7:0] mul_c_1_2ff;
reg [7:0] mul_c_2_2ff;

reg [15:0] mul_out_1;
reg [15:0] mul_out_2;
reg [15:0] mul_out_1_ff;
reg [15:0] mul_out_2_ff;

reg [15:0] s_p_a;
reg [15:0] s_p_b;
always @(posedge clk ) begin
    a_ff <= a;
end

always @(posedge clk ) begin
    b_ff <= b;
end

always @(posedge clk ) begin
    c_1_ff <= c;
    c_2_ff <= c;

    mul_a <= a_ff;
    mul_b <= b_ff;
    mul_c_1 <= c_1_ff;
    mul_c_2 <= c_2_ff;

    mul_a_ff <= mul_a;
    mul_b_ff <= mul_b;
    mul_c_1_ff <= mul_c_1;
    mul_c_2_ff <= mul_c_2;

    mul_a_2ff <= mul_a_ff;
    mul_b_2ff <= mul_b_ff;
    mul_c_1_2ff <= mul_c_1_ff;
    mul_c_2_2ff <= mul_c_2_ff;

    mul_out_1 <= $signed(mul_a_2ff) * $signed(mul_c_1_2ff);
    mul_out_2 <= $signed(mul_b_2ff) * $signed(mul_c_2_2ff);
end

always @(posedge clk ) begin
    mul_out_1_ff <= mul_out_1;
    mul_out_2_ff <= mul_out_2;
end

always @(posedge clk ) begin
    s_p_a <= mul_out_1_ff;
end

always @(posedge clk ) begin
    s_p_b <= mul_out_2_ff;
end

assign p_a = s_p_a;
assign p_b = s_p_b;
    
endmodule