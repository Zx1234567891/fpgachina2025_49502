module npu_dut (
    input      clk              ,
    input      rst              ,

    input      conv33_start     ,
    input      conv11_start     ,
    input      add_start        ,
    input      cat_start        ,
    input      sppf_start       ,
    input      upsample_start   ,
    input      focus_start      ,

    output reg conv33_calc_end  ,
    output reg conv11_calc_end  ,
    output reg add_calc_end     ,
    output reg cat_calc_end     ,
    output reg sppf_calc_end    ,
    output reg upsample_calc_end,
    output reg focus_calc_end    
);

reg [5:0] s_conv33_start  ;
reg [5:0] s_conv11_start  ;
reg [5:0] s_add_start     ;
reg [5:0] s_cat_start     ;
reg [5:0] s_sppf_start    ;
reg [5:0] s_upsample_start;
reg [5:0] s_focus_start   ;

always @(posedge clk ) begin
    if(rst)begin
        s_conv33_start   <= 6'd0;
        s_conv11_start   <= 6'd0;
        s_add_start      <= 6'd0;
        s_cat_start      <= 6'd0;
        s_sppf_start     <= 6'd0;
        s_upsample_start <= 6'd0;
        s_focus_start    <= 6'd0;
    end
    else begin
        s_conv33_start   <= {s_conv33_start  [4:0], conv33_start  };
        s_conv11_start   <= {s_conv11_start  [4:0], conv11_start  };
        s_add_start      <= {s_add_start     [4:0], add_start     };
        s_cat_start      <= {s_cat_start     [4:0], cat_start     };
        s_sppf_start     <= {s_sppf_start    [4:0], sppf_start    };
        s_upsample_start <= {s_upsample_start[4:0], upsample_start};
        s_focus_start    <= {s_focus_start   [4:0], focus_start   };
    end
end

always @(posedge clk ) begin
    if(rst)begin
        conv33_calc_end   <= 1'b0;
        conv11_calc_end   <= 1'b0;
        add_calc_end      <= 1'b0;
        cat_calc_end      <= 1'b0;
        sppf_calc_end     <= 1'b0;
        upsample_calc_end <= 1'b0;
        focus_calc_end    <= 1'b0;
    end
    else begin
        conv33_calc_end   <= s_conv33_start  [5];
        conv11_calc_end   <= s_conv11_start  [5];
        add_calc_end      <= s_add_start     [5];
        cat_calc_end      <= s_cat_start     [5];
        sppf_calc_end     <= s_sppf_start    [5];
        upsample_calc_end <= s_upsample_start[5];
        focus_calc_end    <= s_focus_start   [5];
    end
end
    
endmodule