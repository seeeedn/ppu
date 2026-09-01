



module regime_decoder # (
    parameter WIDTH = 1,
    parameter COUNT_W = $clog2(WIDTH)
) (
    input logic [WIDTH-1:0]             in,
    output logic signed [COUNT_W:0]     k_o,
    output logic [COUNT_W-1:0]          regime_len_o
);
    
logic ref = in[WIDTH-1];

always_comb begin
    int count = 0;

    for (int i = WIDTH-1; i >= 0; i--) begin
        if (in[i] == ref) begin
            count++;
        end
        else begin
            break;
        end
    end

    if (ref == 1'b1) begin
        k_o = count - 1; 
    end
    else begin
        k_o = -count;
    end

    regime_len_o = count + 1;
end

endmodule
