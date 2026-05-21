// Test: combining bitfields from multiple sources
// Focus: Shift + OR to pack bits
// Check: Recognition of bit packing patterns

#include <stdio.h>

int main() {
    // Combine nibbles into byte
    unsigned int n1 = 0xA;
    unsigned int n2 = 0x5;
    unsigned int byte = (n1 << 4) | n2;
    printf("Combined nibbles: 0x%02X\n", byte);
    
    // Build 32-bit value from bytes
    unsigned char b0 = 0x12;
    unsigned char b1 = 0x34;
    unsigned char b2 = 0x56;
    unsigned char b3 = 0x78;
    
    unsigned int word = ((unsigned int)b3 << 24) | 
                        ((unsigned int)b2 << 16) | 
                        ((unsigned int)b1 << 8)  | 
                        b0;
    printf("Combined word: 0x%08X\n", word);
    
    // Combine fields of different sizes
    unsigned int field1 = 0x7;    // 3 bits
    unsigned int field2 = 0x1F;   // 5 bits
    unsigned int field3 = 0xFF;   // 8 bits
    
    unsigned int packed = (field3 << 8) | (field2 << 3) | field1;
    printf("Packed fields: 0x%04X\n", packed);
    
    // Replace middle bits
    unsigned int original = 0xFFFFFFFF;
    unsigned int new_nibble = 0x5;
    unsigned int modified = (original & 0xFFFF00FF) | (new_nibble << 8);
    printf("Modified: 0x%08X\n", modified);
    
    return 0;
}
