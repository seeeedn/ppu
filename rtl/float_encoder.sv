



module float_encoder
    import posit_pkg::EXP_LEN;
# (
    parameter WIDTH = 32,
    parameter EXP_SIZE = (WIDTH == 64) ? 11 : (WIDTH == 32) ? 8 : 5,
    parameter MANT_SIZE = (WIDTH == 64) ? 52 : (WIDTH == 32) ? 23 : 10
) (
    input logic                    sign_i,
    input logic signed [EXP_LEN:0] exp_i,
    input logic        [     63:0] frac_i,
    input logic                    special_i,

    output logic       [WIDTH-1:0] float_o
);

  localparam EXP_BIAS = (WIDTH == 64) ? 1023 :
                        (WIDTH == 32) ? 127 : 15;

  logic is_sub;
  assign is_sub = (exp_i <= (1 - EXP_SIZE'(EXP_BIAS))) ? 1 : 0;

  logic                 sign;
  logic [ EXP_SIZE-1:0] biased_exp;
  logic [MANT_SIZE-1:0] frac;

  always_comb begin

    // TODO: round fraction

    if (special_i) begin
      sign = 1'b0;
      biased_exp = 'b1;
      frac = {1'b1, {(MANT_SIZE-1){1'b0}}};
    end
    else if (is_sub) begin
      sign = sign_i;
      biased_exp = 'b0;
      frac = frac_i >> ((1 - EXP_BIAS) - exp_i);
    end
    else begin
      sign = sign_i;
      biased_exp = exp_i + EXP_SIZE'(EXP_BIAS);
      frac = frac_i;
    end
  end

  assign float_o = {sign, biased_exp, frac};

endmodule
