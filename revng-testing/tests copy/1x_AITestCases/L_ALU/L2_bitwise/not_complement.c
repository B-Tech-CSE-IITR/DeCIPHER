// Test: bitwise NOT operation
// Focus: Two's complement behavior, bitwise inversion
// Check: NOT instruction lowering, XOR -1 equivalence

#include <stdio.h>

int main() {
    unsigned int a = 0x0F;
    unsigned int not_a = ~a;
    printf("NOT 0x0F: 0x%08X\n", not_a);
    
    // NOT of all bits set
    unsigned int all_set = 0xFFFFFFFF;
    unsigned int not_all = ~all_set;
    printf("NOT all set: 0x%08X\n", not_all);
    
    // Signed behavior
    int b = 5;
    int not_b = ~b;
    printf("NOT 5: %d (expected: -6)\n", not_b);
    
    return 0;
}
