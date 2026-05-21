// Test: arithmetic used in conditional branch
// Focus: CMP result affects control flow
// Check: Flag dependencies, branch prediction impact

#include <stdio.h>

int main() {
    int a = 10;
    int b = 20;
    int sum = a + b;
    
    // Arithmetic result used in branch
    if (sum > 25) {
        printf("Sum is large: %d\n", sum);
    } else {
        printf("Sum is small: %d\n", sum);
    }
    
    // Comparison of arithmetic result
    int x = 100;
    int y = 50;
    int diff = x - y;
    
    if (diff == 50) {
        printf("Difference is exactly 50\n");
    }
    
    // Overflow-based branch
    unsigned int c = 4000000000U;
    unsigned int d = 500000000U;
    unsigned int result = c + d;
    
    if (result < c) {
        printf("Overflow occurred in addition\n");
    } else {
        printf("No overflow: %u\n", result);
    }
    
    // Bitwise operation in branch
    unsigned int flags = 0x0A;
    if ((flags & 0x08) != 0) {
        printf("Bit 3 is set\n");
    }
    
    return 0;
}
