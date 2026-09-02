package posit_pkg;

localparam N = 32;
localparam ES = 3;

localparam MAX_REG_LEN = $clog2(N);
localparam POSIT_EXP_LEN = MAX_REG_LEN + ES;

// Exponent field of the intermediate representation
// is fit to the max exp size of the posit rep or a double exp
localparam DOUBLE_EXP_LEN = 11;
localparam EXP_LEN = (POSIT_EXP_LEN > DOUBLE_EXP_LEN) ? POSIT_EXP_LEN : DOUBLE_EXP_LEN;

typedef struct {
    logic sign;
    logic signed [EXP_LEN:0] exp;
    logic [63:0] frac;
    logic is_zero;
    // NaR for posits, NaN for floats
    logic is_special;
} ir_t;

endpackage
