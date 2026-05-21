#include <stdio.h>

/* Loop continue: only odd i values (1+3+5+7+9 = 25) reach sum+=i.
   Returning 'sum' verifies that the continue skips exactly the right
   iterations and that the accumulation is correct. */
int main(void) {
    int sum = 0;
    for (int i = 0; i < 10; i++) {
        if (i % 2 == 0) continue;
        sum += i;
    }
    printf("Sum: %d\n", sum);
    return sum;
}
