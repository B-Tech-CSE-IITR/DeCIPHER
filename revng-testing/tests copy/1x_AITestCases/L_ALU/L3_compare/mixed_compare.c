// Test: mixed signed/unsigned comparison
// Focus: Type promotion, conversion semantics in comparison
// Check: Signedness confusion detection (CRITICAL for vulnerabilities!)

#include <stdio.h>

int main() {
    int a = -1;
    unsigned int b = 1;
    
    // a promoted to unsigned: -1 becomes 0xFFFFFFFF
    int result1 = (a < b);
    printf("-1 < 1U: %d (signed vs unsigned)\n", result1);
    
    int c = -1;
    unsigned int d = 1;
    int result2 = ((unsigned)c > d);
    printf("(unsigned)-1 > 1U: %d\n", result2);
    
    // Common vulnerability pattern
    int size = -5;
    unsigned int max_size = 100;
    if (size < max_size) { // size promoted to unsigned!
        printf("Size check passed (WRONG!)\n");
    } else {
        printf("Size check failed\n");
    }
    
    return 0;
}
