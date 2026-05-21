// Test: left shift operation
// Focus: SHL instruction, multiplication equivalence
// Check: shl lowering, optimizer strength reduction detection

#include <stdio.h>

int main() {
    unsigned int a = 1;
    unsigned int b = a << 4;
    printf("1 << 4 = %u\n", b);
    
    unsigned int c = 10;
    unsigned int d = c << 2;
    printf("10 << 2 = %u (same as 10 * 4 = 40)\n", d);
    
    // Large shift
    unsigned int e = 1;
    unsigned int f = e << 16;
    printf("1 << 16 = %u\n", f);
    
    return 0;
}
