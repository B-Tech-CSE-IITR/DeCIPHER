// Test: dead arithmetic elimination
// Focus: Unused computations removed
// Check: Analysis must not depend on visible arithmetic surviving

#include <stdio.h>

int main() {
    // Dead code: result never used
    int dead1 = 100 + 200;
    int dead2 = dead1 * 3;
    int dead3 = dead2 - 50;
    // These should all be eliminated at -O2
    
    // Used computation
    int live = 42;
    printf("Live value: %d\n", live);
    
    // Partially dead: only final result used
    int temp1 = 10 * 20;
    int temp2 = temp1 + 30;
    int temp3 = temp2 / 5;
    printf("Final result: %d\n", temp3);
    
    // Dead branch
    if (0) {
        int never_executed = 999;
        printf("Never printed: %d\n", never_executed);
    }
    
    // Arithmetic in dead branch
    if (5 > 10) { // Always false
        int x = 100 + 200;
        int y = x * 2;
        printf("Dead: %d\n", y);
    }
    
    return 0;
}
