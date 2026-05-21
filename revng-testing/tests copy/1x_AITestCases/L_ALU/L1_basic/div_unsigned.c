// Test: unsigned division
// Focus: DIV instruction
// Check: udiv lowering, no sign extension

#include <stdio.h>

int main() {
    unsigned int a = 100;
    unsigned int b = 5;
    unsigned int c = a / b;
    printf("Basic: %u\n", c);
    
    // Large dividend
    unsigned int x = 4000000000U;
    unsigned int y = 10;
    unsigned int z = x / y;
    printf("Large: %u\n", z);
    
    return 0;
}
