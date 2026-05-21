/*
 * FEATURE : Arithmetic right shift — signed >> k  (ASHR IR instruction)
 * INPUTS  : x  — argv[1][0]  signed byte  [-128, 127]
 *           k  — argv[1][1]  shift amount  [0, 7]   (nibble)
 * OUTPUT  : shifted value — sign bit must be propagated into vacated bits
 *
 * KLEE checks:
 *   - return-code equality for all (x, k) combinations
 *   - negative x with k > 0 must produce a negative result (sign fill)
 *   - k = 0 must leave x unchanged
 *   - k = 7 on a negative x must produce -1 (all bits = sign bit)
 *
 * The critical decompiler property: revng must emit 'ashr' (arithmetic)
 * not 'lshr' (logical) for signed right-shift operations.  An incorrect
 * 'lshr' would produce positive results for negative x.
 */

static int arith_rshift(int x, int k)
{
    return x >> k;
}

int main(int argc, char **argv)
{
    int x = (argc > 1) ? (int)(signed char)argv[1][0]                  : 0;
    int k = (argc > 1) ? (int)((unsigned char)argv[1][1] & 0x07u) : 0;
    return arith_rshift(x, k);
}
