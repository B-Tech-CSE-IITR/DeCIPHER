/*
 * FEATURE : Sign extension (SEXT) and signed division / modulo (SDIV, SREM)
 * INPUTS  : a  — argv[1][0]  signed byte divisor  [-128, 127]
 *           b  — argv[1][1]  signed byte dividend  [-8, 7]  (nibble + sign)
 * OUTPUT  : XOR of quotient, remainder, and sign-extended intermediate
 *
 * KLEE checks:
 *   - return-code equality for all (a, b) including b = 0  (guarded path)
 *   - SEXT: narrowing to signed char then widening to int must preserve sign
 *   - SDIV: truncates toward zero — lifted IR must emit 'sdiv', not 'udiv'
 *   - SREM: sign of remainder follows the dividend (C99 §6.5.5)
 *
 * b is masked to [-8, 7] (signed nibble) to keep the result range bounded
 * while still covering positive, negative, and zero divisor cases.
 */

static int signed_ops(int a, int b)
{
    /* sign extension: narrow to i8, then widen back to i32 via SEXT */
    signed char narrow   = (signed char)a;
    int         extended = (int)narrow;

    if (b == 0)
        return extended;           /* guard: avoid division by zero */

    int quotient  = extended / b;
    int remainder = extended % b;

    /* Pack all three values into one int without overflow:
       XOR works because the values are bounded and independent. */
    return quotient ^ (remainder << 8) ^ (extended >> 1);
}

int main(int argc, char **argv)
{
    int a = (argc > 1) ? (int)(signed char)argv[1][0] : 0;
    /* Mask b to signed nibble range [-8, 7] to bound the result space. */
    int b = (argc > 1) ? (int)(signed char)((unsigned char)argv[1][1] & 0x0Fu) - 8 : 1;
    return signed_ops(a, b);
}
