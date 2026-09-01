



module float_encoder # (
    parameter WIDTH = 32,
    parameter EXP_SIZE = (WIDTH == 64) ? 11 : (WIDTH == 32) ? 8 : 5,
    parameter MANT_SIZE = (WIDTH == 64) ? 52 : (WIDTH == 32) ? 23 : 10
) (
    input logic                    sign_i,
    input logic signed [EXP_LEN:0] exp_i,
    input logic        [     63:0] frac_i,

    output logic       [WIDTH-1:0] float_o
);

  localparam EXP_BIAS = (WIDTH == 64) ? 1023 :
                        (WIDTH == 32) ? 127 : 15;

  logic signed [EXP_LEN:0] biased_exp;
  assign biased_exp = exp_i + EXP_BIAS;

  // TODO: shift fraction for subnormals?

  // TODO: round fraction

  assign float_o = {sign_i, biased_exp, frac};

endmodule
