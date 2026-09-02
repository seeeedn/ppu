module lzc # (
    parameter WIDTH = 32
) (
    input logic [WIDTH-1:0] bits_i,

    output logic [$clog2(WIDTH):0] count_o
);
  localparam WIDTH_LO = WIDTH / 2;
  localparam WIDTH_HI = WIDTH - WIDTH_LO;

  generate
    if (WIDTH > 3) begin : gen_lzc
      logic [$clog2(WIDTH_LO):0] count_lo;
      logic [$clog2(WIDTH_HI):0] count_hi;

      lzc # (
        .WIDTH(WIDTH_LO)
      ) lzc_inst_lo (
        .bits_i(bits_i[WIDTH_LO-1:0]),
        .count_o(count_lo)
      );

      lzc # (
        .WIDTH(WIDTH_HI)
      ) lzc_inst_hi (
        .bits_i(bits_i[WIDTH-1:WIDTH_LO]),
        .count_o(count_hi)
      );

      always_comb begin
        if (count_hi < $clog2(WIDTH)'(WIDTH_HI))
          count_o = $bits(count_o)'(count_hi);
        else
          count_o = $clog2(WIDTH)'(WIDTH_HI) + $bits(count_o)'(count_lo);
      end
  end
  else if (WIDTH == 3) begin : gen_root_odd
    assign count_o = (bits_i == 3'b000) ? 3 :
                     (bits_i == 3'b001) ? 2 :
                     (bits_i[WIDTH-1:1] == 2'b01) ? 1 :
                     0;
  end
  else begin : gen_root_even
    assign count_o = (bits_i == 2'b00) ? 2 :
                     (bits_i == 2'b01) ? 1 :
                     0;
  end
  endgenerate

endmodule
