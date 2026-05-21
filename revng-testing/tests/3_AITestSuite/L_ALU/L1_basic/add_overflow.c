// Test: Addition with overflow boundary
// Focus: INT_MAX + 1 behavior, carry propagation, OF flag
// Check: nsw attribute handling, overflow flag preservation

#include <stdio.h>
#include <limits.h>

int main() {
    // Signed overflow
    int a = INT_MAX;
    int b = 1;
    int c = a + b;
    printf("Overflow: %d (expected: %d)\n", c, INT_MIN);
    
    // Near overflow
    int x = INT_MAX - 1;
    int y = 1;
    int z = x + y;
    printf("Near overflow: %d\n", z);
    
    // Carry propagation across bytes
    unsigned char p = 0xFF;
    unsigned char q = 1;
    unsigned int r = p + q;
    printf("Carry: %u\n", r);
    
    return 0;
}
