// Test: truncation from int32 to int16
// Focus: Smaller truncation
// Check: trunc lowering, width preservation

#include <stdio.h>
#include <stdint.h>

int main() {
    int32_t a = 0x12345678;
    int16_t b = (int16_t)a; // Lower 16 bits
    printf("int32 0x12345678 -> int16: 0x%04X\n", (unsigned)b & 0xFFFF);
    
    int32_t c = 0x10001;
    int16_t d = (int16_t)c;
    printf("int32 0x10001 -> int16: %d (expected: 1)\n", d);
    
    // Sign bit in result
    int32_t e = 0x8000;
    int16_t f = (int16_t)e;
    printf("int32 0x8000 -> int16: %d (expected: -32768)\n", f);
    
    return 0;
}
