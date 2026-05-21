// Test: mixed signed/unsigned addition
// Focus: Type promotion and conversion semantics
// Check: Correct sign handling after lift

#include <stdio.h>

int main() {
    int a = -100;
    unsigned int b = 200U;
    unsigned int c = a + b; // a promoted to unsigned
    printf("Result: %u\n", c);
    
    signed int x = 100;
    unsigned int y = 4294967295U;
    unsigned int z = x + y;
    printf("Mixed: %u\n", z);
    
    return 0;
}
