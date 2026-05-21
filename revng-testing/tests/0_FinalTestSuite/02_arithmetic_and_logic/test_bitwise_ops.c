/*
 * FEATURE : Bitwise AND, OR, XOR, NOT
 * INPUTS  : a  — argv[1][0]  unsigned byte  [0, 255]
 *           b  — argv[1][1]  unsigned byte  [0, 255]
 * OUTPUT  : four 8-bit results packed into a single 32-bit return value
 *
 * KLEE checks:
 *   - return-code equality for all (a, b) pairs
 *   - AND  : bits clear only when both operand bits are 0
 *   - OR   : bits set   when either operand bit is 1
 *   - XOR  : bits set   when exactly one operand bit is 1
 *   - NOT  : bit complement of the first operand
 *
 * Bit packing (non-overlapping 8-bit fields):
 *   bits [31:24] = ~a & 0xFF   (NOT a)
 *   bits [23:16] = a ^ b       (XOR)
 *   bits [15: 8] = a | b       (OR)
 *   bits [ 7: 0] = a & b       (AND)
 *
 * Since a, b ∈ [0, 255] all partial results fit in 8 bits; the packing
 * introduces no information loss and KLEE can compare all 65536 (a,b) pairs.
 */

static int bitwise_ops(unsigned int a, unsigned int b)
{
    unsigned int r_and = a & b;
    unsigned int r_or  = a | b;
    unsigned int r_xor = a ^ b;
    unsigned int r_not = (~a) & 0xFFu;

    unsigned int packed =  r_and
                        | (r_or  << 8)
                        | (r_xor << 16)
                        | (r_not << 24);
    return (int)packed;
}

int main(int argc, char **argv)
{
    unsigned int a = (argc > 1) ? (unsigned int)(unsigned char)argv[1][0] : 0u;
    unsigned int b = (argc > 1) ? (unsigned int)(unsigned char)argv[1][1] : 0u;
    return bitwise_ops(a, b);
}
