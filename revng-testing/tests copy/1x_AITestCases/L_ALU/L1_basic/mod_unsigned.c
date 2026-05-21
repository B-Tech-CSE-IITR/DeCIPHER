// Test: unsigned modulo operation
// Focus: DIV remainder
// Check: urem lowering

#include <stdio.h>

int main() {
    unsigned int a = 17;
    unsigned int b = 5;
    unsigned int c = a % b;
    printf("17 %% 5 = %u\n", c);
    
    unsigned int x = 4000000000U;
    unsigned int y = 7;
    unsigned int z = x % y;
    printf("4000000000 %% 7 = %u\n", z);
    
    return 0;
}
