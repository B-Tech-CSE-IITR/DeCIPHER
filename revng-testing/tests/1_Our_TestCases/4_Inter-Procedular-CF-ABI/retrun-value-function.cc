#include <stdio.h>

/* Return-value passing: get_value() returns 42 through rax.
   Returning x from main verifies that the callee's return value
   is correctly propagated to the caller in the lifted IR. */
int get_value(void) {
    return 42;
}

int main(void) {
    int x = get_value();
    printf("Value: %d\n", x);
    return x;
}
