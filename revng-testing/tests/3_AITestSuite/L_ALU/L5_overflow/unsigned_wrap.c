// Test: intentional unsigned wrap behavior
// Focus: Unsigned arithmetic relying on wrap semantics
// Check: nuw attribute should NOT be present

#include <stdio.h>

int main() {
    // Intentional wrap for hash/checksum
    unsigned int hash = 0;
    
    hash = hash + 0xFFFFFFFF;
    hash = hash + 0x12345678;
    hash = hash + 0xABCDEF00;
    hash = hash + 0x00000001;
    
    printf("Hash (with wrap): 0x%08X\n", hash);
    
    // Counter wraparound (common pattern)
    unsigned char counter = 255;
    counter = counter + 1; // Wraps to 0
    printf("Counter after wrap: %u (expected: 0)\n", counter);
    
    // Modular arithmetic
    unsigned int mod_val = 0xFFFFFFFE;
    mod_val = mod_val + 5; // Wraps to 3
    printf("Modular result: %u (expected: 3)\n", mod_val);
    
    return 0;
}
