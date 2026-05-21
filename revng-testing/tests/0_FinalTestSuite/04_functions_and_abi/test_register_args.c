/*
 * FEATURE : Register-passed arguments — x86-64 SysV ABI, 4 int parameters
 * INPUTS  : a–d  — argv[1][0..3]  (four independent symbolic signed bytes)
 * OUTPUT  : weighted sum  a + 2b + 3c + 4d
 *
 * KLEE checks:
 *   - return-code equality for all (a, b, c, d) combinations
 *   - each argument arrives in the correct integer register
 *
 * x86-64 SysV integer argument registers (in order):
 *   arg 1 → rdi   arg 2 → rsi   arg 3 → rdx   arg 4 → rcx
 *
 * Critical decompiler property:
 *   revng must assign each formal parameter to the correct source register.
 *   If arg 2 (rsi) is swapped with arg 3 (rdx), the expression 2b+3c becomes
 *   3b+2c, and KLEE detects the divergence for most (b, c) pairs where b≠c.
 *
 * Distinct integer coefficients {1, 2, 3, 4} make every register-to-parameter
 * mapping error observable without requiring special input values.
 */

static int four_reg_args(int a, int b, int c, int d)
{
    return a + b * 2 + c * 3 + d * 4;
}

int main(int argc, char **argv)
{
    int a = (argc > 1) ? (int)(signed char)argv[1][0] : 0;
    int b = (argc > 1) ? (int)(signed char)argv[1][1] : 0;
    int c = (argc > 1) ? (int)(signed char)argv[1][2] : 0;
    int d = (argc > 1) ? (int)(signed char)argv[1][3] : 0;
    return four_reg_args(a, b, c, d);
}
