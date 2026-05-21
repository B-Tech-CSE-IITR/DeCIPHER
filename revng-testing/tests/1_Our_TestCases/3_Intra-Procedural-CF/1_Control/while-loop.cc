#include <stdio.h>

/* Fixed-bound while-loop.  Symbolic x is the initial accumulator so
   KLEE verifies: for all x, sum == x + (0+1+2+3+4) == x + 10. */
int main(int argc, char *argv[]) {
    int x   = (argc > 1) ? (int)(signed char)argv[1][0] : 0;
    int sum = x;
    int i   = 0;
    while (i < 5) {
        sum += i;
        i++;
    }
    printf("Sum: %d\n", sum);
    return sum;
}
