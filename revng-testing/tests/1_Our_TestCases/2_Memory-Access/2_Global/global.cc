#include <stdio.h>

/* Global variable 'x' lives in the .data segment, accessed via segmentRef.
   Returning 'y' verifies that the global read and the arithmetic on it
   are correctly reproduced in the lifted IR. */
int x = 0;
int y;

int main(void) {
    y = x + 1;
    printf("y = %d\n", y);
    return y;
}
