module lzc_tb # (
    parameter N = 32
);

  logic [N-1:0] bits_i;
  logic [$clog2(N):0] got;

  function automatic int ref_lzc(logic [N-1:0] x);
    for (int i = N-1; i >= 0; i--) begin
      if (x[i])
        return N-1-i;
    end

    return N;
  endfunction

  int expected;

  lzc # (
    .WIDTH(N)
  ) dut (
    .bits_i(bits_i),
    .count_o(got)
  );

  initial begin
    static int passed = 0;

    $dumpfile("sim/waves/lzc.vcd");
    $dumpvars(0, lzc_tb);

    for (int i = 0; i < 2**N; i++) begin
      // Generate a random input
      bits_i = $bits(bits_i)'($urandom%(2**N - 1));

      #1;

      expected = ref_lzc(bits_i);

      assert (got == $bits(got)'(expected))
        passed++;
        else $warning(
          "LZC mismatch: in=%b got=%0d expected=%0d",
          bits_i, got, expected
        );
    end

    $display("LZC test complete");
    $display("Passed: %0d/%0d", passed, 2**N);
    $finish;
  end

endmodule
