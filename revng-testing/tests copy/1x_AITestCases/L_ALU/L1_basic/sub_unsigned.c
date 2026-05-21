// Test: unsigned subtraction
// Focus: Unsigned wrap behavior, borrow flag
// Check: CF flag handling in IR

#include <stdio.h>

int main() {
    unsigned int a = 100;
    unsigned int b = 50;
    unsigned int c = a - b;
    printf("Basic: %u\n", c);
    
    // Wrap case
    unsigned int x = 0;
    unsigned int y = 1;
    unsigned int z = x - y;
    printf("Wrapped: %u (expected: %u)\n", z, 0xFFFFFFFFU);
    
    return 0;
}
