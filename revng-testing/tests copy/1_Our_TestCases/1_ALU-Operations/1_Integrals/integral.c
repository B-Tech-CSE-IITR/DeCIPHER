#include <stdio.h>

int main()
{
    int a = 10;
    int b = 3;

    // Arithmetic operations
    int add = a + b;
    int subtract = a - b;
    int multiply = a * b;
    int divide = a / b;
    int modulus = a % b;

    // Bitwise operations
    int shift_left = a << 1;
    int shift_right = a >> 1;
    int bitwise_and = a & b;
    int bitwise_or = a | b;
    int bitwise_xor = a ^ b;

    printf("add: %d\n", add);
    printf("subtract: %d\n", subtract);
    printf("multiply: %d\n", multiply);
    printf("divide: %d\n", divide);
    printf("modulus: %d\n", modulus);
    printf("shift_left: %d\n", shift_left);
    printf("shift_right: %d\n", shift_right);
    printf("bitwise_and: %d\n", bitwise_and);
    printf("bitwise_or: %d\n", bitwise_or);
    printf("bitwise_xor: %d\n", bitwise_xor);

    return 0;
}