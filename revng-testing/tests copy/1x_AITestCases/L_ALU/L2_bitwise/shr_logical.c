// Test: logical right shift
// Focus: SHR instruction, zero-fill behavior
// Check: lshr lowering, unsigned shift semantics

#include <stdio.h>

int main() {
    unsigned int a = 0x80000000;
    unsigned int b = a >> 4;
    printf("0x80000000 >> 4 = 0x%08X\n", b);
    
    unsigned int c = 0xFF;
    unsigned int d = c >> 2;
    printf("0xFF >> 2 = 0x%02X\n", d);
    
    // Full shift
    unsigned int e = 12345;
    unsigned int f = e >> 16;
    printf("12345 >> 16 = %u\n", f);
    
    return 0;
}
