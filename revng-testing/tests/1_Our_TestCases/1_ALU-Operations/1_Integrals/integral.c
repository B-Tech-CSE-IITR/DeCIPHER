#include <stdio.h>

/* argv[1][0] is a symbolic byte from the KLEE wrapper.
   Casting to signed char gives a symbolic integer in [-128, 127].
   All 10 arithmetic/bitwise results are XOR-packed into the return value,
   so KLEE verifies every computation for every possible value of 'a'. */
int main(int argc, char *argv[]) {
    int a = (argc > 1) ? (int)(signed char)argv[1][0] : 10;
    int b = -110; /* concrete divisor — never zero */

    int add         = a + b;
    int subtract    = a - b;
    int multiply    = a * b;
    int divide      = a / b;
    int modulus     = a % b;
    int shift_left  = a << 1;
    int shift_right = a >> 1;
    int bitwise_and = a & b;
    int bitwise_or  = a | b;
    int bitwise_xor = a ^ b;

    printf("add: %d\n",         add);
    printf("subtract: %d\n",    subtract);
    printf("multiply: %d\n",    multiply);
    printf("divide: %d\n",      divide);
    printf("modulus: %d\n",     modulus);
    printf("shift_left: %d\n",  shift_left);
    printf("shift_right: %d\n", shift_right);
    printf("bitwise_and: %d\n", bitwise_and);
    printf("bitwise_or: %d\n",  bitwise_or);
    printf("bitwise_xor: %d\n", bitwise_xor);

    return add ^ subtract ^ multiply ^ divide ^ modulus
         ^ shift_left ^ shift_right ^ bitwise_and ^ bitwise_or ^ bitwise_xor;
}
