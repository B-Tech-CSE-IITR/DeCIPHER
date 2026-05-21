// Test: CMOV pattern recognition
// Focus: Conditional move instruction patterns
// Check: Does lifter recognize CMOV? Is it preserved or expanded?

#include <stdio.h>

// At -O2, compiler should use CMOV for these patterns
int conditional_select(int cond, int a, int b) {
    return cond ? a : b;  // Should generate CMOV
}

int conditional_update(int x, int threshold) {
    int result = x;
    if (x > threshold) {
        result = threshold;  // Clamp to threshold
    }
    return result;  // Should use CMOV at -O2
}

int main() {
    int x = 10;
    int y = 20;
    
    // Basic conditional select
    int selected = conditional_select(x > y, x, y);
    printf("Selected: %d\n", selected);
    
    // Clamping value
    int value = 150;
    int clamped = conditional_update(value, 100);
    printf("Clamped: %d\n", clamped);
    
    // Inline CMOV-able pattern
    int a = 42;
    int b = 17;
    int max = a;
    if (b > a) {
        max = b;  // Should use CMOV
    }
    printf("Max: %d\n", max);
    
    // Negative check with CMOV
    int num = -5;
    int abs_val = num;
    if (num < 0) {
        abs_val = -num;  // Should use CMOV
    }
    printf("Abs: %d\n", abs_val);
    
    // Multiple conditions (may or may not use CMOV)
    int val = 15;
    int category = 0;
    if (val >= 10) category = 1;
    if (val >= 20) category = 2;
    printf("Category: %d\n", category);
    
    return 0;
}
