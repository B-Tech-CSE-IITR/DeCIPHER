// Test: AND operation for masking
// Focus: Bitwise AND, masking patterns
// Check: AND instruction lowering, bit extraction recognition

#include <stdio.h>

int main() {
    unsigned int a = 0x12345678;
    unsigned int mask = 0x0000FFFF;
    unsigned int result = a & mask;
    printf("Masked lower: 0x%08X\n", result);
    
    // High byte mask
    unsigned int b = 0xABCDEF12;
    unsigned int high_mask = 0xFF000000;
    unsigned int high = b & high_mask;
    printf("Masked high: 0x%08X\n", high);
    
    // Single bit check
    unsigned int flags = 0x0A; // 1010
    unsigned int bit2 = flags & 0x04;
    printf("Bit 2: %u\n", bit2 != 0);
    
    return 0;
}
