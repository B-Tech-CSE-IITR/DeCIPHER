// Test: arithmetic right shift
// Focus: SAR instruction, sign extension behavior
// Check: ashr lowering, signed shift semantics

#include <stdio.h>

int main() {
    int a = -16;
    int b = a >> 2;
    printf("-16 >> 2 = %d (expected: -4)\n", b);
    
    int c = -1;
    int d = c >> 4;
    printf("-1 >> 4 = %d (expected: -1)\n", d);
    
    // Positive value (should be same as logical)
    int e = 16;
    int f = e >> 2;
    printf("16 >> 2 = %d\n", f);
    
    return 0;
}
