#include <stdio.h>

/* Bit manipulation patterns common in systems/embedded code.
   Tests that revng correctly lifts combinations of OR/AND/XOR/shift:
   - set bit n:   x | (1 << n)
   - clear bit n: x & ~(1 << n)
   - toggle bit n: x ^ (1 << n)
   - extract bit n: (x >> n) & 1
   - manual popcount (bit-count loop)
   Symbolic x covers all 256 unsigned-byte values so KLEE verifies
   every combination of bits. */
int popcount(unsigned int v) {
    int n = 0;
    while (v) { n += (int)(v & 1u); v >>= 1; }
    return n;
}

int main(int argc, char *argv[]) {
    unsigned int x = (argc > 1) ? (unsigned int)(unsigned char)argv[1][0] : 42u;

    unsigned int set3   = x | (1u << 3);   /* always sets bit 3   */
    unsigned int clr5   = x & ~(1u << 5);  /* always clears bit 5 */
    unsigned int tog1   = x ^ (1u << 1);   /* always toggles bit 1 */
    unsigned int bit4   = (x >> 4) & 1u;   /* extracts bit 4      */
    int          pop    = popcount(x);

    printf("set3=%u clr5=%u tog1=%u bit4=%u pop=%d\n",
           set3, clr5, tog1, bit4, pop);

    return (int)(set3 ^ clr5 ^ tog1 ^ bit4 ^ (unsigned int)pop);
}
