// Test: equality comparison
// Focus: CMP + SETE, ZF flag
// Check: icmp eq lowering, flag preservation

#include <stdio.h>

int main() {
    int a = 42;
    int b = 42;
    int equal = (a == b);
    printf("42 == 42: %d\n", equal);
    
    int c = 10;
    int d = 20;
    int not_equal = (c == d);
    printf("10 == 20: %d\n", not_equal);
    
    // Zero comparison (common pattern)
    int e = 0;
    int is_zero = (e == 0);
    printf("0 == 0: %d\n", is_zero);
    
    return 0;
}
