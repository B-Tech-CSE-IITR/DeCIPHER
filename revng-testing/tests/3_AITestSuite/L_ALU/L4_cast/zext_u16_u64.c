// Test: zero-extension from uint16 to uint64
// Focus: MOVZX for larger widths
// Check: zext to 64-bit, register handling

#include <stdio.h>
#include <stdint.h>

int main() {
    uint16_t a = 0xFFFF; // 65535
    uint64_t b = a;      // Zero-extended
    printf("uint16 0xFFFF -> uint64: %lu (expected: 65535)\n", b);
    
    uint16_t c = 0x8000; // 32768
    uint64_t d = c;
    printf("uint16 0x8000 -> uint64: %lu (expected: 32768)\n", d);
    
    // Small value
    uint16_t e = 100;
    uint64_t f = (uint64_t)e;
    printf("uint16 100 -> uint64: %lu\n", f);
    
    return 0;
}
