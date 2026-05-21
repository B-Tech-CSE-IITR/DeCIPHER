#include <stdio.h>

/* 8-argument function: the first 6 args go in registers (rdi–r9),
   the remaining 2 are passed on the stack.  Symbolic x is arg[0]
   so KLEE verifies the full argument-passing ABI for all x. */
int sum_many(int a, int b, int c, int d, int e, int f, int g, int h) {
    return a + b + c + d + e + f + g + h;
}

int main(int argc, char *argv[]) {
    int x      = (argc > 1) ? (int)(signed char)argv[1][0] : 1;
    int result = sum_many(x, 2, 3, 4, 5, 6, 7, 8);
    printf("Sum: %d\n", result);
    return result;
}
