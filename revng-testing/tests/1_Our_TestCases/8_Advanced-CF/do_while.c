#include <stdio.h>

/* do-while loop: the body ALWAYS executes at least once, unlike while.
   This changes the structure of the loop header in the CFG — the condition
   is evaluated at the BOTTOM rather than the top.
   Symbolic x = initial accumulator; fixed 5 iterations keeps KLEE bounded.
   KLEE verifies: for all x, result == x + (0+1+2+3+4) == x + 10. */
int main(int argc, char *argv[]) {
    int x = (argc > 1) ? (int)(signed char)argv[1][0] : 3;

    /* do-while: sum starts at x, adds 0..4 regardless of x */
    int sum = x;
    int i = 0;
    do {
        sum += i;
        i++;
    } while (i < 5);

    printf("sum=%d i=%d\n", sum, i);
    return sum;
}
