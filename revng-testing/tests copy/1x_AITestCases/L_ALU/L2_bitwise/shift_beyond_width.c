// Test: shift by amount >= width (UB in C)
// Focus: Undefined behavior, hardware behavior vs optimizer
// Check: Does lifter preserve hardware behavior? Does optimizer exploit UB?

#include <stdio.h>

int main() {
    unsigned int a = 0xFF;
    
    // Shift by width (UB in C, but hardware behavior is predictable)
    unsigned int b = a << 32; // UB: shift >= width
    printf("0xFF << 32 = 0x%08X\n", b);
    
    unsigned int c = a >> 32; // UB
    printf("0xFF >> 32 = 0x%08X\n", c);
    
    // Shift by more than width
    unsigned int d = a << 33; // UB
    printf("0xFF << 33 = 0x%08X\n", d);
    
    // Large but in-range shift
    unsigned int e = a << 31;
    printf("0xFF << 31 = 0x%08X\n", e);
    
    return 0;
}
