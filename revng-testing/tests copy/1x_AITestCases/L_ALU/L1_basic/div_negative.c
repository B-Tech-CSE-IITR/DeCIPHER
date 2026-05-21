// Test: division with negative operands edge cases
// Focus: Rounding behavior, truncation toward zero
// Check: C semantics vs assembly semantics alignment

#include <stdio.h>

int main() {
    int a = -7;
    int b = 3;
    int c = a / b;
    printf("-7 / 3 = %d (expected: -2)\n", c);
    
    int x = 7;
    int y = -3;
    int z = x / y;
    printf("7 / -3 = %d (expected: -2)\n", z);
    
    int p = -7;
    int q = -3;
    int r = p / q;
    printf("-7 / -3 = %d (expected: 2)\n", r);
    
    return 0;
}
