// =================================== //
//           Float Decoder             //
// =================================== //

module float_decoder # (
    parameter WIDTH = 32,
    parameter EXP_SIZE = (WIDTH == 64) ? 11 : (WIDTH == 32) ? 8 : 5,
    parameter MANT_SIZE = (WIDTH == 64) ? 52 : (WIDTH == 32) ? 23 : 10
) (
    input logic   [    WIDTH-1:0] float_i,

    output logic                  sign_o,
    // Float exponent bits +1 bit for subnormals
    output signed [   EXP_SIZE:0] exp_o,
    output logic  [MANT_SIZE-1:0] frac_o,
    // Float is either not a number (NaN) or +-inf
    output logic                  special_o
);
  localparam EXP_BIAS = (WIDTH == 64) ? 1023 :
                        (WIDTH == 32) ? 127 : 15;

  logic [ EXP_SIZE-1:0] exp_bits;
  logic [MANT_SIZE-1:0] mant_bits;
  assign exp_bits = float_i[WIDTH-2 -: EXP_SIZE];
  assign mant_bits = float_i[MANT_SIZE-1:0];

  logic is_nan;
  logic is_inf;
  logic is_sub;
  assign is_nan = &exp_bits && |mant_bits;
  assign is_inf = &exp_bits && !(|mant_bits);
  assign is_sub = ~|exp_bits && |mant_bits;

  logic [ EXP_SIZE-1:0] biased_exp;
  assign biased_exp = is_sub ? 1 : float_i[WIDTH-2 -: EXP_SIZE];

  logic [$clog2(MANT_SIZE):0] lzc_mant;
  logic [$clog2(MANT_SIZE):0] subnormal_ext;

  assign subnormal_ext = is_sub ? lzc_mant : 0;

  lzc # (
    .WIDTH(MANT_SIZE)
  ) lzc_inst (
    .bits_i(mant_bits),
    .count_o(lzc_mant)
  );

  assign sign_o    = float_i[WIDTH-1];
  assign exp_o     = biased_exp - EXP_SIZE'(EXP_BIAS) - EXP_SIZE'(subnormal_ext);
  assign frac_o    = is_sub ? (mant_bits << lzc_mant) : mant_bits;
  assign special_o = is_nan || is_inf;
endmodule
