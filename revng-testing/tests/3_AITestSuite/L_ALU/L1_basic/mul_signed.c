// Test: signed multiplication
// Focus: IMUL instruction, sign preservation
// Check: Correct signed multiply lowering

#include <stdio.h>

int main() {
    int a = 123;
    int b = 456;
    int c = a * b;
    printf("Basic: %d\n", c);
    
    // Negative operands
    int x = -10;
    int y = 20;
    int z = x * y;
    printf("Negative: %d\n", z);
    
    // Both negative
    int p = -15;
    int q = -4;
    int r = p * q;
    printf("Both negative: %d\n", r);
    
    return 0;
}
