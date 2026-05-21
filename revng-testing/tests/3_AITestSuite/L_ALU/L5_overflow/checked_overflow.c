// Test: checked overflow pattern
// Focus: Manual overflow detection (a + b < a)
// Check: Does optimizer preserve check? CF flag usage?

#include <stdio.h>

int main() {
    unsigned int a = 4000000000U;
    unsigned int b = 500000000U;
    unsigned int sum = a + b;
    
    // Manual overflow check
    if (sum < a) {
        printf("Overflow detected!\n");
    } else {
        printf("No overflow: %u\n", sum);
    }
    
    // Edge case: exact wrap
    unsigned int x = 0xFFFFFFFF;
    unsigned int y = 1;
    unsigned int z = x + y;
    if (z < x) {
        printf("Wrap detected: 0xFFFFFFFF + 1\n");
    }
    
    // No overflow case
    unsigned int p = 100;
    unsigned int q = 200;
    unsigned int r = p + q;
    if (r < p) {
        printf("ERROR: False positive\n");
    } else {
        printf("Correct: no overflow for 100 + 200\n");
    }
    
    return 0;
}
