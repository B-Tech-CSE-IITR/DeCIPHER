// Test: compile-time constant expression
// Focus: Entire expression folded at compile time
// Check: At -O2, does arithmetic vanish completely?

#include <stdio.h>

int main() {
    // Pure constant expression - should be folded
    int a = 10 + 20 + 30;
    printf("Constant expr: %d\n", a);
    
    // Complex constant expression
    int b = ((100 * 2) + (50 / 5)) - 3;
    printf("Complex constant: %d\n", b);
    
    // Bitwise constant operations
    unsigned int c = (0xFF00 & 0xF0F0) | 0x000F;
    printf("Bitwise constant: 0x%04X\n", c);
    
    // Shift constant
    int d = (1 << 10) + (128 >> 3);
    printf("Shift constant: %d\n", d);
    
    // Comparison constant (should be 1 or 0)
    int e = (100 > 50);
    printf("Const compare: %d\n", e);
    
    return 0;
}
