// Test: signed less-than comparison
// Focus: CMP + SETL, SF/OF flags
// Check: icmp slt lowering, signed semantics preservation

#include <stdio.h>

int main() {
    int a = 10;
    int b = 20;
    int less = (a < b);
    printf("10 < 20: %d\n", less);
    
    int c = 20;
    int d = 10;
    int not_less = (c < d);
    printf("20 < 10: %d\n", not_less);
    
    // Negative comparison
    int e = -5;
    int f = 5;
    int neg_less = (e < f);
    printf("-5 < 5: %d\n", neg_less);
    
    // Both negative
    int g = -10;
    int h = -5;
    int both_neg = (g < h);
    printf("-10 < -5: %d\n", both_neg);
    
    return 0;
}
