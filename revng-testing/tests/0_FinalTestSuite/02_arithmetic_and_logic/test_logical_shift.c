/*
 * FEATURE : Logical right shift — unsigned >> k  (LSHR IR instruction)
 * INPUTS  : x  — argv[1][0]  unsigned byte  [0, 255]
 *           k  — argv[1][1]  shift amount   [0, 7]
 * OUTPUT  : shifted value — vacated bits must be zero-filled
 *
 * KLEE checks:
 *   - return-code equality for all (x, k) combinations
 *   - x ≥ 128 with k > 0 must produce a smaller positive result (zero fill)
 *   - k = 0 must leave x unchanged
 *   - k = 7 on x = 255 must produce 1
 *
 * Contrast with test_arithmetic_shift: for x ≥ 128 the two shift types
 * produce different results, making this a discriminating test.
 * The decompiler must emit 'lshr' (logical) not 'ashr' (arithmetic).
 */

static unsigned int logical_rshift(unsigned int x, unsigned int k)
{
    return x >> k;
}

int main(int argc, char **argv)
{
    unsigned int x = (argc > 1) ? (unsigned int)(unsigned char)argv[1][0] : 0u;
    unsigned int k = (argc > 1) ? (unsigned int)((unsigned char)argv[1][1] & 0x07u) : 0u;
    return (int)logical_rshift(x, k);
}
