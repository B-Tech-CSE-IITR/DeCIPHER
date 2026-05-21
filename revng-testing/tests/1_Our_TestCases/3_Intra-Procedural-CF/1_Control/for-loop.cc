#include <stdio.h>

/* Fixed-bound for-loop.  Symbolic x is the initial accumulator value so
   KLEE verifies: for all x, sum == x + (1+2+3+4+5) == x + 15.
   This tests both the loop induction arithmetic and the += accumulation. */
int main(int argc, char *argv[]) {
    int x   = (argc > 1) ? (int)(signed char)argv[1][0] : 0;
    int sum = x;
    for (int i = 1; i <= 5; i++) {
        sum += i;
    }
    printf("Sum: %d\n", sum);
    return sum;
}
