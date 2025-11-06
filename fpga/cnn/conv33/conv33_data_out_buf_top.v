module conv33_data_out_buf_top (
    input         clk              ,
    input         rst              ,

    input         start            ,
    input         stride           ,
    input  [31:0] addr             ,
    input  [12:0] m_data_len       ,
    input  [6:0]  calc_cout_num    ,
    input  [9:0]  row_num          ,

    input  [7:0]  s_data_0         ,
    input  [7:0]  s_data_1         ,
    input  [7:0]  s_data_2         ,
    input  [7:0]  s_data_3         ,
    input  [7:0]  s_data_4         ,
    input  [7:0]  s_data_5         ,
    input  [7:0]  s_data_6         ,
    input  [7:0]  s_data_7         ,
    input  [7:0]  s_data_8         ,
    input  [7:0]  s_data_9         ,
    input  [7:0]  s_data_10        ,
    input  [7:0]  s_data_11        ,
    input  [7:0]  s_data_12        ,
    input  [7:0]  s_data_13        ,
    input  [7:0]  s_data_14        ,
    input  [7:0]  s_data_15        ,
    input         s_data_valid     ,
    input         s_data_last      ,
    output        s_data_ready     ,

    output [127:0]m_data           ,
    output        m_data_valid     ,
    output        m_data_last      ,
    input         m_data_ready     ,

    output [31:0] cmd_addr         ,
    output [31:0] cmd_len          ,
    output        cmd_valid        ,
    input         cmd_ready        ,

    output        calc_end         
);

wire [7:0]  ping_s_data_0    ;
wire [7:0]  ping_s_data_1    ;
wire [7:0]  ping_s_data_2    ;
wire [7:0]  ping_s_data_3    ;
wire [7:0]  ping_s_data_4    ;
wire [7:0]  ping_s_data_5    ;
wire [7:0]  ping_s_data_6    ;
wire [7:0]  ping_s_data_7    ;
wire [7:0]  ping_s_data_8    ;
wire [7:0]  ping_s_data_9    ;
wire [7:0]  ping_s_data_10   ;
wire [7:0]  ping_s_data_11   ;
wire [7:0]  ping_s_data_12   ;
wire [7:0]  ping_s_data_13   ;
wire [7:0]  ping_s_data_14   ;
wire [7:0]  ping_s_data_15   ;
wire        ping_s_data_valid;
wire        ping_s_data_last ;
wire        ping_s_data_ready;

wire [128:0]ping_m_data      ;
wire        ping_m_data_valid;
wire        ping_m_data_last ;
wire        ping_m_data_ready;

wire [7:0]  pang_s_data_0    ;
wire [7:0]  pang_s_data_1    ;
wire [7:0]  pang_s_data_2    ;
wire [7:0]  pang_s_data_3    ;
wire [7:0]  pang_s_data_4    ;
wire [7:0]  pang_s_data_5    ;
wire [7:0]  pang_s_data_6    ;
wire [7:0]  pang_s_data_7    ;
wire [7:0]  pang_s_data_8    ;
wire [7:0]  pang_s_data_9    ;
wire [7:0]  pang_s_data_10   ;
wire [7:0]  pang_s_data_11   ;
wire [7:0]  pang_s_data_12   ;
wire [7:0]  pang_s_data_13   ;
wire [7:0]  pang_s_data_14   ;
wire [7:0]  pang_s_data_15   ;
wire        pang_s_data_valid;
wire        pang_s_data_last ;
wire        pang_s_data_ready;

wire [128:0]pang_m_data      ;
wire        pang_m_data_valid;
wire        pang_m_data_last ;
wire        pang_m_data_ready;

wire         ping_r_data_ready;
wire         pang_r_data_ready;

conv33_data_out_buf ping(
    .clk          (clk              ),
    .rst          (rst              ),

    .start        (start            ),
    .calc_cout_num(calc_cout_num    ),

    .s_data_0     (ping_s_data_0    ),
    .s_data_1     (ping_s_data_1    ),
    .s_data_2     (ping_s_data_2    ),
    .s_data_3     (ping_s_data_3    ),
    .s_data_4     (ping_s_data_4    ),
    .s_data_5     (ping_s_data_5    ),
    .s_data_6     (ping_s_data_6    ),
    .s_data_7     (ping_s_data_7    ),
    .s_data_8     (ping_s_data_8    ),
    .s_data_9     (ping_s_data_9    ),
    .s_data_10    (ping_s_data_10   ),
    .s_data_11    (ping_s_data_11   ),
    .s_data_12    (ping_s_data_12   ),
    .s_data_13    (ping_s_data_13   ),
    .s_data_14    (ping_s_data_14   ),
    .s_data_15    (ping_s_data_15   ),
    .s_data_valid (ping_s_data_valid),
    .s_data_last  (ping_s_data_last ),
    .s_data_ready (ping_s_data_ready),

    .m_data       (ping_m_data      ),
    .m_data_valid (ping_m_data_valid),
    .m_data_last  (ping_m_data_last ),
    .m_data_ready (ping_m_data_ready),

    .r_data_ready (ping_r_data_ready)
);

conv33_data_out_buf pang(
    .clk          (clk              ),
    .rst          (rst              ),

    .start        (start            ),
    .calc_cout_num(calc_cout_num    ),

    .s_data_0     (pang_s_data_0    ),
    .s_data_1     (pang_s_data_1    ),
    .s_data_2     (pang_s_data_2    ),
    .s_data_3     (pang_s_data_3    ),
    .s_data_4     (pang_s_data_4    ),
    .s_data_5     (pang_s_data_5    ),
    .s_data_6     (pang_s_data_6    ),
    .s_data_7     (pang_s_data_7    ),
    .s_data_8     (pang_s_data_8    ),
    .s_data_9     (pang_s_data_9    ),
    .s_data_10    (pang_s_data_10   ),
    .s_data_11    (pang_s_data_11   ),
    .s_data_12    (pang_s_data_12   ),
    .s_data_13    (pang_s_data_13   ),
    .s_data_14    (pang_s_data_14   ),
    .s_data_15    (pang_s_data_15   ),
    .s_data_valid (pang_s_data_valid),
    .s_data_last  (pang_s_data_last ),
    .s_data_ready (pang_s_data_ready),

    .m_data       (pang_m_data      ),
    .m_data_valid (pang_m_data_valid),
    .m_data_last  (pang_m_data_last ),
    .m_data_ready (pang_m_data_ready),

    .r_data_ready (pang_r_data_ready)
);

conv33_data_out_buf_ctrl ctrl(
    .clk              (clk              ),
    .rst              (rst              ),

    .start            (start            ),
    .stride           (stride           ),
    .addr             (addr             ),
    .m_data_len       (m_data_len       ), 
    .calc_cout_num    (calc_cout_num    ),
    .row_num          (row_num          ),

    .s_data_0         (s_data_0         ),
    .s_data_1         (s_data_1         ),
    .s_data_2         (s_data_2         ),
    .s_data_3         (s_data_3         ),
    .s_data_4         (s_data_4         ),
    .s_data_5         (s_data_5         ),
    .s_data_6         (s_data_6         ),
    .s_data_7         (s_data_7         ),
    .s_data_8         (s_data_8         ),
    .s_data_9         (s_data_9         ),
    .s_data_10        (s_data_10        ),
    .s_data_11        (s_data_11        ),
    .s_data_12        (s_data_12        ),
    .s_data_13        (s_data_13        ),
    .s_data_14        (s_data_14        ),
    .s_data_15        (s_data_15        ),
    .s_data_valid     (s_data_valid     ),
    .s_data_last      (s_data_last      ),
    .s_data_ready     (s_data_ready     ),

    .m_data           (m_data           ),
    .m_data_valid     (m_data_valid     ),
    .m_data_last      (m_data_last      ),
    .m_data_ready     (m_data_ready     ),

    .cmd_addr         (cmd_addr         ),
    .cmd_len          (cmd_len          ),
    .cmd_valid        (cmd_valid        ),
    .cmd_ready        (cmd_ready        ),

    .ping_s_data_0    (ping_s_data_0    ),
    .ping_s_data_1    (ping_s_data_1    ),
    .ping_s_data_2    (ping_s_data_2    ),
    .ping_s_data_3    (ping_s_data_3    ),
    .ping_s_data_4    (ping_s_data_4    ),
    .ping_s_data_5    (ping_s_data_5    ),
    .ping_s_data_6    (ping_s_data_6    ),
    .ping_s_data_7    (ping_s_data_7    ),
    .ping_s_data_8    (ping_s_data_8    ),
    .ping_s_data_9    (ping_s_data_9    ),
    .ping_s_data_10   (ping_s_data_10   ),
    .ping_s_data_11   (ping_s_data_11   ),
    .ping_s_data_12   (ping_s_data_12   ),
    .ping_s_data_13   (ping_s_data_13   ),
    .ping_s_data_14   (ping_s_data_14   ),
    .ping_s_data_15   (ping_s_data_15   ),
    .ping_s_data_valid(ping_s_data_valid),
    .ping_s_data_last (ping_s_data_last ),
    .ping_s_data_ready(ping_s_data_ready),

    .ping_m_data      (ping_m_data      ),
    .ping_m_data_valid(ping_m_data_valid),
    .ping_m_data_last (ping_m_data_last ),
    .ping_m_data_ready(ping_m_data_ready),

    .ping_r_data_ready(ping_r_data_ready),

    .pang_s_data_0    (pang_s_data_0    ),
    .pang_s_data_1    (pang_s_data_1    ),
    .pang_s_data_2    (pang_s_data_2    ),
    .pang_s_data_3    (pang_s_data_3    ),
    .pang_s_data_4    (pang_s_data_4    ),
    .pang_s_data_5    (pang_s_data_5    ),
    .pang_s_data_6    (pang_s_data_6    ),
    .pang_s_data_7    (pang_s_data_7    ),
    .pang_s_data_8    (pang_s_data_8    ),
    .pang_s_data_9    (pang_s_data_9    ),
    .pang_s_data_10   (pang_s_data_10   ),
    .pang_s_data_11   (pang_s_data_11   ),
    .pang_s_data_12   (pang_s_data_12   ),
    .pang_s_data_13   (pang_s_data_13   ),
    .pang_s_data_14   (pang_s_data_14   ),
    .pang_s_data_15   (pang_s_data_15   ),
    .pang_s_data_valid(pang_s_data_valid),
    .pang_s_data_last (pang_s_data_last ),
    .pang_s_data_ready(pang_s_data_ready),

    .pang_m_data      (pang_m_data      ),
    .pang_m_data_valid(pang_m_data_valid),
    .pang_m_data_last (pang_m_data_last ),
    .pang_m_data_ready(pang_m_data_ready),

    .pang_r_data_ready(pang_r_data_ready),

    .calc_end         (calc_end         )
);
    
endmodule