// Test: signed division
// Focus: IDIV instruction, RDX:RAX semantics
// Check: sdiv lowering, sign handling

#include <stdio.h>

int main() {
    int a = 100;
    int b = 5;
    int c = a / b;
    printf("Basic: %d\n", c);
    
    // Negative dividend
    int x = -100;
    int y = 5;
    int z = x / y;
    printf("Negative dividend: %d\n", z);
    
    // Negative divisor
    int p = 100;
    int q = -5;
    int r = p / q;
    printf("Negative divisor: %d\n", r);
    
    // Both negative
    int m = -100;
    int n = -5;
    int o = m / n;
    printf("Both negative: %d\n", o);
    
    return 0;
}
