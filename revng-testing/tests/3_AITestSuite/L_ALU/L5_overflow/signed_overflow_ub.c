// Test: signed overflow undefined behavior exploitation
// Focus: Does optimizer remove checks based on UB?
// Check: nsw attribute, optimization aggressiveness at -O2

#include <stdio.h>
#include <limits.h>

int main() {
    int a = INT_MAX;
    int b = 1;
    
    // This check might be optimized away at -O2 due to UB
    if (a + b < a) {
        printf("Overflow detected (but UB!)\n");
    } else {
        printf("Check result: %d\n", a + b);
    }
    
    // Loop based on signed overflow (UB)
    int counter = INT_MAX - 5;
    int iterations = 0;
    
    // Compiler might assume this terminates at -O2
    while (counter < INT_MAX) {
        counter++;
        iterations++;
        if (iterations > 10) break; // Safety
    }
    
    printf("Iterations: %d\n", iterations);
    
    // Negation overflow
    int x = INT_MIN;
    int y = -x; // UB: -INT_MIN overflows
    printf("-INT_MIN = %d\n", y);
    
    return 0;
}
