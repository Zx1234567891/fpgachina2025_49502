module gen_axi #(
    parameter BASE_ADDR = 32'h8000_0000,
    parameter FILE_PATH = ""           ,
    parameter FILE_LEN  = 0                
) (
    input             clk                   ,
    input             rst                   ,
    input             start                 ,

    output            m_axi_awvalid         ,
    input             m_axi_awready         ,
    output [31:0]     m_axi_awaddr          ,

    output            m_axi_wvalid          ,
    input             m_axi_wready          ,
    output [31:0]     m_axi_wdata           ,
    output [ 3:0]     m_axi_wstrb           ,

    input             m_axi_bvalid          ,
    output            m_axi_bready          ,
    input  [ 1:0]     m_axi_bresp           ,

    output            m_axi_arvalid         ,
    input             m_axi_arready         ,
    output [31:0]     m_axi_araddr          ,

    input             m_axi_rvalid          ,
    output            m_axi_rready          ,
    input  [31:0]     m_axi_rdata           ,
    input  [ 1:0]     m_axi_rresp           
);

localparam IDLE   = 3'd1;
localparam INIT_1 = 3'd2;
localparam INIT_2 = 3'd3;
localparam REG    = 3'd4;
localparam START  = 3'd5;
localparam WAIT   = 3'd6;

reg [31:0] mem [FILE_LEN - 1:0];
reg [31:0] raddr;
reg        valid;
wire       reg_end;
initial begin
    $readmemh(FILE_PATH, mem);
end

reg [2:0] curr_state;
reg [2:0] next_state;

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
                next_state = INIT_1;
            end
            else begin
                next_state = IDLE;
            end
        end 
        INIT_1: begin
            if(m_axi_bvalid & m_axi_bready)begin
                next_state = INIT_2;
            end
            else begin
                next_state = INIT_1;
            end
        end
        INIT_2: begin
            if(m_axi_bvalid & m_axi_bready)begin
                next_state = REG;
            end
            else begin
                next_state = INIT_2;
            end
        end
        REG: begin
            if(reg_end)begin
                next_state = START;
            end
            else begin
                next_state = REG;
            end
        end
        START: begin
            if(m_axi_bvalid & m_axi_bready)begin
                next_state = WAIT;
            end
            else begin
                next_state = START;
            end
        end
        WAIT: begin
            next_state = WAIT;
        end
        default: begin
            next_state = IDLE;
        end
    endcase
end

always @(posedge clk ) begin
    if(rst)begin
        raddr <= 32'd0;
    end
    else begin
        if(curr_state == REG)begin
            if(m_axi_wvalid & m_axi_wready & m_axi_awvalid & m_axi_awready)begin
                raddr <= raddr + 1;
            end
        end
        else begin
            raddr <= 0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        valid <= 1'b0;
    end
    else begin
        if((curr_state == IDLE) && (next_state == INIT_1))begin
            valid <= 1'b1;
        end
        else if((curr_state == INIT_1) && (next_state == INIT_2))begin
            valid <= 1'b1;
        end
        else if((curr_state == INIT_2) && (next_state == REG))begin
            valid <= 1'b1;
        end
        else if(curr_state == REG)begin
            if(m_axi_bvalid & m_axi_bready)begin
                valid <= 1'b1;
            end
            else if(m_axi_wvalid & m_axi_wready & m_axi_awvalid & m_axi_awready)begin
                valid <= 1'b0;
            end
        end
        else if((curr_state == REG) && (next_state == START))begin
            valid <= 1'b1;
        end
        else if(m_axi_wvalid & m_axi_wready & m_axi_awvalid & m_axi_awready)begin
            valid <= 1'b0;
        end
    end
end

assign reg_end = curr_state == REG && m_axi_bvalid & m_axi_bready && raddr == FILE_LEN ;

assign m_axi_awvalid = valid;
assign m_axi_wvalid  = valid;
assign m_axi_wdata   = curr_state == INIT_1 ? 32'hFFFF_FFFF : 
                       curr_state == INIT_2 ? FILE_LEN      :
                       curr_state == REG    ? mem[raddr]    :
                       curr_state == START  ? 32'h1 :
                                              32'h0 ;

assign m_axi_awaddr  = curr_state == INIT_1 ? BASE_ADDR + 32'h0 : 
                       curr_state == INIT_2 ? BASE_ADDR + 32'h4 :
                       curr_state == REG    ? BASE_ADDR + 32'h8 :
                       curr_state == START  ? BASE_ADDR + 32'hc :
                                              32'h0 ;
assign m_axi_wstrb   = 5'hf;
assign m_axi_bready  = 1'b1;
assign m_axi_arvalid = 1'b0;
assign m_axi_araddr  = 32'd0;
assign m_axi_rready  = 1'b0;
    
endmodule