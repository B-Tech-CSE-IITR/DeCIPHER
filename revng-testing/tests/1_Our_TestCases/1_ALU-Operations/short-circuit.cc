#include <cstdio>

/* Symbolic 'a' drives the short-circuit branches: KLEE forks on a==0 vs a!=0.
   For each expression the result flag and the post-expression value of b are
   both encoded in the return value, so a missed or spurious side-effect is caught. */
int main(int argc, char *argv[]) {
    int a = (argc > 1) ? (int)(signed char)argv[1][0] : 5;
    int b = 0;

    /* AND: b=10 assigned only if a != 0 */
    int r1 = a && (b = 10);
    int b1 = b;
    printf("a&&(b=10): r=%d b=%d\n", r1, b1);

    /* AND: a is 0 — b=20 must NOT be evaluated */
    b = 0;
    int r2 = 0 && (b = 20);
    int b2 = b;
    printf("0&&(b=20): r=%d b=%d\n", r2, b2);

    /* OR: a is 1 — b=30 must NOT be evaluated */
    b = 0;
    int r3 = 1 || (b = 30);
    int b3 = b;
    printf("1||(b=30): r=%d b=%d\n", r3, b3);

    /* OR: b=40 assigned only if a == 0 */
    b = 0;
    int r4 = a || (b = 40);
    int b4 = b;
    printf("a||(b=40): r=%d b=%d\n", r4, b4);

    /* Pack all result flags and side-effect values into return.
       Bits 0-3: result flags (1 bit each).
       b1 and b4 are the only values that vary with symbolic 'a'. */
    return (r1 & 1) | ((b1 != 0) << 1)
         | (r2 << 2) | (b2 << 3)
         | (r3 << 4) | (b3 << 5)
         | ((r4 & 1) << 6) | ((b4 != 0) << 7);
}
