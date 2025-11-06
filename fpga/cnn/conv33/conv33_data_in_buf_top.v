module conv33_data_in_buf_top (
    input          clk              ,
    input          rst              ,

    input          start            ,
    input  [31:0]  base_addr        ,
    input  [12:0]  col_num          , //col_num = col * channel
    input  [9:0]   row_num          ,

    input  [127:0] s_data           ,
    input          s_data_valid     ,
    input          s_data_last      ,
    output         s_data_ready     ,

    input          m_req            ,
    output [127:0] m_data           ,
    output         m_data_valid     ,
    output         m_data_last      ,

    output [31:0]  cmd_addr         ,
    output [31:0]  cmd_len          ,
    output         cmd_valid        ,
    input          cmd_ready          
);

wire [127:0] ping_s_data      ;
wire         ping_s_data_valid;
wire         ping_s_data_last ;
wire         ping_s_data_ready;

wire         ping_m_req       ;
wire [127:0] ping_m_data      ;
wire         ping_m_data_valid;
wire         ping_m_data_last ;

wire [127:0] pang_s_data      ;
wire         pang_s_data_valid;
wire         pang_s_data_last ;
wire         pang_s_data_ready;

wire         pang_m_req       ;
wire [127:0] pang_m_data      ;
wire         pang_m_data_valid;
wire         pang_m_data_last ;

conv33_data_in_buf_ctrl buf_ctrl_inst(
    .clk              (clk              ),
    .rst              (rst              ),

    .start            (start            ),
    .base_addr        (base_addr        ),
    .col_num          (col_num          ), //col_num = col * channel
    .row_num          (row_num          ),

    .s_data           (s_data           ),
    .s_data_valid     (s_data_valid     ),
    .s_data_last      (s_data_last      ),
    .s_data_ready     (s_data_ready     ),

    .m_req            (m_req            ),
    .m_data           (m_data           ),
    .m_data_valid     (m_data_valid     ),
    .m_data_last      (m_data_last      ),

    .ping_s_data      (ping_s_data      ),
    .ping_s_data_valid(ping_s_data_valid),
    .ping_s_data_last (ping_s_data_last ),
    .ping_s_data_ready(ping_s_data_ready),

    .ping_m_req       (ping_m_req       ),
    .ping_m_data      (ping_m_data      ),
    .ping_m_data_valid(ping_m_data_valid),
    .ping_m_data_last (ping_m_data_last ),

    .pang_s_data      (pang_s_data      ),
    .pang_s_data_valid(pang_s_data_valid),
    .pang_s_data_last (pang_s_data_last ),
    .pang_s_data_ready(pang_s_data_ready),

    .pang_m_req       (pang_m_req       ),
    .pang_m_data      (pang_m_data      ),
    .pang_m_data_valid(pang_m_data_valid),
    .pang_m_data_last (pang_m_data_last ),

    .cmd_addr         (cmd_addr         ),
    .cmd_len          (cmd_len          ),
    .cmd_valid        (cmd_valid        ),
    .cmd_ready        (cmd_ready        )  
);

conv33_data_in_buf ping(
    .clk         (clk              ),
    .rst         (rst              ),

    .col_num     (col_num[12:4]    ), //col_num = col * channel / 16

    .s_data      (ping_s_data      ),
    .s_data_valid(ping_s_data_valid),
    .s_data_last (ping_s_data_last ),
    .s_data_ready(ping_s_data_ready),

    .m_req       (ping_m_req       ),
    .m_data      (ping_m_data      ),
    .m_data_valid(ping_m_data_valid),
    .m_data_last (ping_m_data_last ) 

);

conv33_data_in_buf pang(
    .clk         (clk              ),
    .rst         (rst              ),

    .col_num     (col_num[12:4]    ), //col_num = col * channel / 16

    .s_data      (pang_s_data      ),
    .s_data_valid(pang_s_data_valid),
    .s_data_last (pang_s_data_last ),
    .s_data_ready(pang_s_data_ready),

    .m_req       (pang_m_req       ),
    .m_data      (pang_m_data      ),
    .m_data_valid(pang_m_data_valid),
    .m_data_last (pang_m_data_last ) 

);
    
endmodule