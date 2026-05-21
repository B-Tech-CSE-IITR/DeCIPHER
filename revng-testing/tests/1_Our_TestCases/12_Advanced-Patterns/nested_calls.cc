#include <stdio.h>

/* Chained / nested function calls where the return value of one call is
   immediately used as the argument of another.  In x86-64, the return
   value sits in rax; the caller must use that register as an argument
   (rdi/rsi) for the next call without spilling.
   Revng must correctly thread the rax-value through the call chain.
   Symbolic x verifies the composition for all inputs. */

int square(int x)        { return x * x; }
int double_it(int x)     { return x * 2; }
int add(int a, int b)    { return a + b; }
int sub(int a, int b)    { return a - b; }

int main(int argc, char *argv[]) {
    int x = (argc > 1) ? (int)(signed char)argv[1][0] : 3;

    /* sum of squares: add(square(x), square(4)) = x²+16 */
    int r1 = add(square(x), square(4));

    /* double the difference: double_it(sub(x, 3)) = 2*(x-3) */
    int r2 = double_it(sub(x, 3));

    /* triple composition: square(double_it(x)) = (2x)² = 4x² */
    int r3 = square(double_it(x));

    printf("r1=%d r2=%d r3=%d\n", r1, r2, r3);

    /* KLEE verifies: for all x, r1==x²+16, r2==2x-6, r3==4x² */
    return r1 ^ (r2 << 8) ^ r3;
}
