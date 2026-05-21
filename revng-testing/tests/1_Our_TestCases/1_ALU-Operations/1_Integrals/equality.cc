#include <stdio.h>

/* Symbolic 'a' vs concrete 'b=10' exercises all comparison operators.
   KLEE explores a < b, a == b, and a > b in one run.
   Signed vs unsigned comparison divergence is also checked.
   All 8 boolean results are packed into the return value (1 bit each). */
int main(int argc, char *argv[]) {
    int a = (argc > 1) ? (int)(signed char)argv[1][0] : 10;
    int b = 10;

    int eq  = (a == b);
    int neq = (a != b);
    int gt  = (a > b);
    int lt  = (a < b);
    int gte = (a >= b);
    int lte = (a <= b);

    printf("a=%d b=%d\n", a, b);
    printf("a==b: %d\n", eq);
    printf("a!=b: %d\n", neq);
    printf("a>b:  %d\n", gt);
    printf("a<b:  %d\n", lt);
    printf("a>=b: %d\n", gte);
    printf("a<=b: %d\n", lte);

    /* Signed vs unsigned: with a=-1, signed(-1)>signed(-2) is true
       but unsigned(-1) > unsigned(-2) depends on wrap-around. */
    int y = a;
    int z = a - 1;
    int signed_gt   = (y > z);
    int unsigned_gt = ((unsigned int)y > (unsigned int)z);

    printf("y=%d z=%d\n",           y, z);
    printf("signed y>z:   %d\n",    signed_gt);
    printf("unsigned y>z: %d\n",    unsigned_gt);

    return  (eq)
          | (neq       << 1)
          | (gt        << 2)
          | (lt        << 3)
          | (gte       << 4)
          | (lte       << 5)
          | (signed_gt << 6)
          | (unsigned_gt << 7);
}
