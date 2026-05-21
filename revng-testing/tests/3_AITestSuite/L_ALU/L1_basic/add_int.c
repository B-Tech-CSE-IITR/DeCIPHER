// Test: int + int addition
// Focus: Basic signed integer addition, ADD instruction lowering
// Check: IR preserves signed semantics, no nsw if overflow possible

#include <stdio.h>

int main() {
    int a = 42;
    int b = 58;
    int c = a + b;
    printf("Result: %d\n", c);
    
    // Boundary case
    int x = 2000000000;
    int y = 1000000000;
    int z = x + y;
    printf("Large: %d\n", z);
    
    // Negative addition
    int p = -100;
    int q = 50;
    int r = p + q;
    printf("Negative: %d\n", r);
    
    return 0;
}
