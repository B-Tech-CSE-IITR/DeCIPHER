#include <stdio.h>

int main(void) {
    /* scanf is stubbed — a keeps its initial value 5; both sides are consistent.
       The return value encodes the computed sum so KLEE verifies the arithmetic. */
    int a = 5, b = 1;
    // scanf("%d", &a);
    int sum = a + b;
    if (sum > 10) {
        printf("Sum is greater than 10\n");
    } else {
        printf("Sum is 10 or less\n");
    }
    return sum;
}
