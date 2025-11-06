module conv11_data_in_ctrl (
    input          clk             ,
    input          rst             ,

    input          start           ,
    input  [8:0]   col_num         , //col_num = col
    input  [9:0]   channel_in_num  ,
    input  [8:0]   channel_out_num ,
    
    input  [127:0] s_data          ,
    (* mark_debug = "true" *)input          s_data_valid    ,
    (* mark_debug = "true" *)input          s_data_last     ,
    (* mark_debug = "true" *)output         s_data_req      ,

    output [127:0] m_data          ,
    (* mark_debug = "true" *)output         m_data_valid    ,
    (* mark_debug = "true" *)output         m_data_last     ,
    (* mark_debug = "true" *)input          m_data_req       
);

(* mark_debug = "true" *)reg w_ping;
(* mark_debug = "true" *)reg r_ping;

wire [127:0] ping_s_data      ;
wire         ping_s_data_valid;
wire         ping_s_data_last ;
wire         ping_s_data_req  ;

wire [127:0] pang_s_data      ;
wire         pang_s_data_valid;
wire         pang_s_data_last ;
wire         pang_s_data_req  ;

wire [127:0] ping_m_data      ;
wire         ping_m_data_valid;
wire         ping_m_data_last ;
wire         ping_m_data_end  ;
wire         ping_m_data_req  ;

wire [127:0] pang_m_data      ;
wire         pang_m_data_valid;
wire         pang_m_data_last ;
wire         pang_m_data_end  ;
wire         pang_m_data_req  ;

always @(posedge clk ) begin
    if(rst)begin
        w_ping <= 1'b0;
    end
    else begin
        if(start)begin
            w_ping <= 1'b0;
        end
        else begin
            if(s_data_last)begin
                w_ping <= !w_ping;
            end
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        r_ping <= 1'b0;
    end
    else begin
        if(start)begin
            r_ping <= 1'b0;
        end
        else begin
            if(ping_m_data_end | pang_m_data_end)begin
                r_ping <= !r_ping;
            end
        end
    end
end

assign ping_s_data       = w_ping == 1'b0 ? s_data       : 1'b0;
assign ping_s_data_valid = w_ping == 1'b0 ? s_data_valid : 1'b0;
assign ping_s_data_last  = w_ping == 1'b0 ? s_data_last  : 1'b0;

assign pang_s_data       = w_ping == 1'b1 ? s_data       : 1'b0;
assign pang_s_data_valid = w_ping == 1'b1 ? s_data_valid : 1'b0;
assign pang_s_data_last  = w_ping == 1'b1 ? s_data_last  : 1'b0;

assign s_data_req = w_ping == 1'b0 ? ping_s_data_req : pang_s_data_req;

assign m_data       = r_ping == 1'b0 ? ping_m_data       : pang_m_data      ;
assign m_data_valid = r_ping == 1'b0 ? ping_m_data_valid : pang_m_data_valid;
assign m_data_last  = r_ping == 1'b0 ? ping_m_data_last  : pang_m_data_last ;

assign ping_m_data_req = r_ping == 1'b0 ? m_data_req : 1'b0;
assign pang_m_data_req = r_ping == 1'b1 ? m_data_req : 1'b0;

conv11_data_in conv11_data_in_ping(
    .clk             (clk            ),
    .rst             (rst            ),

    .start           (start          ),
    .col_num         (col_num        ), //col_num = col
    .channel_in_num  (channel_in_num ),
    .channel_out_num (channel_out_num),
    
    .s_data          (ping_s_data      ),
    .s_data_valid    (ping_s_data_valid),
    .s_data_last     (ping_s_data_last ),
    .s_data_req      (ping_s_data_req  ),

    .m_data          (ping_m_data      ),
    .m_data_valid    (ping_m_data_valid),
    .m_data_last     (ping_m_data_last ),
    .m_data_end      (ping_m_data_end  ),
    .m_data_req      (ping_m_data_req  ) 
);

conv11_data_in conv11_data_in_pang(
    .clk             (clk            ),
    .rst             (rst            ),

    .start           (start          ),
    .col_num         (col_num        ), //col_num = col
    .channel_in_num  (channel_in_num ),
    .channel_out_num (channel_out_num),
    
    .s_data          (pang_s_data      ),
    .s_data_valid    (pang_s_data_valid),
    .s_data_last     (pang_s_data_last ),
    .s_data_req      (pang_s_data_req  ),

    .m_data          (pang_m_data      ),
    .m_data_valid    (pang_m_data_valid),
    .m_data_last     (pang_m_data_last ),
    .m_data_end      (pang_m_data_end  ),
    .m_data_req      (pang_m_data_req  ) 
);
    
endmodule