module conv_mul (
    input         clk,
    input  [7:0]  a  ,
    input  [7:0]  b  ,
    input  [7:0]  c  ,
    output [15:0] p_a,
    output [15:0] p_b    
);

reg [7:0] a_ff;
reg [7:0] b_ff;
reg       a_sign_ff;
reg       b_sign_ff;
reg [7:0] c_ff;

reg [23:0] mul_a;
reg [7:0]  mul_b;
reg        a_sign_2ff;
reg        b_sign_2ff;

reg [23:0] mul_a_ff;
reg [7:0]  mul_b_ff;
reg        a_sign_3ff;
reg        b_sign_3ff;

reg [23:0] mul_a_2ff;
reg [7:0]  mul_b_2ff;
reg        a_sign_4ff;
reg        b_sign_4ff;

reg [31:0] mul_out;
reg [31:0] mul_out_ff;
reg        a_sign_5ff;
reg        b_sign_5ff;
reg        a_sign_6ff;
reg        b_sign_6ff;

reg [15:0] s_p_a;
reg [15:0] s_p_b;
//-128转为-127会带来一点误差，后期看效果决定是否修改
always @(posedge clk ) begin
    if(a[7])begin
        if(a == 8'b1000_0000)begin
            a_ff <= 8'b0111_1111;
        end
        else begin
            a_ff <= (~a[6:0]) + 1'b1;
        end
        // a_ff <= (~a[6:0]) + 1'b1;
        a_ff[7] <= 1'b0;
        a_sign_ff <= c != 8'b0;
    end
    else begin
        a_ff <= a[6:0];
        a_sign_ff <= 1'b0;
    end
end

always @(posedge clk ) begin
    if(b[7])begin
        if(b == 8'b1000_0000)begin
            b_ff <= 8'b0111_1111;
        end
        else begin
            b_ff <= (~b[6:0]) + 1'b1;
        end
        // b_ff <= (~b[6:0]) + 1'b1;
        b_ff[7] <= 1'b0;
        b_sign_ff <= c != 8'b0;
    end
    else begin
        b_ff <= b[6:0];
        b_sign_ff <= 1'b0;
    end
end

always @(posedge clk ) begin
    c_ff <= c;

    mul_a <= {b_ff, 8'd0, a_ff};
    mul_b <= c_ff;

    mul_a_ff <= mul_a;
    mul_b_ff <= mul_b;

    mul_a_2ff <= mul_a_ff;
    mul_b_2ff <= mul_b_ff;

    mul_out <= mul_a_2ff * mul_b_2ff;
end

always @(posedge clk ) begin
    a_sign_2ff <= a_sign_ff;
    a_sign_3ff <= a_sign_2ff;
    a_sign_4ff <= a_sign_3ff;
    a_sign_5ff <= a_sign_4ff;
    a_sign_6ff <= a_sign_5ff;

    b_sign_2ff <= b_sign_ff;
    b_sign_3ff <= b_sign_2ff;
    b_sign_4ff <= b_sign_3ff;
    b_sign_5ff <= b_sign_4ff;
    b_sign_6ff <= b_sign_5ff;

    mul_out_ff <= mul_out;
end

always @(posedge clk ) begin
    if(a_sign_6ff)begin
        s_p_a <= (~mul_out_ff[14:0]) + 1'b1;
        s_p_a[15] <= 1'b1;
    end
    else begin
        s_p_a <= mul_out_ff[15:0];
    end
end

always @(posedge clk ) begin
    if(b_sign_6ff)begin
        s_p_b <= (~mul_out_ff[30:16]) + 1'b1;
        s_p_b[15] <= 1'b1;
    end
    else begin
        s_p_b <= mul_out_ff[31:16];
    end
end

assign p_a = s_p_a;
assign p_b = s_p_b;
    
endmodule