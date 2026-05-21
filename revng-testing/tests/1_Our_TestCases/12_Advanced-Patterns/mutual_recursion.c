#include <stdio.h>

/* Mutually recursive functions: is_even calls is_odd and vice versa.
   Unlike self-recursion (factorial), mutual recursion requires revng to
   correctly identify BOTH function bodies and recover the cross-call
   relationship between them.  If revng merges them or misses one, the
   return values will diverge.
   Concrete small inputs keep recursion depth bounded (max 5 calls). */

int is_odd(int n);   /* forward declaration */

int is_even(int n) {
    if (n == 0) return 1;
    return is_odd(n - 1);
}

int is_odd(int n) {
    if (n == 0) return 0;
    return is_even(n - 1);
}

int main(void) {
    int r0 = is_even(0);   /* 1 */
    int r1 = is_odd(1);    /* 1 */
    int r2 = is_even(4);   /* 1 */
    int r3 = is_odd(5);    /* 1 */
    int r4 = is_even(3);   /* 0 */
    int r5 = is_odd(2);    /* 0 */

    printf("e0=%d o1=%d e4=%d o5=%d e3=%d o2=%d\n",
           r0, r1, r2, r3, r4, r5);

    /* Pack all 6 boolean results into the return value (one bit each) */
    return r0 | (r1 << 1) | (r2 << 2) | (r3 << 3) | (r4 << 4) | (r5 << 5);
}
