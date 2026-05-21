#include <stdio.h>

/* Symbolic 'x' tests truncating cast to char for all input values.
   The return value is the truncated byte so KLEE verifies the cast result
   directly, not just that the printf format strings match. */
int main(int argc, char *argv[]) {
    int  x = (argc > 1) ? (int)(signed char)argv[1][0] * 1000000 : 100000000;
    char y = (char)x;
    printf("int: %d, char: %d\n", x, y);
    return (int)(unsigned char)y;
}
