#include <stdio.h>

/* Loop break: the counter value at break time is the result.
   Returning 'i' directly verifies the loop induction variable and
   the break instruction are both correctly lifted. */
int main(void) {
    int i;
    for (i = 0; i < 10; i++) {
        if (i == 5) break;
    }
    printf("i: %d\n", i);
    return i;
}
