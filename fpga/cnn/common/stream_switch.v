module stream_switch (
    input          clk                     ,
    input          rst                     ,

    output [127:0] conv33_s_data           ,
    output         conv33_s_data_valid     ,
    output         conv33_s_data_last      ,
    input          conv33_s_data_ready     ,

    output [127:0] conv33_weight           ,
    output         conv33_weight_valid     ,
    output         conv33_weight_last      ,
    input          conv33_weight_ready     ,

    input  [127:0] conv33_m_data           ,
    input          conv33_m_data_valid     ,
    input          conv33_m_data_last      ,
    output         conv33_m_data_ready     ,

    input  [31:0]  conv33_s_data_cmd_addr  ,
    input  [31:0]  conv33_s_data_cmd_len   ,
    input          conv33_s_data_cmd_valid ,
    output         conv33_s_data_cmd_ready ,
    
    input  [31:0]  conv33_m_data_cmd_addr  ,
    input  [31:0]  conv33_m_data_cmd_len   ,
    input          conv33_m_data_cmd_valid ,
    output         conv33_m_data_cmd_ready ,

    input  [31:0]  conv33_weight_cmd_addr  ,
    input  [31:0]  conv33_weight_cmd_len   ,
    input          conv33_weight_cmd_valid ,
    output         conv33_weight_cmd_ready ,

    output [127:0] conv11_s_data           ,
    output         conv11_s_data_valid     ,
    output         conv11_s_data_last      ,
    input          conv11_s_data_ready     ,

    output [127:0] conv11_weight           ,
    output         conv11_weight_valid     ,
    output         conv11_weight_last      ,
    input          conv11_weight_ready     ,

    input  [127:0] conv11_m_data           ,
    input          conv11_m_data_valid     ,
    input          conv11_m_data_last      ,
    output         conv11_m_data_ready     ,

    input  [31:0]  conv11_s_data_cmd_addr  ,
    input  [31:0]  conv11_s_data_cmd_len   ,
    input          conv11_s_data_cmd_valid ,
    output         conv11_s_data_cmd_ready ,
    
    input  [31:0]  conv11_m_data_cmd_addr  ,
    input  [31:0]  conv11_m_data_cmd_len   ,
    input          conv11_m_data_cmd_valid ,
    output         conv11_m_data_cmd_ready ,

    input  [31:0]  conv11_weight_cmd_addr  ,
    input  [31:0]  conv11_weight_cmd_len   ,
    input          conv11_weight_cmd_valid ,
    output         conv11_weight_cmd_ready ,

    output [127:0] add_s_data_0            ,
    output         add_s_data_0_valid      ,
    output         add_s_data_0_last       ,
    input          add_s_data_0_ready      ,

    output [127:0] add_s_data_1            ,
    output         add_s_data_1_valid      ,
    output         add_s_data_1_last       ,
    input          add_s_data_1_ready      ,

    input  [31:0]  add_s_cmd_addr_0        ,
    input  [31:0]  add_s_cmd_len_0         ,
    input          add_s_cmd_valid_0       ,
    output         add_s_cmd_ready_0       ,   

    input  [31:0]  add_s_cmd_addr_1        ,
    input  [31:0]  add_s_cmd_len_1         ,
    input          add_s_cmd_valid_1       ,
    output         add_s_cmd_ready_1       ,

    input  [127:0] add_m_data              ,
    input          add_m_data_valid        ,
    input          add_m_data_last         ,
    output         add_m_data_ready        ,

    input  [31:0]  add_m_cmd_addr          ,
    input  [31:0]  add_m_cmd_len           ,
    input          add_m_cmd_valid         ,
    output         add_m_cmd_ready         ,

    output [127:0] cat_s_data_0            ,
    output         cat_s_data_0_valid      ,
    output         cat_s_data_0_last       ,
    input          cat_s_data_0_ready      ,

    output [127:0] cat_s_data_1            ,
    output         cat_s_data_1_valid      ,
    output         cat_s_data_1_last       ,
    input          cat_s_data_1_ready      ,

    input  [31:0]  cat_s_cmd_addr_0        ,
    input  [31:0]  cat_s_cmd_len_0         ,
    input          cat_s_cmd_valid_0       ,
    output         cat_s_cmd_ready_0       ,   

    input  [31:0]  cat_s_cmd_addr_1        ,
    input  [31:0]  cat_s_cmd_len_1         ,
    input          cat_s_cmd_valid_1       ,
    output         cat_s_cmd_ready_1       ,

    input  [127:0] cat_m_data              ,
    input          cat_m_data_valid        ,
    input          cat_m_data_last         ,
    output         cat_m_data_ready        ,

    input  [31:0]  cat_m_cmd_addr          ,
    input  [31:0]  cat_m_cmd_len           ,
    input          cat_m_cmd_valid         ,
    output         cat_m_cmd_ready         ,

    output [127:0] sppf_s_data             ,
    output         sppf_s_data_valid       ,
    output         sppf_s_data_last        ,
    input          sppf_s_data_ready       ,

    input  [31:0]  sppf_s_cmd_addr         ,
    input  [31:0]  sppf_s_cmd_len          ,
    input          sppf_s_cmd_valid        ,
    output         sppf_s_cmd_ready        ,   

    input  [127:0] sppf_m_data             ,
    input          sppf_m_data_valid       ,
    input          sppf_m_data_last        ,
    output         sppf_m_data_ready       ,

    input  [31:0]  sppf_m_cmd_addr         ,
    input  [31:0]  sppf_m_cmd_len          ,
    input          sppf_m_cmd_valid        ,
    output         sppf_m_cmd_ready        ,

    output [127:0] upsample_s_data         ,
    output         upsample_s_data_valid   ,
    output         upsample_s_data_last    ,
    input          upsample_s_data_ready   ,

    input  [127:0] upsample_m_data         ,
    input          upsample_m_data_valid   ,
    input          upsample_m_data_last    ,
    output         upsample_m_data_ready   ,

    input  [31:0]  upsample_s_cmd_addr     ,
    input  [31:0]  upsample_s_cmd_len      ,
    input          upsample_s_cmd_valid    ,
    output         upsample_s_cmd_ready    , 

    input  [31:0]  upsample_m_cmd_addr     ,
    input  [31:0]  upsample_m_cmd_len      ,
    input          upsample_m_cmd_valid    ,
    output         upsample_m_cmd_ready    ,

    output [127:0] focus_s_data            ,
    output         focus_s_data_valid      ,
    output         focus_s_data_last       ,
    input          focus_s_data_ready      ,

    input  [127:0] focus_m_data            ,
    input          focus_m_data_valid      ,
    input          focus_m_data_last       ,
    output         focus_m_data_ready      ,

    input  [31:0]  focus_s_cmd_addr        ,
    input  [31:0]  focus_s_cmd_len         ,
    input          focus_s_cmd_valid       ,
    output         focus_s_cmd_ready       , 

    input  [31:0]  focus_m_cmd_addr        ,
    input  [31:0]  focus_m_cmd_len         ,
    input          focus_m_cmd_valid       ,
    output         focus_m_cmd_ready       ,

    input          npu_start_calc          ,
    input  [15:0]  npu_calc_type           ,
    output reg     m_calc_end              ,

    output reg     m_conv33_start          ,
    output reg     m_conv11_start          ,
    output reg     m_add_start             ,
    output reg     m_cat_start             ,
    output reg     m_sppf_start            ,
    output reg     m_upsample_start        ,
    output reg     m_focus_start           ,

    input          s_conv33_end            ,
    input          s_conv11_end            ,
    input          s_add_end               ,
    input          s_cat_end               ,
    input          s_sppf_end              ,
    input          s_upsample_end          ,
    input          s_focus_end             ,

    (* mark_debug = "true" *)output [31:0]  s_0_cmd_addr            ,
    (* mark_debug = "true" *)output [31:0]  s_0_cmd_len             ,
    (* mark_debug = "true" *)output         s_0_cmd_valid           ,
    (* mark_debug = "true" *)input          s_0_cmd_ready           ,

    (* mark_debug = "true" *)output [31:0]  s_1_cmd_addr            ,
    (* mark_debug = "true" *)output [31:0]  s_1_cmd_len             ,
    (* mark_debug = "true" *)output         s_1_cmd_valid           ,
    (* mark_debug = "true" *)input          s_1_cmd_ready           ,

    (* mark_debug = "true" *)output [31:0]  s_2_cmd_addr            ,
    (* mark_debug = "true" *)output [31:0]  s_2_cmd_len             ,
    (* mark_debug = "true" *)output         s_2_cmd_valid           ,
    (* mark_debug = "true" *)input          s_2_cmd_ready           ,

    (* mark_debug = "true" *)output [31:0]  s_3_cmd_addr            ,
    (* mark_debug = "true" *)output [31:0]  s_3_cmd_len             ,
    (* mark_debug = "true" *)output         s_3_cmd_valid           ,
    (* mark_debug = "true" *)input          s_3_cmd_ready           ,

    (* mark_debug = "true" *)output [31:0]  m_0_cmd_addr            ,
    (* mark_debug = "true" *)output [31:0]  m_0_cmd_len             ,
    (* mark_debug = "true" *)output         m_0_cmd_valid           ,
    (* mark_debug = "true" *)input          m_0_cmd_ready           ,

    (* mark_debug = "true" *)output [31:0]  m_1_cmd_addr            ,
    (* mark_debug = "true" *)output [31:0]  m_1_cmd_len             ,
    (* mark_debug = "true" *)output         m_1_cmd_valid           ,
    (* mark_debug = "true" *)input          m_1_cmd_ready           ,

    input  [127:0] s_data_0                ,
    (* mark_debug = "true" *)input          s_data_0_valid          ,
    (* mark_debug = "true" *)input          s_data_0_last           ,
    (* mark_debug = "true" *)output         s_data_0_ready          ,

    input  [127:0] s_data_1                ,
    (* mark_debug = "true" *)input          s_data_1_valid          ,
    (* mark_debug = "true" *)input          s_data_1_last           ,
    (* mark_debug = "true" *)output         s_data_1_ready          ,

    input  [127:0] s_data_2                ,
    (* mark_debug = "true" *)input          s_data_2_valid          ,
    (* mark_debug = "true" *)input          s_data_2_last           ,
    (* mark_debug = "true" *)output         s_data_2_ready          ,

    input  [127:0] s_data_3                ,
    (* mark_debug = "true" *)input          s_data_3_valid          ,
    (* mark_debug = "true" *)input          s_data_3_last           ,
    (* mark_debug = "true" *)output         s_data_3_ready          ,

    output [127:0] m_data_0                ,
    (* mark_debug = "true" *)output         m_data_0_valid          ,
    (* mark_debug = "true" *)input          m_data_0_last           ,
    (* mark_debug = "true" *)input          m_data_0_ready          ,

    output [127:0] m_data_1                ,
    (* mark_debug = "true" *)output         m_data_1_valid          ,
    (* mark_debug = "true" *)input          m_data_1_last           ,
    (* mark_debug = "true" *)input          m_data_1_ready          

);

localparam CONV33        = 16'd0;
localparam CONV11        = 16'd1;
localparam ADD           = 16'd2;
localparam CAT           = 16'd3;
localparam SPPF          = 16'd4;
localparam UPSAMPLE      = 16'd5;
localparam FOCUS         = 16'd6;
localparam FOCUS_CONV33  = 16'd7;
localparam CONV33_CONV11 = 16'd8;
localparam CONV11_CONV33 = 16'd9;
localparam CONV11_CONV33_ADD = 16'd10;
localparam CONV11_CONV33_CAT = 16'd11;
localparam CONV_CONV_P       = 16'd12;

reg [15:0] switch;

wire [31:0]  t_s_0_cmd_addr        ;
wire [31:0]  t_s_0_cmd_len         ;
wire         t_s_0_cmd_valid       ;
wire         t_s_0_cmd_ready       ; 

wire [31:0]  t_s_1_cmd_addr        ;
wire [31:0]  t_s_1_cmd_len         ;
wire         t_s_1_cmd_valid       ;
wire         t_s_1_cmd_ready       ;

wire [31:0]  t_s_2_cmd_addr        ;
wire [31:0]  t_s_2_cmd_len         ;
wire         t_s_2_cmd_valid       ;
wire         t_s_2_cmd_ready       ;

wire [31:0]  t_s_3_cmd_addr        ;
wire [31:0]  t_s_3_cmd_len         ;
wire         t_s_3_cmd_valid       ;
wire         t_s_3_cmd_ready       ;

wire [31:0]  t_m_0_cmd_addr        ;
wire [31:0]  t_m_0_cmd_len         ;
wire         t_m_0_cmd_valid       ;
wire         t_m_0_cmd_ready       ; 

wire [31:0]  t_m_1_cmd_addr        ;
wire [31:0]  t_m_1_cmd_len         ;
wire         t_m_1_cmd_valid       ;
wire         t_m_1_cmd_ready       ; 

wire [127:0] t_s_data_0            ;
wire         t_s_data_0_valid      ;
wire         t_s_data_0_last       ;
wire         t_s_data_0_ready      ;

wire [127:0] t_s_data_1            ;
wire         t_s_data_1_valid      ;
wire         t_s_data_1_last       ;
wire         t_s_data_1_ready      ;

wire [127:0] t_s_data_2            ;
wire         t_s_data_2_valid      ;
wire         t_s_data_2_last       ;
wire         t_s_data_2_ready      ;

wire [127:0] t_s_data_3            ;
wire         t_s_data_3_valid      ;
wire         t_s_data_3_last       ;
wire         t_s_data_3_ready      ;

wire [127:0] t_m_data_0            ;
wire         t_m_data_0_valid      ;
wire         t_m_data_0_ready      ;

wire [127:0] t_m_data_1            ;
wire         t_m_data_1_valid      ;
wire         t_m_data_1_ready      ;

(* mark_debug = "true" *)reg          calc_end_0            ;
(* mark_debug = "true" *)reg          calc_end_1            ;
(* mark_debug = "true" *)reg          s_calc_end_0          ;
(* mark_debug = "true" *)reg          s_calc_end_1          ; 

always @(posedge clk ) begin
    if(rst)begin
        switch <= 16'd0;
    end
    else begin
        if(npu_start_calc)begin
            case (npu_calc_type)
                CONV33: begin
                    switch <= 16'b0000_0000_0000_0001;
                end
                CONV11: begin
                    switch <= 16'b0000_0000_0000_0010;
                end
                ADD: begin
                    switch <= 16'b0000_0000_0000_0100;
                end
                CAT: begin
                    switch <= 16'b0000_0000_0000_1000;
                end
                SPPF: begin
                    switch <= 16'b0000_0000_0001_0000;
                end
                UPSAMPLE: begin
                    switch <= 16'b0000_0000_0010_0000;
                end
                FOCUS: begin
                    switch <= 16'b0000_0000_0100_0000;
                end
                FOCUS_CONV33: begin
                    switch <= 16'b0000_0000_1000_0000;
                end
                CONV33_CONV11: begin
                    switch <= 16'b0000_0001_0000_0000;
                end
                CONV11_CONV33: begin
                    switch <= 16'b0000_0010_0000_0000;
                end
                CONV11_CONV33_ADD: begin
                    switch <= 16'b0000_0100_0000_0000;
                end
                CONV11_CONV33_CAT: begin
                    switch <= 16'b0000_1000_0000_0000;
                end
                CONV_CONV_P: begin
                    switch <= 16'b0001_0000_0000_0000;
                end
                default: begin
                    switch <= 16'd0;
                end
            endcase
        end
    end
end

assign t_s_0_cmd_addr = (switch[0] | switch[8] | switch[12]) ? conv33_s_data_cmd_addr :
                        (switch[1] | switch[9] | switch[10] | switch[11]) ? conv11_s_data_cmd_addr :
                        switch[2] ? add_s_cmd_addr_0       :
                        switch[3] ? cat_s_cmd_addr_0       :
                        switch[4] ? sppf_s_cmd_addr        :
                        switch[5] ? upsample_s_cmd_addr    :
                        (switch[6] | switch[7]) ? focus_s_cmd_addr       :
                                    32'd0                  ;

assign t_s_0_cmd_len  = (switch[0] | switch[8] | switch[12]) ? conv33_s_data_cmd_len :
                        (switch[1] | switch[9] | switch[10] | switch[11]) ? conv11_s_data_cmd_len :
                        switch[2] ? add_s_cmd_len_0       :
                        switch[3] ? cat_s_cmd_len_0       :
                        switch[4] ? sppf_s_cmd_len        :
                        switch[5] ? upsample_s_cmd_len    :
                        (switch[6] | switch[7]) ? focus_s_cmd_len       :
                                    32'd0                 ;

assign t_s_0_cmd_valid = (switch[0] | switch[8] | switch[12]) ? conv33_s_data_cmd_valid :
                         (switch[1] | switch[9] | switch[10] | switch[11]) ? conv11_s_data_cmd_valid :
                         switch[2] ? add_s_cmd_valid_0       :
                         switch[3] ? cat_s_cmd_valid_0       :
                         switch[4] ? sppf_s_cmd_valid        :
                         switch[5] ? upsample_s_cmd_valid    :
                         (switch[6] | switch[7]) ? focus_s_cmd_valid       :
                                     1'd0                    ;

assign conv33_s_data_cmd_ready = ((switch[0] | switch[8] | switch[12]) & t_s_0_cmd_ready) |  switch[7] | switch[9] | switch[10] | switch[11];
assign conv11_s_data_cmd_ready = ((switch[1] | switch[9] | switch[10] | switch[11]) & t_s_0_cmd_ready) |  switch[8] | (switch[12] & t_s_3_cmd_ready);
assign add_s_cmd_ready_0       = (switch[2] & t_s_0_cmd_ready) | switch[10];
assign cat_s_cmd_ready_0       = (switch[3] & t_s_0_cmd_ready) | switch[11] ;
assign sppf_s_cmd_ready        = switch[4] & t_s_0_cmd_ready ;
assign upsample_s_cmd_ready    = switch[5] & t_s_0_cmd_ready ;
assign focus_s_cmd_ready       = (switch[6] | switch[7]) & t_s_0_cmd_ready ;

assign t_s_1_cmd_addr = (switch[0] | switch[8] | switch[7] | switch[12]) ? conv33_weight_cmd_addr :
                        (switch[1] | switch[9] | switch[10] | switch[11]) ? conv11_weight_cmd_addr :
                        switch[2] ? add_s_cmd_addr_1       :
                        switch[3] ? cat_s_cmd_addr_1       :
                                    32'd0                  ;

assign t_s_1_cmd_len  = (switch[0] | switch[8] | switch[7] | switch[12]) ? conv33_weight_cmd_len :
                        (switch[1] | switch[9] | switch[10] | switch[11]) ? conv11_weight_cmd_len :
                        switch[2] ? add_s_cmd_len_1       :
                        switch[3] ? cat_s_cmd_len_1       :
                                    32'd0                 ;

assign t_s_1_cmd_valid = (switch[0] | switch[8] | switch[7] | switch[12]) ? conv33_weight_cmd_valid :
                         (switch[1] | switch[9] | switch[10] | switch[11]) ? conv11_weight_cmd_valid :
                         switch[2] ? add_s_cmd_valid_1       :
                         switch[3] ? cat_s_cmd_valid_1       :
                                     1'd0                    ;

assign t_s_2_cmd_addr = (switch[9] | switch[10] | switch[11]) ? conv33_weight_cmd_addr :
                        (switch[8] | switch[12]) ? conv11_weight_cmd_addr :
                                    32'd0                  ;

assign t_s_2_cmd_len  = (switch[9] | switch[10] | switch[11]) ? conv33_weight_cmd_len :
                        (switch[8] | switch[12]) ? conv11_weight_cmd_len :
                                    32'd0                 ;

assign t_s_2_cmd_valid = (switch[9] | switch[10] | switch[11]) ? conv33_weight_cmd_valid :
                         (switch[8] | switch[12]) ? conv11_weight_cmd_valid :
                                     1'd0                    ;

assign conv33_weight_cmd_ready = ((switch[0] | switch[8] | switch[7] | switch[12]) & t_s_1_cmd_ready ) | ((switch[9] | switch[10] | switch[11]) & t_s_2_cmd_ready);
assign conv11_weight_cmd_ready = ((switch[1] | switch[9] | switch[10] | switch[11]) & t_s_1_cmd_ready ) | ((switch[8] | switch[12]) & t_s_2_cmd_ready);

assign t_s_3_cmd_addr = switch[10] ? add_s_cmd_addr_1      :
                        switch[11] ? cat_s_cmd_addr_1      :
                        switch[12] ? conv11_s_data_cmd_addr:
                                    32'd0                  ;

assign t_s_3_cmd_len  = switch[10] ? add_s_cmd_len_1      :
                        switch[11] ? cat_s_cmd_len_1      :
                        switch[12] ? conv11_s_data_cmd_len:
                                    32'd0                 ;

assign t_s_3_cmd_valid = switch[10] ? add_s_cmd_valid_1      :
                         switch[11] ? cat_s_cmd_valid_1      :
                         switch[12] ? conv11_s_data_cmd_valid:
                                     1'd0                    ;

assign add_s_cmd_ready_1 = (switch[2] & t_s_1_cmd_ready) | (switch[10] & t_s_3_cmd_ready);
assign cat_s_cmd_ready_1 = (switch[3] & t_s_1_cmd_ready) | (switch[11] & t_s_3_cmd_ready);

assign t_m_0_cmd_addr = (switch[0] | switch[9] | switch[7] | switch[12]) ? conv33_m_data_cmd_addr :
                        (switch[1] | switch[8]) ? conv11_m_data_cmd_addr :
                        (switch[2] | switch[10]) ? add_m_cmd_addr        :
                        (switch[3] | switch[11]) ? cat_m_cmd_addr        :
                        switch[4] ? sppf_m_cmd_addr        :
                        switch[5] ? upsample_m_cmd_addr    :
                        switch[6] ? focus_m_cmd_addr       :
                                    32'd0                  ;

assign t_m_0_cmd_len  = (switch[0] | switch[9] | switch[7] | switch[12]) ? conv33_m_data_cmd_len :
                        (switch[1] | switch[8]) ? conv11_m_data_cmd_len :
                        (switch[2] | switch[10]) ? add_m_cmd_len         :
                        (switch[3] | switch[11]) ? cat_m_cmd_len         :
                        switch[4] ? sppf_m_cmd_len        :
                        switch[5] ? upsample_m_cmd_len    :
                        switch[6] ? focus_m_cmd_len       :
                                    32'd0                 ;

assign t_m_0_cmd_valid = (switch[0] | switch[9] | switch[7] | switch[12]) ? conv33_m_data_cmd_valid :
                         (switch[1] | switch[8]) ? conv11_m_data_cmd_valid :
                         (switch[2] | switch[10]) ? add_m_cmd_valid         :
                         (switch[3] | switch[11]) ? cat_m_cmd_valid         :
                         switch[4] ? sppf_m_cmd_valid        :
                         switch[5] ? upsample_m_cmd_valid    :
                         switch[6] ? focus_m_cmd_valid       :
                                     1'd0                    ;
                                
assign t_m_1_cmd_addr  = conv11_m_data_cmd_addr;
assign t_m_1_cmd_len   = conv11_m_data_cmd_len ;
assign t_m_1_cmd_valid = switch[12] & conv11_m_data_cmd_valid;

assign conv33_m_data_cmd_ready = ((switch[0] | switch[9] | switch[7] | switch[12]) & t_m_0_cmd_ready) | switch[8] | switch[10] | switch[11];
assign conv11_m_data_cmd_ready = ((switch[1] | switch[8]) & t_m_0_cmd_ready) | switch[9] | switch[10] | switch[11] | (switch[12] & t_m_1_cmd_ready);
assign add_m_cmd_ready         = (switch[2] | switch[10]) & t_m_0_cmd_ready ;
assign cat_m_cmd_ready         = (switch[3] | switch[11]) & t_m_0_cmd_ready ;
assign sppf_m_cmd_ready        = switch[4] & t_m_0_cmd_ready ;
assign upsample_m_cmd_ready    = switch[5] & t_m_0_cmd_ready ;
assign focus_m_cmd_ready       = (switch[6] & t_m_0_cmd_ready) | switch[7] ;

assign conv33_s_data   = (switch[0] | switch[8] | switch[12]) ? t_s_data_0 :
                         switch[7] ? focus_m_data :
                         (switch[9] | switch[10] | switch[11]) ? conv11_m_data:
                                     32'd0;
assign conv11_s_data   = (switch[1] | switch[9] | switch[10] | switch[11]) ? t_s_data_0 :
                         switch[8] ? conv33_m_data:
                         switch[12] ? t_s_data_3  :
                                     32'd0;
assign add_s_data_0    = switch[10] ? conv33_m_data : t_s_data_0;
assign cat_s_data_0    = switch[11] ? conv33_m_data : t_s_data_0;
assign sppf_s_data     = t_s_data_0;
assign upsample_s_data = t_s_data_0;
assign focus_s_data    = t_s_data_0;

assign conv33_s_data_valid    = ((switch[0] | switch[8] | switch[12]) & t_s_data_0_valid) | (switch[7] & focus_m_data_valid) | ((switch[9] | switch[10] | switch[11]) & conv11_m_data_valid);
assign conv11_s_data_valid    = ((switch[1] | switch[9] | switch[10] | switch[11]) & t_s_data_0_valid) | (switch[8] & conv33_m_data_valid) | (switch[12] & t_s_data_3_valid);
assign add_s_data_0_valid     = (switch[2] & t_s_data_0_valid) | (switch[10] & conv33_m_data_valid);
assign cat_s_data_0_valid     = (switch[3] & t_s_data_0_valid) | (switch[11] & conv33_m_data_valid);
assign sppf_s_data_valid      = switch[4] & t_s_data_0_valid;
assign upsample_s_data_valid  = switch[5] & t_s_data_0_valid;
assign focus_s_data_valid     = (switch[6] | switch[7]) & t_s_data_0_valid;

assign conv33_s_data_last    = ((switch[0] | switch[8] | switch[12]) & t_s_data_0_last) | (switch[7] & focus_m_data_last) | ((switch[9] | switch[10] | switch[11]) & conv11_m_data_last) ;
assign conv11_s_data_last    = ((switch[1] | switch[9] | switch[10] | switch[11]) & t_s_data_0_last) | (switch[8] & conv33_m_data_last)  | (switch[12] & t_s_data_3_last);
assign add_s_data_0_last     = (switch[2] & t_s_data_0_last) | (switch[10] & conv33_m_data_last);
assign cat_s_data_0_last     = (switch[3] & t_s_data_0_last) | (switch[11] & conv33_m_data_last);
assign sppf_s_data_last      = switch[4] & t_s_data_0_last ;
assign upsample_s_data_last  = switch[5] & t_s_data_0_last ;
assign focus_s_data_last     = (switch[6] | switch[7]) & t_s_data_0_last ;

assign t_s_data_0_ready = (switch[0] | switch[8] | switch[12]) ? conv33_s_data_ready    :
                          (switch[1] | switch[9] | switch[10] | switch[11]) ? conv11_s_data_ready    :
                          switch[2] ? add_s_data_0_ready     :
                          switch[3] ? cat_s_data_0_ready     :
                          switch[4] ? sppf_s_data_ready      :
                          switch[5] ? upsample_s_data_ready  :
                          (switch[6] | switch[7]) ? focus_s_data_ready     :
                                      1'd0                   ;

assign conv33_weight   = (switch[0] | switch[8] | switch[7] | switch[12]) ? t_s_data_1 : t_s_data_2;
assign conv11_weight   = (switch[1] | switch[9] | switch[10] | switch[11]) ? t_s_data_1 : t_s_data_2; 
assign add_s_data_1    = switch[10] ? t_s_data_3 : t_s_data_1;
assign cat_s_data_1    = switch[11] ? t_s_data_3 : t_s_data_1;

assign conv33_weight_valid    = ((switch[0] | switch[8] | switch[7] | switch[12]) & t_s_data_1_valid) | ((switch[9] | switch[10] | switch[11]) & t_s_data_2_valid);
assign conv11_weight_valid    = ((switch[1] | switch[9] | switch[10] | switch[11]) & t_s_data_1_valid) | ((switch[8] | switch[12]) & t_s_data_2_valid);
assign add_s_data_1_valid     = (switch[2] & t_s_data_1_valid) | (switch[10] & t_s_data_3_valid);
assign cat_s_data_1_valid     = (switch[3] & t_s_data_1_valid) | (switch[11] & t_s_data_3_valid);

assign conv33_weight_last    = ((switch[0] | switch[8] | switch[7] | switch[12]) & t_s_data_1_last) | ((switch[9] | switch[10] | switch[11]) & t_s_data_2_last) ;
assign conv11_weight_last    = ((switch[1] | switch[9] | switch[10] | switch[11]) & t_s_data_1_last) | ((switch[8] | switch[12]) & t_s_data_2_last) ;
assign add_s_data_1_last     = (switch[2] & t_s_data_1_last) | (switch[10] & t_s_data_3_last);
assign cat_s_data_1_last     = (switch[3] & t_s_data_1_last) | (switch[11] & t_s_data_3_last);

assign t_s_data_1_ready = (switch[0] | switch[8] | switch[7] | switch[12]) ? conv33_weight_ready    :
                          (switch[1] | switch[9] | switch[10] | switch[11]) ? conv11_weight_ready    :
                          switch[2] ? add_s_data_1_ready     :
                          switch[3] ? cat_s_data_1_ready     :
                                      1'd0                   ;

assign t_s_data_2_ready = (switch[9] | switch[10] | switch[11]) ? conv33_weight_ready    :
                          (switch[8] | switch[12])? conv11_weight_ready    :
                                      1'd0                   ;

assign t_s_data_3_ready = switch[10] ? add_s_data_1_ready :
                          switch[11] ? cat_s_data_1_ready :
                          switch[12] ? conv11_s_data_ready:
                                       1'd0               ;
 
assign t_m_data_0 = (switch[0] | switch[7] | switch[9] | switch[12]) ? conv33_m_data    :
                    (switch[1] | switch[8]) ? conv11_m_data    :
                    (switch[2] | switch[10])? add_m_data       :
                    (switch[3] | switch[11])? cat_m_data       :
                    switch[4] ? sppf_m_data      :
                    switch[5] ? upsample_m_data  :
                    switch[6] ? focus_m_data     :
                                32'd0            ;

assign t_m_data_0_valid = (switch[0] | switch[7] | switch[9] | switch[12]) ? conv33_m_data_valid    :
                          (switch[1] | switch[8]) ? conv11_m_data_valid    :
                          (switch[2] | switch[10])? add_m_data_valid       :
                          (switch[3] | switch[11])? cat_m_data_valid       :
                          switch[4] ? sppf_m_data_valid      :
                          switch[5] ? upsample_m_data_valid  :
                          switch[6] ? focus_m_data_valid     :
                                      1'd0             ;

assign conv33_m_data_ready   = ((switch[0] | switch[7] | switch[9] | switch[12]) & t_m_data_0_ready) | (switch[8] & conv11_s_data_ready) | (switch[10] & add_s_data_0_ready) | (switch[11] & cat_s_data_0_ready);
assign conv11_m_data_ready   = ((switch[1] | switch[8]) & t_m_data_0_ready) | ((switch[9] | switch[10] | switch[11]) & conv33_s_data_ready) | (switch[12] & t_m_data_1_ready);
assign add_m_data_ready      = (switch[2] | switch[10]) & t_m_data_0_ready;
assign cat_m_data_ready      = (switch[3] | switch[11]) & t_m_data_0_ready;
assign sppf_m_data_ready     = switch[4] & t_m_data_0_ready;
assign upsample_m_data_ready = switch[5] & t_m_data_0_ready;
assign focus_m_data_ready    = (switch[6] & t_m_data_0_ready) | (switch[7] & conv33_s_data_ready);

assign t_m_data_1 = conv11_m_data;
assign t_m_data_1_valid = switch[12] & conv11_m_data_valid;

stream_pipe #(
  .DATA_WIDTH 	(64)	
) pipe_0 (
  .dataIn_valid    (t_s_0_cmd_valid),
  .dataIn_ready    (t_s_0_cmd_ready),
  .dataIn_payload  ({t_s_0_cmd_addr, t_s_0_cmd_len}),
  .dataOut_valid   (s_0_cmd_valid),
  .dataOut_ready   (s_0_cmd_ready),
  .dataOut_payload ({s_0_cmd_addr, s_0_cmd_len}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	(64)	
) pipe_1 (
  .dataIn_valid    (t_s_1_cmd_valid),
  .dataIn_ready    (t_s_1_cmd_ready),
  .dataIn_payload  ({t_s_1_cmd_addr, t_s_1_cmd_len}),
  .dataOut_valid   (s_1_cmd_valid),
  .dataOut_ready   (s_1_cmd_ready),
  .dataOut_payload ({s_1_cmd_addr, s_1_cmd_len}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	(64)	
) pipe_2 (
  .dataIn_valid    (t_s_2_cmd_valid),
  .dataIn_ready    (t_s_2_cmd_ready),
  .dataIn_payload  ({t_s_2_cmd_addr, t_s_2_cmd_len}),
  .dataOut_valid   (s_2_cmd_valid),
  .dataOut_ready   (s_2_cmd_ready),
  .dataOut_payload ({s_2_cmd_addr, s_2_cmd_len}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	(64)	
) pipe_s_cmd_3 (
  .dataIn_valid    (t_s_3_cmd_valid),
  .dataIn_ready    (t_s_3_cmd_ready),
  .dataIn_payload  ({t_s_3_cmd_addr, t_s_3_cmd_len}),
  .dataOut_valid   (s_3_cmd_valid),
  .dataOut_ready   (s_3_cmd_ready),
  .dataOut_payload ({s_3_cmd_addr, s_3_cmd_len}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	(64)	
) pipe_3 (
  .dataIn_valid    (t_m_0_cmd_valid),
  .dataIn_ready    (t_m_0_cmd_ready),
  .dataIn_payload  ({t_m_0_cmd_addr, t_m_0_cmd_len}),
  .dataOut_valid   (m_0_cmd_valid),
  .dataOut_ready   (m_0_cmd_ready),
  .dataOut_payload ({m_0_cmd_addr, m_0_cmd_len}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	(64)	
) pipe_m_cmd_1 (
  .dataIn_valid    (t_m_1_cmd_valid),
  .dataIn_ready    (t_m_1_cmd_ready),
  .dataIn_payload  ({t_m_1_cmd_addr, t_m_1_cmd_len}),
  .dataOut_valid   (m_1_cmd_valid),
  .dataOut_ready   (m_1_cmd_ready),
  .dataOut_payload ({m_1_cmd_addr, m_1_cmd_len}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	(129)	
) pipe_4 (
  .dataIn_valid    (s_data_0_valid),
  .dataIn_ready    (s_data_0_ready),
  .dataIn_payload  ({s_data_0_last, s_data_0}),
  .dataOut_valid   (t_s_data_0_valid),
  .dataOut_ready   (t_s_data_0_ready),
  .dataOut_payload ({t_s_data_0_last, t_s_data_0}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	(129)	
) pipe_5 (
  .dataIn_valid    (s_data_1_valid),
  .dataIn_ready    (s_data_1_ready),
  .dataIn_payload  ({s_data_1_last, s_data_1}),
  .dataOut_valid   (t_s_data_1_valid),
  .dataOut_ready   (t_s_data_1_ready),
  .dataOut_payload ({t_s_data_1_last, t_s_data_1}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	(129)	
) pipe_6 (
  .dataIn_valid    (s_data_2_valid),
  .dataIn_ready    (s_data_2_ready),
  .dataIn_payload  ({s_data_2_last, s_data_2}),
  .dataOut_valid   (t_s_data_2_valid),
  .dataOut_ready   (t_s_data_2_ready),
  .dataOut_payload ({t_s_data_2_last, t_s_data_2}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	(129)	
) pipe_s_3 (
  .dataIn_valid    (s_data_3_valid),
  .dataIn_ready    (s_data_3_ready),
  .dataIn_payload  ({s_data_3_last, s_data_3}),
  .dataOut_valid   (t_s_data_3_valid),
  .dataOut_ready   (t_s_data_3_ready),
  .dataOut_payload ({t_s_data_3_last, t_s_data_3}),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	(128)	
) pipe_7 (
  .dataIn_valid    (t_m_data_0_valid),
  .dataIn_ready    (t_m_data_0_ready),
  .dataIn_payload  (t_m_data_0),
  .dataOut_valid   (m_data_0_valid),
  .dataOut_ready   (m_data_0_ready),
  .dataOut_payload (m_data_0),
  .clk             (clk),
  .reset           (rst)
);

stream_pipe #(
  .DATA_WIDTH 	(128)	
) pipe_m_data_1 (
  .dataIn_valid    (t_m_data_1_valid),
  .dataIn_ready    (t_m_data_1_ready),
  .dataIn_payload  (t_m_data_1),
  .dataOut_valid   (m_data_1_valid),
  .dataOut_ready   (m_data_1_ready),
  .dataOut_payload (m_data_1),
  .clk             (clk),
  .reset           (rst)
);


always @(posedge clk ) begin
    if(rst)begin
        m_conv33_start   <= 1'b0;
        m_conv11_start   <= 1'b0;
        m_add_start      <= 1'b0;
        m_cat_start      <= 1'b0;
        m_sppf_start     <= 1'b0;
        m_upsample_start <= 1'b0;
        m_focus_start    <= 1'b0;
    end
    else begin
        m_conv33_start   <= npu_start_calc & ((npu_calc_type == CONV33  ) | (npu_calc_type == FOCUS_CONV33) | (npu_calc_type == CONV33_CONV11) | (npu_calc_type == CONV11_CONV33) | (npu_calc_type == CONV11_CONV33_ADD) | (npu_calc_type == CONV11_CONV33_CAT) | (npu_calc_type == CONV_CONV_P));
        m_conv11_start   <= npu_start_calc & ((npu_calc_type == CONV11  ) | (npu_calc_type == CONV33_CONV11) | (npu_calc_type == CONV11_CONV33) | (npu_calc_type == CONV11_CONV33_ADD) | (npu_calc_type == CONV11_CONV33_CAT) | (npu_calc_type == CONV_CONV_P));
        m_add_start      <= npu_start_calc & ((npu_calc_type == ADD) | (npu_calc_type == CONV11_CONV33_ADD));
        m_cat_start      <= npu_start_calc & ((npu_calc_type == CAT) | (npu_calc_type == CONV11_CONV33_CAT));
        m_sppf_start     <= npu_start_calc & (npu_calc_type == SPPF    );
        m_upsample_start <= npu_start_calc & (npu_calc_type == UPSAMPLE);
        m_focus_start    <= npu_start_calc & ((npu_calc_type == FOCUS   ) | (npu_calc_type == FOCUS_CONV33));
    end
end

always @(posedge clk ) begin
    if(rst)begin
        calc_end_0 <= 1'b0;
    end
    else begin
        if(m_calc_end)begin
            calc_end_0 <= 1'b0;
        end
        else begin
            calc_end_0 <= (s_conv33_end & ((npu_calc_type == CONV33  ) | (npu_calc_type == FOCUS_CONV33) | (npu_calc_type == CONV11_CONV33) | (npu_calc_type == CONV_CONV_P))) | 
                        (s_conv11_end & ((npu_calc_type == CONV11  ) | (npu_calc_type == CONV33_CONV11))) | 
                        (s_add_end & ((npu_calc_type == ADD) | (npu_calc_type == CONV11_CONV33_ADD))) | 
                        (s_cat_end & ((npu_calc_type == CAT) | (npu_calc_type == CONV11_CONV33_CAT))) | 
                        s_sppf_end | s_upsample_end | 
                        (s_focus_end & (npu_calc_type == FOCUS   )) | 
                        calc_end_0;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        calc_end_1 <= 1'b0;
    end
    else begin
          if(m_calc_end)begin
              calc_end_1 <= 1'b0;
          end
          else begin
              calc_end_1 <= (s_conv11_end & (npu_calc_type == CONV_CONV_P))| 
                            calc_end_1;
          end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        s_calc_end_0 <= 1'b0;
        s_calc_end_1 <= 1'b0;
    end
    else begin
        if(m_calc_end)begin
            s_calc_end_0 <= 1'b0;
            s_calc_end_1 <= 1'b0;
        end
        else begin
            s_calc_end_0 <= (calc_end_0 & m_data_0_last) | s_calc_end_0;
            s_calc_end_1 <= (calc_end_1 & m_data_1_last) | s_calc_end_1;
        end
    end
end

always @(posedge clk ) begin
    if(rst)begin
        m_calc_end <= 1'b0;
    end
    else begin
      if(npu_calc_type == CONV_CONV_P)begin
          m_calc_end <= s_calc_end_0 & s_calc_end_1;
      end
      else begin
          m_calc_end <= s_calc_end_0;
      end
        
    end
end

endmodule