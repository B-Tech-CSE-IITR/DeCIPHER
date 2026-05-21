// Test: unsigned greater-than comparison
// Focus: CMP + SETA
// Check: icmp ugt lowering

#include <stdio.h>

int main() {
    unsigned int a = 20;
    unsigned int b = 10;
    int greater = (a > b);
    printf("20U > 10U: %d\n", greater);
    
    // Large values
    unsigned int c = 4000000000U;
    unsigned int d = 100U;
    int large_greater = (c > d);
    printf("4000000000U > 100U: %d\n", large_greater);
    
    // Max value
    unsigned int e = 0xFFFFFFFF;
    unsigned int f = 1000;
    int max_greater = (e > f);
    printf("0xFFFFFFFF > 1000: %d\n", max_greater);
    
    return 0;
}
