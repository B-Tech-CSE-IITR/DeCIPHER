// Test: sign-extension from int16 to int64
// Focus: MOVSX for larger widths
// Check: sext to 64-bit

#include <stdio.h>
#include <stdint.h>

int main() {
    int16_t a = -1;      // 0xFFFF
    int64_t b = a;       // Sign-extended
    printf("int16 -1 -> int64: %ld (expected: -1)\n", b);
    
    int16_t c = -32768;  // 0x8000
    int64_t d = c;
    printf("int16 -32768 -> int64: %ld (expected: -32768)\n", d);
    
    int16_t e = 32767;   // 0x7FFF
    int64_t f = e;
    printf("int16 32767 -> int64: %ld (expected: 32767)\n", f);
    
    return 0;
}
