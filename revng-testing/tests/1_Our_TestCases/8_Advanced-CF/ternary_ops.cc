#include <stdio.h>

/* Ternary operator in various contexts.
   Simple ternaries (max, abs) often compile to a conditional-move (CMOV)
   instruction rather than a branch, which revng must lift to an LLVM
   'select' instruction.  Clamp chains two ternaries and tests the nested case.
   Symbolic x drives all three functions so KLEE explores x<0, x==0, x>0,
   x<lo, x>hi, and x-in-range paths in a single run. */

int imax(int a, int b)               { return a > b ? a : b; }
int iabs(int a)                      { return a < 0 ? -a : a; }
int clamp(int v, int lo, int hi)     { return v < lo ? lo : (v > hi ? hi : v); }

int main(int argc, char *argv[]) {
    int x = (argc > 1) ? (int)(signed char)argv[1][0] : 10;

    int m = imax(x, 5);       /* max(x, 5) */
    int a = iabs(x);           /* |x|        */
    int c = clamp(x, -10, 10); /* clamp to [-10,10] */

    printf("max=%d abs=%d clamp=%d\n", m, a, c);

    /* KLEE verifies each result for all symbolic x in [-128,127] */
    return m ^ (a << 8) ^ (c & 0xFF);
}
