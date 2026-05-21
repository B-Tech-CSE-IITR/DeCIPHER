#include <stdio.h>

/* Static local variable: unlike an automatic variable, a static local lives
   in .bss/.data and its value persists across calls.
   Revng accesses it through a segmentRef pointer; the stub embeds the
   initial .bss bytes (all zeros).  Each call must READ the current value,
   increment it, WRITE it back, and RETURN the new value.
   Three sequential calls verify that the write-back is correctly lifted:
   if revng reads but doesn't write, all three calls return 1. */
int counter(void) {
    static int count = 0;
    count++;
    return count;
}

int main(void) {
    int a = counter();   /* 1 */
    int b = counter();   /* 2 */
    int c = counter();   /* 3 */

    printf("a=%d b=%d c=%d\n", a, b, c);

    /* Correct: 1 ^ (2<<4) ^ (3<<8) = 1 ^ 32 ^ 768 = 801 */
    return a ^ (b << 4) ^ (c << 8);
}
