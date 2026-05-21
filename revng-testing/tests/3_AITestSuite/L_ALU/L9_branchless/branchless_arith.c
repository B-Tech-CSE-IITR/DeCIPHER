// Test: branchless arithmetic patterns
// Focus: Arithmetic-based conditional computation
// Check: SETcc + arithmetic, boolean arithmetic

#include <stdio.h>

int main() {
    int x = 10;
    int y = 20;
    
    // Boolean as integer (comparison result)
    int is_greater = (x > y);  // 0 or 1
    int result1 = is_greater * 100;
    printf("Result based on bool: %d\n", result1);
    
    // Branchless absolute value (with arithmetic)
    int n = -42;
    int mask = n >> 31;  // Arithmetic shift: all 1s if negative, all 0s if positive
    int abs_n = (n + mask) ^ mask;
    printf("Abs of %d: %d\n", n, abs_n);
    
    // Branchless min/max using arithmetic
    int a = 15;
    int b = 23;
    int diff = a - b;
    int sign = (diff >> 31) & 1;  // 1 if a < b, 0 otherwise
    int min = b + (diff & (-(int)sign));
    printf("Min(%d, %d) = %d\n", a, b, min);
    
    // Conditional add without branch
    int value = 100;
    int condition = 1;
    value = value + (condition * 50);  // Add 50 if condition is 1
    printf("Conditional add result: %d\n", value);
    
    // Sign extension trick
    int small = -5;
    int extended = (small << 24) >> 24;  // Sign extend from 8-bit
    printf("Sign extended: %d\n", extended);
    
    return 0;
}
