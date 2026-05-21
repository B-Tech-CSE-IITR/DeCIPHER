// Test: packed struct access (manual bit manipulation)
// Focus: Bit-level struct packing without bitfields
// Check: Pattern recognition for packed data structures

#include <stdio.h>

// Simulating a packed struct with manual bit manipulation
// Layout: [reserved:8][type:4][flags:4][size:16]
int main() {
    unsigned int packed = 0;
    
    // Set fields
    unsigned int reserved = 0xAB;
    unsigned int type = 0x5;      // 4 bits
    unsigned int flags = 0xC;     // 4 bits
    unsigned int size = 0x1234;   // 16 bits
    
    // Pack into 32-bit value
    packed = (reserved << 24) | (type << 20) | (flags << 16) | size;
    printf("Packed value: 0x%08X\n", packed);
    
    // Unpack fields
    unsigned int read_reserved = (packed >> 24) & 0xFF;
    unsigned int read_type = (packed >> 20) & 0xF;
    unsigned int read_flags = (packed >> 16) & 0xF;
    unsigned int read_size = packed & 0xFFFF;
    
    printf("Unpacked - reserved: 0x%02X, type: 0x%X, flags: 0x%X, size: 0x%04X\n",
           read_reserved, read_type, read_flags, read_size);
    
    // Modify single field (set flags to 0xF)
    packed = (packed & 0xFFF0FFFF) | (0xF << 16);
    printf("After flag update: 0x%08X\n", packed);
    
    // Check specific flag bit
    unsigned int flag_bit2 = (packed >> 18) & 0x1;
    printf("Flag bit 2: %u\n", flag_bit2);
    
    return 0;
}
