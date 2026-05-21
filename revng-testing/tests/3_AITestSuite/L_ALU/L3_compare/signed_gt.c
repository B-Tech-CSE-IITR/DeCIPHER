// Test: signed greater-than comparison
// Focus: CMP + SETG
// Check: icmp sgt lowering

#include <stdio.h>

int main() {
    int a = 20;
    int b = 10;
    int greater = (a > b);
    printf("20 > 10: %d\n", greater);
    
    int c = 10;
    int d = 20;
    int not_greater = (c > d);
    printf("10 > 20: %d\n", not_greater);
    
    // Negative comparison
    int e = 5;
    int f = -5;
    int pos_greater = (e > f);
    printf("5 > -5: %d\n", pos_greater);
    
    // Edge: compare with zero
    int g = 0;
    int h = -1;
    int zero_greater = (g > h);
    printf("0 > -1: %d\n", zero_greater);
    
    return 0;
}
