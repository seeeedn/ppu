module float_tb
  import posit_pkg::EXP_LEN;
# (
    parameter WIDTH = 32
);
  function automatic logic [31:0] random_float_bits(
      real min_val,
      real max_val
  );
    real r;

    r = min_val + ($urandom() / 4294967295.0) * (max_val - min_val);
    return $shortrealtobits(shortreal'(r));
  endfunction

  function automatic logic [31:0] random_subnormal_bits();
    logic sign;
    logic [22:0] fraction;

    sign = $urandom_range(0, 1);
    fraction = $urandom_range(1, 23'h7ffffe);

    return {sign, 8'b0, fraction};
  endfunction

  logic [WIDTH-1:0] float_i;

  logic sign;
  logic signed [EXP_LEN:0] exp;
  logic [63:0] frac;
  logic special;

  logic [WIDTH-1:0] float_o;

  float_decoder # (
    .WIDTH(WIDTH)
  ) float_dec_inst (
    .float_i(float_i),
    .sign_o(sign),
    .exp_o(exp),
    .frac_o(frac),
    .special_o(special)
  );

  float_encoder # (
    .WIDTH(WIDTH)
  ) float_enc_inst (
    .sign_i(sign),
    .exp_i(exp),
    .frac_i(frac),
    .float_o(float_o)
  );

  initial begin
    static int passed_float = 0;
    static int passed_subnormal = 0;

    $dumpfile("sim/waves/float.vcd");
    $dumpvars(0, float_tb);

    for (int i = 0; i < 10; i++) begin
      // Generate a random float
      float_i = random_float_bits(-5, 5);

      #1;

      assert (float_i == float_o)
        passed_float++;
        else $warning(
          "Float mismatch: got=%b expected=%b",
          float_o, float_i
        );
    end

    for (int i = 0; i < 10; i++) begin
      // Generate a random float
      float_i = random_subnormal_bits();

      #1;

      assert (float_i == float_o)
        passed_subnormal++;
        else $warning(
          "Subnormal mismatch: got=%b expected=%b",
          float_o, float_i
        );
    end

    $display("Float test complete");
    $display("Float passed: %0d/%0d", passed_float, 10);
    $display("Subnormal passed: %0d/%0d", passed_subnormal, 10);
    $finish;
  end

endmodule
