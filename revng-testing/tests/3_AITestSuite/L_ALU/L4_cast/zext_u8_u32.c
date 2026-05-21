// Test: zero-extension from uint8 to uint32
// Focus: MOVZX instruction
// Check: zext lowering, no sign extension

#include <stdio.h>
#include <stdint.h>

int main() {
    uint8_t a = 0xFF; // 255
    uint32_t b = a;   // Zero-extended
    printf("uint8 0xFF -> uint32: %u (expected: 255)\n", b);
    
    uint8_t c = 0x80; // 128
    uint32_t d = c;
    printf("uint8 0x80 -> uint32: %u (expected: 128)\n", d);
    
    // Explicit cast
    uint8_t e = 200;
    uint32_t f = (uint32_t)e;
    printf("uint8 200 -> uint32: %u\n", f);
    
    return 0;
}
