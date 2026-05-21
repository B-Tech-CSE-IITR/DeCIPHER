// Test: unsigned less-than comparison
// Focus: CMP + SETB, CF flag
// Check: icmp ult lowering, unsigned semantics

#include <stdio.h>

int main() {
    unsigned int a = 10;
    unsigned int b = 20;
    int less = (a < b);
    printf("10U < 20U: %d\n", less);
    
    // Large unsigned values
    unsigned int c = 4000000000U;
    unsigned int d = 100U;
    int large_less = (c < d);
    printf("4000000000U < 100U: %d\n", large_less);
    
    // Wraparound case (important!)
    unsigned int e = 0xFFFFFFFF; // -1 as unsigned
    unsigned int f = 1;
    int wrap_less = (e < f);
    printf("0xFFFFFFFF < 1: %d (should be 0)\n", wrap_less);
    
    return 0;
}
