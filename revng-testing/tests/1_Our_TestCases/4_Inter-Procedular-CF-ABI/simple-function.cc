#include <stdio.h>

/* Void function call: print_hello() has no return value to encode.
   The format-string comparison already verifies it was called exactly once.
   Returning 0 is correct — there is nothing else to check here. */
void print_hello(void) {
    printf("Hello\n");
}

int main(void) {
    print_hello();
    return 0;
}
