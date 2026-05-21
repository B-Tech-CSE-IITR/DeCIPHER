// Test: mixed constant and variable arithmetic
// Focus: Partial constant folding
// Check: Does optimizer fold constant parts? Strength reduction?

#include <stdio.h>

int main() {
    // Original compute function logic inlined
    int x = 10;
    int a = x + 100;        // Variable + constant
    int b = a * 2;          // Might become shift
    int c = b - 50;         // Constant folding: 100*2 - 50 = 150
    int d = c / 4;          // Might become shift
    
    printf("Result for input 10: %d\n", d);
    
    // Another test: algebraic simplification
    int p = 42;
    int y = (p * 4) / 2;    // Should simplify to p * 2
    printf("(42 * 4) / 2 = %d\n", y);
    
    // Constant propagation through operations
    int q = 10;
    int r = q + 5;          // r = 15 (may be const-prop)
    int s = r * 2;          // s = 30 (may be const-prop)
    int t = s - 10;         // t = 20 (may be const-prop)
    printf("Propagated: %d\n", t);
    
    return 0;
}
