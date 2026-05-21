// Test: XOR operation for toggling
// Focus: Bitwise XOR, toggle patterns, XOR-zero pattern
// Check: XOR instruction lowering, optimizer recognition

#include <stdio.h>

int main() {
    unsigned int a = 0xFF;
    unsigned int toggled = a ^ 0x0F; // Toggle lower nibble
    printf("Toggled: 0x%02X\n", toggled);
    
    // XOR with self (common zeroing pattern)
    unsigned int b = 12345;
    b = b ^ b;
    printf("XOR self: %u (expected: 0)\n", b);
    
    // Toggle bit pattern
    unsigned int flags = 0x05; // 0101
    flags = flags ^ 0x03;      // Toggle bits 0,1 -> 0110
    printf("Toggle bits: 0x%02X\n", flags);
    
    return 0;
}
