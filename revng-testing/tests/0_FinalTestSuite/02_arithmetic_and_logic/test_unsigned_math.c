/*
 * FEATURE : Zero extension (ZEXT) and unsigned division / modulo (UDIV, UREM)
 * INPUTS  : a  — argv[1][0]  unsigned byte  [0, 255]
 *           b  — argv[1][1]  unsigned nibble [0, 15]   (divisor)
 * OUTPUT  : XOR of quotient, remainder, and zero-extended intermediate
 *
 * KLEE checks:
 *   - return-code equality for all (a, b) including b = 0  (guarded path)
 *   - ZEXT: narrowing to unsigned char then widening to unsigned int must
 *           zero-fill the upper 24 bits (contrast with SEXT in test_signed_math)
 *   - UDIV: lifted IR must emit 'udiv', not 'sdiv' — sign mismatch would
 *           produce wrong results for values ≥ 128
 *   - UREM: result is always non-negative (no sign propagation)
 */

static unsigned int unsigned_ops(unsigned int a, unsigned int b)
{
    /* zero extension: only the low 8 bits survive, high bits become 0 */
    unsigned char narrow   = (unsigned char)a;
    unsigned int  extended = (unsigned int)narrow;

    if (b == 0u)
        return extended;           /* guard: avoid division by zero */

    unsigned int quotient  = extended / b;
    unsigned int remainder = extended % b;

    return quotient ^ (remainder << 4) ^ extended;
}

int main(int argc, char **argv)
{
    unsigned int a = (argc > 1) ? (unsigned int)(unsigned char)argv[1][0] : 0u;
    /* Mask b to [0, 15] to bound the result space. */
    unsigned int b = (argc > 1) ? (unsigned int)((unsigned char)argv[1][1] & 0x0Fu) : 1u;
    return (int)unsigned_ops(a, b);
}
