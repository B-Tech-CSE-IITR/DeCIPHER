// Test: signed modulo operation
// Focus: IDIV remainder in RDX
// Check: srem lowering, sign of result

#include <stdio.h>

int main() {
    int a = 17;
    int b = 5;
    int c = a % b;
    printf("17 %% 5 = %d\n", c);
    
    // Negative dividend
    int x = -17;
    int y = 5;
    int z = x % y;
    printf("-17 %% 5 = %d\n", z);
    
    // Negative divisor
    int p = 17;
    int q = -5;
    int r = p % q;
    printf("17 %% -5 = %d\n", r);
    
    return 0;
}
