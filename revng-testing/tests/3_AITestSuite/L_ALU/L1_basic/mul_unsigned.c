// Test: unsigned multiplication
// Focus: MUL instruction semantics
// Check: Unsigned multiply without sign extension

#include <stdio.h>

int main() {
    unsigned int a = 12345;
    unsigned int b = 67890;
    unsigned int c = a * b;
    printf("Result: %u\n", c);
    
    // Large values
    unsigned int x = 65535;
    unsigned int y = 65537;
    unsigned int z = x * y;
    printf("Large: %u\n", z);
    
    return 0;
}
