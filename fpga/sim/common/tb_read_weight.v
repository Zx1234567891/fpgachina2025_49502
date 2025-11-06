module tb_read_weight #(
    parameter FILE_PATH      = "",
    parameter FILE_LEN       = 0 
) (
    input          clk          ,
    input          rst          ,
    input          start        ,

    input   [31:0] cmd_addr     ,
    input   [31:0] cmd_len      ,
    input          cmd_valid    ,
    output         cmd_ready    ,

    output [127:0] weight       ,
    output         weight_valid ,
    output         weight_last  ,
    input          weight_ready ,
    input          calc_end     
);

assign cmd_ready = 1'b1;

reg [31:0] addr;
reg [31:0] len;
reg [31:0] cnt;
reg valid;

reg [127:0] mem [FILE_LEN - 1:0];

initial begin
    $readmemh(FILE_PATH, mem);
end

always @(posedge clk ) begin
    if(cmd_valid & cmd_ready)begin
        len <= cmd_len / 16;
    end
end

always @(posedge clk ) begin
    if(rst)begin
        valid <= 1'b0;
    end
    else if(cmd_valid & cmd_ready)begin
        valid <= 1'b1;
    end
    else begin
        if(weight_valid & weight_ready & weight_last)begin
            valid <= 1'b0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        addr <= 32'd0;
    end
    else begin
        if(weight_valid & weight_ready)begin
            addr <= addr + 1'b1;
        end
    end
end

always @(posedge clk ) begin
    if(cmd_valid & cmd_ready)begin
        cnt <= 32'd0;
    end
    else begin
        if(weight_valid & weight_ready & weight_last)begin
            cnt <= 32'd0;
        end
        else if(weight_valid & weight_ready)begin
            cnt <= cnt + 32'd1;
        end
    end
end


assign weight_last = cnt == len - 1;
assign weight = mem[addr];
assign weight_valid = valid;
    
endmodule