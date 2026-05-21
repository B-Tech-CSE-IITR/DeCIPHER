// Test: multiplication by power of 2
// Focus: Strength reduction at -O2 (replaced with shift)
// Check: Does optimizer replace MUL with SHL?

#include <stdio.h>

int main() {
    int a = 100;
    int b = a * 2;
    printf("*2: %d\n", b);
    
    int c = a * 4;
    printf("*4: %d\n", c);
    
    int d = a * 8;
    printf("*8: %d\n", d);
    
    int e = a * 16;
    printf("*16: %d\n", e);
    
    // Non-power-of-2 for comparison
    int f = a * 3;
    printf("*3: %d\n", f);
    
    return 0;
}
