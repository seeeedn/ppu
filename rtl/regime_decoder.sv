



module regime_decoder # (
    parameter WIDTH = 1
) (
    input logic         [      WIDTH-1:0] bits_i,

    output logic signed [$clog2(WIDTH):0] k_o,
    output logic        [$clog2(WIDTH):0] regime_len_o
);

  logic [WIDTH-1:0]       lzc_i;
  logic [$clog2(WIDTH):0] lzc_count;

  assign lzc_i = bits_i[WIDTH-1] ? ~bits_i : bits_i;

  lzc # (
    .WIDTH(WIDTH)
  ) lzc_inst (
    .bits_i(lzc_i),
    .count_o(lzc_count)
  );

  // TODO: lzc_count to k_o

  assign k_o = bits_i[WIDTH-1] ? 1 : 0;
  assign regime_len_o = lzc_count;

endmodule
