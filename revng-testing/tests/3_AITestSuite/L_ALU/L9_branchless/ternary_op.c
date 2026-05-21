// Test: ternary operator (? :)
// Focus: select in IR, potential CMOV lowering
// Check: Does optimizer use branchless code?

#include <stdio.h>

int main() {
    int a = 10;
    int b = 20;
    
    // Simple ternary
    int max = (a > b) ? a : b;
    printf("Max: %d\n", max);
    
    // Ternary with computation
    int x = 5;
    int result = (x > 0) ? (x * 2) : (x * -2);
    printf("Abs-like: %d\n", result);
    
    // Nested ternary
    int val = 15;
    int category = (val < 10) ? 1 : (val < 20) ? 2 : 3;
    printf("Category: %d\n", category);
    
    // Ternary with side-effect consideration
    int counter = 0;
    int choice = (a < b) ? (counter + 1) : (counter + 2);
    printf("Choice: %d, counter: %d\n", choice, counter);
    
    // Sign extraction using ternary
    int n = -42;
    int sign = (n < 0) ? -1 : (n > 0) ? 1 : 0;
    printf("Sign of %d: %d\n", n, sign);
    
    return 0;
}
