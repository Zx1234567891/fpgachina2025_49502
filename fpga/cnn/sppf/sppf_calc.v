module sppf_calc (
    input          clk         ,
    input          rst         ,

    input  [127:0] s_data_0    ,
    input  [127:0] s_data_1    ,
    input  [127:0] s_data_2    ,
    input  [127:0] s_data_3    ,
    input  [127:0] s_data_4    ,
    input          s_data_valid,
    input          s_data_last ,

    output [127:0] m_data      ,
    output         m_data_valid,
    output         m_data_last    
);

genvar i;

reg [127:0] data_0_ff_0;
reg [127:0] data_1_ff_0;
reg [127:0] data_2_ff_0;
reg [127:0] data_3_ff_0;
reg [127:0] data_4_ff_0;

reg [127:0] data_0_ff_1;
reg [127:0] data_1_ff_1;
reg [127:0] data_2_ff_1;
reg [127:0] data_3_ff_1;
reg [127:0] data_4_ff_1;

reg [127:0] data_0_ff_2;
reg [127:0] data_1_ff_2;
reg [127:0] data_2_ff_2;
reg [127:0] data_3_ff_2;
reg [127:0] data_4_ff_2;

reg [127:0] data_0_ff_3;
reg [127:0] data_1_ff_3;
reg [127:0] data_2_ff_3;
reg [127:0] data_3_ff_3;
reg [127:0] data_4_ff_3;

reg [127:0] data_0_ff_4;
reg [127:0] data_1_ff_4;
reg [127:0] data_2_ff_4;
reg [127:0] data_3_ff_4;
reg [127:0] data_4_ff_4;

wire [7:0] data_0_0 [15:0];
wire [7:0] data_0_1 [15:0];
wire [7:0] data_0_2 [15:0];
wire [7:0] data_0_3 [15:0];
wire [7:0] data_0_4 [15:0];
wire [7:0] data_1_0 [15:0];
wire [7:0] data_1_1 [15:0];
wire [7:0] data_1_2 [15:0];
wire [7:0] data_1_3 [15:0];
wire [7:0] data_1_4 [15:0];
wire [7:0] data_2_0 [15:0];
wire [7:0] data_2_1 [15:0];
wire [7:0] data_2_2 [15:0];
wire [7:0] data_2_3 [15:0];
wire [7:0] data_2_4 [15:0];
wire [7:0] data_3_0 [15:0];
wire [7:0] data_3_1 [15:0];
wire [7:0] data_3_2 [15:0];
wire [7:0] data_3_3 [15:0];
wire [7:0] data_3_4 [15:0];
wire [7:0] data_4_0 [15:0];
wire [7:0] data_4_1 [15:0];
wire [7:0] data_4_2 [15:0];
wire [7:0] data_4_3 [15:0];
wire [7:0] data_4_4 [15:0];

reg [4:0] cond_0_pipe_0[15:0];
reg [4:0] cond_1_pipe_0[15:0];
reg [4:0] cond_2_pipe_0[15:0];
reg [4:0] cond_3_pipe_0[15:0];
reg [4:0] cond_4_pipe_0[15:0];

reg [7:0] data_0_0_pipe_0 [15:0];
reg [7:0] data_0_1_pipe_0 [15:0];
reg [7:0] data_0_2_pipe_0 [15:0];
reg [7:0] data_0_3_pipe_0 [15:0];
reg [7:0] data_0_4_pipe_0 [15:0];
reg [7:0] data_1_0_pipe_0 [15:0];
reg [7:0] data_1_1_pipe_0 [15:0];
reg [7:0] data_1_2_pipe_0 [15:0];
reg [7:0] data_1_3_pipe_0 [15:0];
reg [7:0] data_1_4_pipe_0 [15:0];
reg [7:0] data_2_0_pipe_0 [15:0];
reg [7:0] data_2_1_pipe_0 [15:0];
reg [7:0] data_2_2_pipe_0 [15:0];
reg [7:0] data_2_3_pipe_0 [15:0];
reg [7:0] data_2_4_pipe_0 [15:0];
reg [7:0] data_3_0_pipe_0 [15:0];
reg [7:0] data_3_1_pipe_0 [15:0];
reg [7:0] data_3_2_pipe_0 [15:0];
reg [7:0] data_3_3_pipe_0 [15:0];
reg [7:0] data_3_4_pipe_0 [15:0];
reg [7:0] data_4_0_pipe_0 [15:0];
reg [7:0] data_4_1_pipe_0 [15:0];
reg [7:0] data_4_2_pipe_0 [15:0];
reg [7:0] data_4_3_pipe_0 [15:0];
reg [7:0] data_4_4_pipe_0 [15:0];

reg [7:0] data_0_max [15:0];
reg [7:0] data_1_max [15:0];
reg [7:0] data_2_max [15:0];
reg [7:0] data_3_max [15:0];
reg [7:0] data_4_max [15:0];

reg [7:0] data_0_max_ff [15:0];
reg [7:0] data_1_max_ff [15:0];
reg [7:0] data_2_max_ff [15:0];
reg [7:0] data_3_max_ff [15:0];
reg [7:0] data_4_max_ff [15:0];
reg [4:0] cond_pipe_1   [15:0];

reg [7:0] data_max [15:0];

reg [127:0] m_data_r;
reg [9:0] s_data_valid_ff;
reg [4:0] s_data_last_ff ;


always @(posedge clk ) begin
    data_0_ff_0 <= s_data_0   ;
    data_1_ff_0 <= s_data_1   ;
    data_2_ff_0 <= s_data_2   ;
    data_3_ff_0 <= s_data_3   ;
    data_4_ff_0 <= s_data_4   ;

    data_0_ff_1 <= data_0_ff_0;
    data_1_ff_1 <= data_1_ff_0;
    data_2_ff_1 <= data_2_ff_0;
    data_3_ff_1 <= data_3_ff_0;
    data_4_ff_1 <= data_4_ff_0;

    data_0_ff_2 <= data_0_ff_1;
    data_1_ff_2 <= data_1_ff_1;
    data_2_ff_2 <= data_2_ff_1;
    data_3_ff_2 <= data_3_ff_1;
    data_4_ff_2 <= data_4_ff_1;

    data_0_ff_3 <= data_0_ff_2;
    data_1_ff_3 <= data_1_ff_2;
    data_2_ff_3 <= data_2_ff_2;
    data_3_ff_3 <= data_3_ff_2;
    data_4_ff_3 <= data_4_ff_2;

    data_0_ff_4 <= data_0_ff_3;
    data_1_ff_4 <= data_1_ff_3;
    data_2_ff_4 <= data_2_ff_3;
    data_3_ff_4 <= data_3_ff_3;
    data_4_ff_4 <= data_4_ff_3;
end

generate
    for (i = 0; i < 16; i = i+1) begin: DATA_IN
        assign data_0_0[i] = data_0_ff_0[i*8 +: 8];
        assign data_0_1[i] = data_0_ff_1[i*8 +: 8];
        assign data_0_2[i] = data_0_ff_2[i*8 +: 8];
        assign data_0_3[i] = data_0_ff_3[i*8 +: 8];
        assign data_0_4[i] = data_0_ff_4[i*8 +: 8];

        assign data_1_0[i] = data_1_ff_0[i*8 +: 8];
        assign data_1_1[i] = data_1_ff_1[i*8 +: 8];
        assign data_1_2[i] = data_1_ff_2[i*8 +: 8];
        assign data_1_3[i] = data_1_ff_3[i*8 +: 8];
        assign data_1_4[i] = data_1_ff_4[i*8 +: 8];

        assign data_2_0[i] = data_2_ff_0[i*8 +: 8];
        assign data_2_1[i] = data_2_ff_1[i*8 +: 8];
        assign data_2_2[i] = data_2_ff_2[i*8 +: 8];
        assign data_2_3[i] = data_2_ff_3[i*8 +: 8];
        assign data_2_4[i] = data_2_ff_4[i*8 +: 8];

        assign data_3_0[i] = data_3_ff_0[i*8 +: 8];
        assign data_3_1[i] = data_3_ff_1[i*8 +: 8];
        assign data_3_2[i] = data_3_ff_2[i*8 +: 8];
        assign data_3_3[i] = data_3_ff_3[i*8 +: 8];
        assign data_3_4[i] = data_3_ff_4[i*8 +: 8];

        assign data_4_0[i] = data_4_ff_0[i*8 +: 8];
        assign data_4_1[i] = data_4_ff_1[i*8 +: 8];
        assign data_4_2[i] = data_4_ff_2[i*8 +: 8];
        assign data_4_3[i] = data_4_ff_3[i*8 +: 8];
        assign data_4_4[i] = data_4_ff_4[i*8 +: 8];
    end
endgenerate

generate
    for (i = 0; i < 16; i = i + 1) begin : DATA_PIPE_0
        always @(posedge clk ) begin
            data_0_0_pipe_0[i] <= data_0_0[i]; 
            data_0_1_pipe_0[i] <= data_0_1[i]; 
            data_0_2_pipe_0[i] <= data_0_2[i]; 
            data_0_3_pipe_0[i] <= data_0_3[i]; 
            data_0_4_pipe_0[i] <= data_0_4[i]; 
            data_1_0_pipe_0[i] <= data_1_0[i]; 
            data_1_1_pipe_0[i] <= data_1_1[i]; 
            data_1_2_pipe_0[i] <= data_1_2[i]; 
            data_1_3_pipe_0[i] <= data_1_3[i]; 
            data_1_4_pipe_0[i] <= data_1_4[i]; 
            data_2_0_pipe_0[i] <= data_2_0[i]; 
            data_2_1_pipe_0[i] <= data_2_1[i]; 
            data_2_2_pipe_0[i] <= data_2_2[i]; 
            data_2_3_pipe_0[i] <= data_2_3[i]; 
            data_2_4_pipe_0[i] <= data_2_4[i]; 
            data_3_0_pipe_0[i] <= data_3_0[i]; 
            data_3_1_pipe_0[i] <= data_3_1[i]; 
            data_3_2_pipe_0[i] <= data_3_2[i]; 
            data_3_3_pipe_0[i] <= data_3_3[i]; 
            data_3_4_pipe_0[i] <= data_3_4[i]; 
            data_4_0_pipe_0[i] <= data_4_0[i]; 
            data_4_1_pipe_0[i] <= data_4_1[i]; 
            data_4_2_pipe_0[i] <= data_4_2[i]; 
            data_4_3_pipe_0[i] <= data_4_3[i]; 
            data_4_4_pipe_0[i] <= data_4_4[i]; 
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i + 1) begin : COND_PIPE_0
        always @(posedge clk ) begin
            //0
            if((data_0_0[i] >= data_0_1[i]) && (data_0_0[i] >= data_0_2[i]) && (data_0_0[i] >= data_0_3[i]) && (data_0_0[i] >= data_0_4[i]))begin
                cond_0_pipe_0[i][0] <= 1'b1;
            end
            else begin
                cond_0_pipe_0[i][0] <= 1'b0;
            end

            if((data_0_1[i] >= data_0_0[i]) && (data_0_1[i] >= data_0_2[i]) && (data_0_1[i] >= data_0_3[i]) && (data_0_1[i] >= data_0_4[i]))begin
                cond_0_pipe_0[i][1] <= 1'b1;
            end
            else begin
                cond_0_pipe_0[i][1] <= 1'b0;
            end

            if((data_0_2[i] >= data_0_0[i]) && (data_0_2[i] >= data_0_1[i]) && (data_0_2[i] >= data_0_3[i]) && (data_0_2[i] >= data_0_4[i]))begin
                cond_0_pipe_0[i][2] <= 1'b1;
            end
            else begin
                cond_0_pipe_0[i][2] <= 1'b0;
            end

            if((data_0_3[i] >= data_0_0[i]) && (data_0_3[i] >= data_0_1[i]) && (data_0_3[i] >= data_0_2[i]) && (data_0_3[i] >= data_0_4[i]))begin
                cond_0_pipe_0[i][3] <= 1'b1;
            end
            else begin
                cond_0_pipe_0[i][3] <= 1'b0;
            end

            if((data_0_4[i] >= data_0_0[i]) && (data_0_4[i] >= data_0_1[i]) && (data_0_4[i] >= data_0_2[i]) && (data_0_4[i] >= data_0_3[i]))begin
                cond_0_pipe_0[i][4] <= 1'b1;
            end
            else begin
                cond_0_pipe_0[i][4] <= 1'b0;
            end

            //1
            if((data_1_0[i] >= data_1_1[i]) && (data_1_0[i] >= data_1_2[i]) && (data_1_0[i] >= data_1_3[i]) && (data_1_0[i] >= data_1_4[i]))begin
                cond_1_pipe_0[i][0] <= 1'b1;
            end
            else begin
                cond_1_pipe_0[i][0] <= 1'b0;
            end

            if((data_1_1[i] >= data_1_0[i]) && (data_1_1[i] >= data_1_2[i]) && (data_1_1[i] >= data_1_3[i]) && (data_1_1[i] >= data_1_4[i]))begin
                cond_1_pipe_0[i][1] <= 1'b1;
            end
            else begin
                cond_1_pipe_0[i][1] <= 1'b0;
            end

            if((data_1_2[i] >= data_1_0[i]) && (data_1_2[i] >= data_1_1[i]) && (data_1_2[i] >= data_1_3[i]) && (data_1_2[i] >= data_1_4[i]))begin
                cond_1_pipe_0[i][2] <= 1'b1;
            end
            else begin
                cond_1_pipe_0[i][2] <= 1'b0;
            end

            if((data_1_3[i] >= data_1_0[i]) && (data_1_3[i] >= data_1_1[i]) && (data_1_3[i] >= data_1_2[i]) && (data_1_3[i] >= data_1_4[i]))begin
                cond_1_pipe_0[i][3] <= 1'b1;
            end
            else begin
                cond_1_pipe_0[i][3] <= 1'b0;
            end

            if((data_1_4[i] >= data_1_0[i]) && (data_1_4[i] >= data_1_1[i]) && (data_1_4[i] >= data_1_2[i]) && (data_1_4[i] >= data_1_3[i]))begin
                cond_1_pipe_0[i][4] <= 1'b1;
            end
            else begin
                cond_1_pipe_0[i][4] <= 1'b0;
            end

            //2
            if((data_2_0[i] >= data_2_1[i]) && (data_2_0[i] >= data_2_2[i]) && (data_2_0[i] >= data_2_3[i]) && (data_2_0[i] >= data_2_4[i]))begin
                cond_2_pipe_0[i][0] <= 1'b1;
            end
            else begin
                cond_2_pipe_0[i][0] <= 1'b0;
            end

            if((data_2_1[i] >= data_2_0[i]) && (data_2_1[i] >= data_2_2[i]) && (data_2_1[i] >= data_2_3[i]) && (data_2_1[i] >= data_2_4[i]))begin
                cond_2_pipe_0[i][1] <= 1'b1;
            end
            else begin
                cond_2_pipe_0[i][1] <= 1'b0;
            end

            if((data_2_2[i] >= data_2_0[i]) && (data_2_2[i] >= data_2_1[i]) && (data_2_2[i] >= data_2_3[i]) && (data_2_2[i] >= data_2_4[i]))begin
                cond_2_pipe_0[i][2] <= 1'b1;
            end
            else begin
                cond_2_pipe_0[i][2] <= 1'b0;
            end

            if((data_2_3[i] >= data_2_0[i]) && (data_2_3[i] >= data_2_1[i]) && (data_2_3[i] >= data_2_2[i]) && (data_2_3[i] >= data_2_4[i]))begin
                cond_2_pipe_0[i][3] <= 1'b1;
            end
            else begin
                cond_2_pipe_0[i][3] <= 1'b0;
            end

            if((data_2_4[i] >= data_2_0[i]) && (data_2_4[i] >= data_2_1[i]) && (data_2_4[i] >= data_2_2[i]) && (data_2_4[i] >= data_2_3[i]))begin
                cond_2_pipe_0[i][4] <= 1'b1;
            end
            else begin
                cond_2_pipe_0[i][4] <= 1'b0;
            end

            //3
            if((data_3_0[i] >= data_3_1[i]) && (data_3_0[i] >= data_3_2[i]) && (data_3_0[i] >= data_3_3[i]) && (data_3_0[i] >= data_3_4[i]))begin
                cond_3_pipe_0[i][0] <= 1'b1;
            end
            else begin
                cond_3_pipe_0[i][0] <= 1'b0;
            end

            if((data_3_1[i] >= data_3_0[i]) && (data_3_1[i] >= data_3_2[i]) && (data_3_1[i] >= data_3_3[i]) && (data_3_1[i] >= data_3_4[i]))begin
                cond_3_pipe_0[i][1] <= 1'b1;
            end
            else begin
                cond_3_pipe_0[i][1] <= 1'b0;
            end

            if((data_3_2[i] >= data_3_0[i]) && (data_3_2[i] >= data_3_1[i]) && (data_3_2[i] >= data_3_3[i]) && (data_3_2[i] >= data_3_4[i]))begin
                cond_3_pipe_0[i][2] <= 1'b1;
            end
            else begin
                cond_3_pipe_0[i][2] <= 1'b0;
            end

            if((data_3_3[i] >= data_3_0[i]) && (data_3_3[i] >= data_3_1[i]) && (data_3_3[i] >= data_3_2[i]) && (data_3_3[i] >= data_3_4[i]))begin
                cond_3_pipe_0[i][3] <= 1'b1;
            end
            else begin
                cond_3_pipe_0[i][3] <= 1'b0;
            end

            if((data_3_4[i] >= data_3_0[i]) && (data_3_4[i] >= data_3_1[i]) && (data_3_4[i] >= data_3_2[i]) && (data_3_4[i] >= data_3_3[i]))begin
                cond_3_pipe_0[i][4] <= 1'b1;
            end
            else begin
                cond_3_pipe_0[i][4] <= 1'b0;
            end

            //4
            if((data_4_0[i] >= data_4_1[i]) && (data_4_0[i] >= data_4_2[i]) && (data_4_0[i] >= data_4_3[i]) && (data_4_0[i] >= data_4_4[i]))begin
                cond_4_pipe_0[i][0] <= 1'b1;
            end
            else begin
                cond_4_pipe_0[i][0] <= 1'b0;
            end

            if((data_4_1[i] >= data_4_0[i]) && (data_4_1[i] >= data_4_2[i]) && (data_4_1[i] >= data_4_3[i]) && (data_4_1[i] >= data_4_4[i]))begin
                cond_4_pipe_0[i][1] <= 1'b1;
            end
            else begin
                cond_4_pipe_0[i][1] <= 1'b0;
            end

            if((data_4_2[i] >= data_4_0[i]) && (data_4_2[i] >= data_4_1[i]) && (data_4_2[i] >= data_4_3[i]) && (data_4_2[i] >= data_4_4[i]))begin
                cond_4_pipe_0[i][2] <= 1'b1;
            end
            else begin
                cond_4_pipe_0[i][2] <= 1'b0;
            end

            if((data_4_3[i] >= data_4_0[i]) && (data_4_3[i] >= data_4_1[i]) && (data_4_3[i] >= data_4_2[i]) && (data_4_3[i] >= data_4_4[i]))begin
                cond_4_pipe_0[i][3] <= 1'b1;
            end
            else begin
                cond_4_pipe_0[i][3] <= 1'b0;
            end

            if((data_4_4[i] >= data_4_0[i]) && (data_4_4[i] >= data_4_1[i]) && (data_4_4[i] >= data_4_2[i]) && (data_4_4[i] >= data_4_3[i]))begin
                cond_4_pipe_0[i][4] <= 1'b1;
            end
            else begin
                cond_4_pipe_0[i][4] <= 1'b0;
            end
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i + 1) begin : MAX_0
        always @(posedge clk ) begin
            case (1'b1)
                cond_0_pipe_0[i][0]: begin
                    data_0_max[i] <= data_0_0_pipe_0[i];
                end
                cond_0_pipe_0[i][1]: begin
                    data_0_max[i] <= data_0_1_pipe_0[i];
                end
                cond_0_pipe_0[i][2]: begin
                    data_0_max[i] <= data_0_2_pipe_0[i];
                end
                cond_0_pipe_0[i][3]: begin
                    data_0_max[i] <= data_0_3_pipe_0[i];
                end
                cond_0_pipe_0[i][4]: begin
                    data_0_max[i] <= data_0_4_pipe_0[i];
                end
                default: begin
                    data_0_max[i] <= 8'd0;
                end
            endcase

            case (1'b1)
                cond_1_pipe_0[i][0]: begin
                    data_1_max[i] <= data_1_0_pipe_0[i];
                end
                cond_1_pipe_0[i][1]: begin
                    data_1_max[i] <= data_1_1_pipe_0[i];
                end
                cond_1_pipe_0[i][2]: begin
                    data_1_max[i] <= data_1_2_pipe_0[i];
                end
                cond_1_pipe_0[i][3]: begin
                    data_1_max[i] <= data_1_3_pipe_0[i];
                end
                cond_1_pipe_0[i][4]: begin
                    data_1_max[i] <= data_1_4_pipe_0[i];
                end
                default: begin
                    data_1_max[i] <= 8'd0;
                end
            endcase

            case (1'b1)
                cond_2_pipe_0[i][0]: begin
                    data_2_max[i] <= data_2_0_pipe_0[i];
                end
                cond_2_pipe_0[i][1]: begin
                    data_2_max[i] <= data_2_1_pipe_0[i];
                end
                cond_2_pipe_0[i][2]: begin
                    data_2_max[i] <= data_2_2_pipe_0[i];
                end
                cond_2_pipe_0[i][3]: begin
                    data_2_max[i] <= data_2_3_pipe_0[i];
                end
                cond_2_pipe_0[i][4]: begin
                    data_2_max[i] <= data_2_4_pipe_0[i];
                end
                default: begin
                    data_2_max[i] <= 8'd0;
                end
            endcase

            case (1'b1)
                cond_3_pipe_0[i][0]: begin
                    data_3_max[i] <= data_3_0_pipe_0[i];
                end
                cond_3_pipe_0[i][1]: begin
                    data_3_max[i] <= data_3_1_pipe_0[i];
                end
                cond_3_pipe_0[i][2]: begin
                    data_3_max[i] <= data_3_2_pipe_0[i];
                end
                cond_3_pipe_0[i][3]: begin
                    data_3_max[i] <= data_3_3_pipe_0[i];
                end
                cond_3_pipe_0[i][4]: begin
                    data_3_max[i] <= data_3_4_pipe_0[i];
                end
                default: begin
                    data_3_max[i] <= 8'd0;
                end
            endcase

            case (1'b1)
                cond_4_pipe_0[i][0]: begin
                    data_4_max[i] <= data_4_0_pipe_0[i];
                end
                cond_4_pipe_0[i][1]: begin
                    data_4_max[i] <= data_4_1_pipe_0[i];
                end
                cond_4_pipe_0[i][2]: begin
                    data_4_max[i] <= data_4_2_pipe_0[i];
                end
                cond_4_pipe_0[i][3]: begin
                    data_4_max[i] <= data_4_3_pipe_0[i];
                end
                cond_4_pipe_0[i][4]: begin
                    data_4_max[i] <= data_4_4_pipe_0[i];
                end
                default: begin
                    data_4_max[i] <= 8'd0;
                end
            endcase
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i + 1) begin : DATA_PIPE_1
        always @(posedge clk ) begin
            data_0_max_ff[i] <= data_0_max[i];
            data_1_max_ff[i] <= data_1_max[i];
            data_2_max_ff[i] <= data_2_max[i];
            data_3_max_ff[i] <= data_3_max[i];
            data_4_max_ff[i] <= data_4_max[i];
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i + 1) begin : COND_PIPE_1
        always @(posedge clk ) begin
            if((data_0_max[i] >= data_1_max[i]) && (data_0_max[i] >= data_2_max[i]) && (data_0_max[i] >= data_3_max[i]) && (data_0_max[i] >= data_4_max[i]))begin
                cond_pipe_1[i][0] <= 1'b1;
            end
            else begin
                cond_pipe_1[i][0] <= 1'b0;
            end

            if((data_1_max[i] >= data_0_max[i]) && (data_1_max[i] >= data_2_max[i]) && (data_1_max[i] >= data_3_max[i]) && (data_1_max[i] >= data_4_max[i]))begin
                cond_pipe_1[i][1] <= 1'b1;
            end
            else begin
                cond_pipe_1[i][1] <= 1'b0;
            end

            if((data_2_max[i] >= data_0_max[i]) && (data_2_max[i] >= data_1_max[i]) && (data_2_max[i] >= data_3_max[i]) && (data_2_max[i] >= data_4_max[i]))begin
                cond_pipe_1[i][2] <= 1'b1;
            end
            else begin
                cond_pipe_1[i][2] <= 1'b0;
            end

            if((data_3_max[i] >= data_0_max[i]) && (data_3_max[i] >= data_1_max[i]) && (data_3_max[i] >= data_2_max[i]) && (data_3_max[i] >= data_4_max[i]))begin
                cond_pipe_1[i][3] <= 1'b1;
            end
            else begin
                cond_pipe_1[i][3] <= 1'b0;
            end

            if((data_4_max[i] >= data_0_max[i]) && (data_4_max[i] >= data_1_max[i]) && (data_4_max[i] >= data_2_max[i]) && (data_4_max[i] >= data_3_max[i]))begin
                cond_pipe_1[i][4] <= 1'b1;
            end
            else begin
                cond_pipe_1[i][4] <= 1'b0;
            end
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i + 1) begin : MAX_1
        always @(posedge clk ) begin
            case (1'b1)
                cond_pipe_1[i][0]: begin
                    data_max[i] <= data_0_max_ff[i];
                end
                cond_pipe_1[i][1]: begin
                    data_max[i] <= data_1_max_ff[i];
                end
                cond_pipe_1[i][2]: begin
                    data_max[i] <= data_2_max_ff[i];
                end
                cond_pipe_1[i][3]: begin
                    data_max[i] <= data_3_max_ff[i];
                end
                cond_pipe_1[i][4]: begin
                    data_max[i] <= data_4_max_ff[i];
                end
                default: begin
                    data_max[i] <= 8'd0;
                end
            endcase
        end
    end
endgenerate

generate
    for (i = 0; i < 16; i = i+1) begin : OUT
        always @(*) begin 
            m_data_r[i*8 +: 8] = data_max[i];
        end
    end
endgenerate

always @(posedge clk ) begin
    if(rst)begin
        s_data_valid_ff <= 10'd0;
        s_data_last_ff  <= 5'd0;
    end
    else begin
        s_data_valid_ff <= {s_data_valid_ff[8:0], s_data_valid};
        s_data_last_ff  <= {s_data_last_ff [3:0], s_data_last };
    end
end

assign m_data       = m_data_r;
assign m_data_valid = s_data_valid_ff[4] & s_data_valid_ff[8];
assign m_data_last  = s_data_last_ff [4];
    
endmodule