// Test: OR operation for flag setting
// Focus: Bitwise OR, flag setting patterns
// Check: OR instruction lowering

#include <stdio.h>

int main() {
    unsigned int flags = 0x01; // 0001
    flags = flags | 0x04;      // Set bit 2 -> 0101
    printf("After set bit 2: 0x%02X\n", flags);
    
    flags = flags | 0x08;      // Set bit 3 -> 1101
    printf("After set bit 3: 0x%02X\n", flags);
    
    // Combine values
    unsigned int a = 0x00FF0000;
    unsigned int b = 0x0000FF00;
    unsigned int combined = a | b;
    printf("Combined: 0x%08X\n", combined);
    
    return 0;
}
