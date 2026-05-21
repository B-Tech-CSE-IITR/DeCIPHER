// Test: unsigned + unsigned addition
// Focus: Unsigned semantics, wrap behavior
// Check: CF flag handling, nuw attributes

#include <stdio.h>

int main() {
    unsigned int a = 4000000000U;
    unsigned int b = 300000000U;
    unsigned int c = a + b;
    printf("Result: %u\n", c);
    
    // Wrap case
    unsigned int x = 4294967295U; // UINT_MAX
    unsigned int y = 1U;
    unsigned int z = x + y;
    printf("Wrapped: %u\n", z);
    
    return 0;
}
