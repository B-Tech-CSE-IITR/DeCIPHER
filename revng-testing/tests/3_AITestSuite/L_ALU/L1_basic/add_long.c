// Test: long + long addition
// Focus: 64-bit addition semantics
// Check: Full 64-bit register usage, correct lowering

#include <stdio.h>

int main() {
    long a = 9000000000L;
    long b = 1000000000L;
    long c = a + b;
    printf("Result: %ld\n", c);
    
    // Very large values
    long x = 9223372036854775000LL;
    long y = 100LL;
    long z = x + y;
    printf("Large: %ld\n", z);
    
    return 0;
}
