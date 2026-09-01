


import posit_pkg::*;
module posit_decoder # (
    parameter N,
    parameter ES
) (
    input logic [N-1:0]                     posit_i,

    output logic                            sign_o,
    // max exponent length is log2(N) + ES
    output logic signed [POSIT_EXP_LEN:0]   exp_o,
    output logic [63:0]                     frac_o,
    output logic                            zero_o,
    output logic                            nar_o
);

    // k denotes the regime value
    logic signed [MAX_REG_LEN-1:0] k;
    // actual length of the regime field
    logic [MAX_REG_LEN-1:0] regime_len;
    // bit field that denotes the possible regime field
    logic [N-2:0] reg_bits;

    assign reg_bits = (posit_i[N-1] == 1'b0) ? posit_i[N-2:0] : (~posit_i[N-2:0] + 1);

    regime_decoder #(
        .WIDTH(N-1)
    ) reg_decoder_inst (
        .in(reg_bits),
        .k_o(k),
        .regime_len_o(regime_len)
    );

    // exponent field of the posit
    logic [ES-1:0] exp;

    generate
        if (ES != 0)
            assign exp = posit_i[N-1-regime_len -: ES];
        else
            assign exp = 'b0;
    endgenerate

    assign sign_o = posit_i[N-1];
    assign exp_o = (k << ES) + exp;
    assign frac_o = posit_i[N-1-regime_len-ES:0];

    assign zero_o = (posit_i == 'b0) ? 1'b1 : 1'b0;
    assign nar_o = (posit_i == {1'b1, 'b0}) ? 1'b1 : 1'b0;

endmodule
