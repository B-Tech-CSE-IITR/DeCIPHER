// Test: bit extraction patterns
// Focus: Shift + mask combinations to extract bit ranges
// Check: Does analysis recognize bit extraction idioms?

#include <stdio.h>

int main() {
    unsigned int flags = 0xABCD1234;
    
    // Extract single bit (bit 15)
    unsigned int bit15 = (flags >> 15) & 0x1;
    printf("Bit 15: %u\n", bit15);
    
    // Extract nibble (bits 8-11)
    unsigned int nibble = (flags >> 8) & 0xF;
    printf("Nibble (bits 8-11): 0x%X\n", nibble);
    
    // Extract byte (bits 16-23)
    unsigned int byte = (flags >> 16) & 0xFF;
    printf("Byte (bits 16-23): 0x%02X\n", byte);
    
    // Extract arbitrary range (bits 4-9)
    unsigned int range = (flags >> 4) & 0x3F; // 6 bits
    printf("Bits 4-9: 0x%02X\n", range);
    
    // High byte extraction
    unsigned int high_byte = (flags >> 24) & 0xFF;
    printf("High byte: 0x%02X\n", high_byte);
    
    // Multi-step extraction (common in reverse engineering)
    unsigned int temp = flags & 0x00FF0000; // Mask first
    unsigned int extracted = temp >> 16;     // Then shift
    printf("Two-step extract: 0x%02X\n", extracted);
    
    return 0;
}
