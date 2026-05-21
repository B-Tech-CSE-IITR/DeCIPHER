// Test: signed subtraction
// Focus: Signed underflow behavior, OF flag
// Check: Does signed overflow generate poison in IR?

#include <stdio.h>
#include <limits.h>

int main() {
    int a = 100;
    int b = 50;
    int c = a - b;
    printf("Basic: %d\n", c);
    
    // Underflow
    int x = INT_MIN;
    int y = 1;
    int z = x - y;
    printf("Underflow: %d\n", z);
    
    // Negative result
    int p = 50;
    int q = 100;
    int r = p - q;
    printf("Negative: %d\n", r);
    
    return 0;
}
