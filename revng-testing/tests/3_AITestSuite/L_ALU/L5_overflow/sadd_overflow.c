// Test: builtin overflow detection (if available)
// Focus: Compiler intrinsics for overflow detection
// Check: How are these lowered? llvm.sadd.with.overflow?

#include <stdio.h>

// Manual overflow detection for portability (simulating builtin)
int add_with_overflow_check(int a, int b, int *result) {
    *result = a + b;
    
    // Check for overflow: (a > 0 && b > 0 && result < 0) || (a < 0 && b < 0 && result > 0)
    if ((a > 0 && b > 0 && *result < 0) || (a < 0 && b < 0 && *result > 0)) {
        return 1; // Overflow occurred
    }
    return 0; // No overflow
}

int main() {
    int result;
    
    // Test case 1: No overflow
    if (add_with_overflow_check(100, 200, &result)) {
        printf("100 + 200: overflow\n");
    } else {
        printf("100 + 200: %d (no overflow)\n", result);
    }
    
    // Test case 2: Positive overflow
    if (add_with_overflow_check(2000000000, 2000000000, &result)) {
        printf("2000000000 + 2000000000: overflow detected!\n");
    } else {
        printf("2000000000 + 2000000000: %d (no overflow?)\n", result);
    }
    
    // Test case 3: Negative overflow
    if (add_with_overflow_check(-2000000000, -2000000000, &result)) {
        printf("-2000000000 + -2000000000: overflow detected!\n");
    } else {
        printf("-2000000000 + -2000000000: %d (no overflow?)\n", result);
    }
    
    return 0;
}
