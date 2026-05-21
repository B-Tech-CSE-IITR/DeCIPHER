#include <stdio.h>

/* Symbolic x is passed as a function argument.
   KLEE verifies: for all x, add(x,3) == x+3 in both the original
   and the lifted IR, testing that argument passing (rdi/rsi ABI) is preserved. */
int add(int a, int b) {
    return a + b;
}

int main(int argc, char *argv[]) {
    int x      = (argc > 1) ? (int)(signed char)argv[1][0] : 5;
    int result = add(x, 3);
    printf("Result: %d\n", result);
    return result;
}
