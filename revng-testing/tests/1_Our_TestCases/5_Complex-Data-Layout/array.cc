#include <stdio.h>

/* Symbolic x is added to the array sum so KLEE verifies:
   for all x, result == x + (1+2+3+4+5) == x + 15.
   This tests both array element loads and loop accumulation. */
int main(int argc, char *argv[]) {
    int x   = (argc > 1) ? (int)(signed char)argv[1][0] : 0;
    int arr[5] = {1, 2, 3, 4, 5};
    int sum = x;
    for (int i = 0; i < 5; i++) {
        sum += arr[i];
    }
    printf("Sum: %d\n", sum);
    return sum;
}
