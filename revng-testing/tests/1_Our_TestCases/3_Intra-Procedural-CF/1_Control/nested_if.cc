#include <stdio.h>

/* Nested if/else: three reachable outcomes with distinct return codes.
   Symbolic 'a' drives the outer condition; b=25 (concrete) drives the inner.
   KLEE explores a<=10 and a>10 paths; the inner fork (b>20) is always true. */
int main(int argc, char *argv[]) {
    int a = (argc > 1) ? (int)(signed char)argv[1][0] : 19;
    int b = 25;
    int result;
    if (a > 10) {
        if (b > 20) {
            printf("a>10 and b>20\n");
            result = 3;
        } else {
            printf("a>10 but b<=20\n");
            result = 2;
        }
    } else {
        printf("a<=10\n");
        result = 1;
    }
    return result;
}
