// Test: sign-extension from int8 to int32
// Focus: MOVSX instruction
// Check: sext lowering, sign bit propagation

#include <stdio.h>
#include <stdint.h>

int main() {
    int8_t a = -1;     // 0xFF
    int32_t b = a;     // Sign-extended to 0xFFFFFFFF
    printf("int8 -1 -> int32: %d (expected: -1)\n", b);
    
    int8_t c = -128;   // 0x80
    int32_t d = c;
    printf("int8 -128 -> int32: %d (expected: -128)\n", d);
    
    int8_t e = 127;    // 0x7F
    int32_t f = e;     // Positive, no sign extension effect
    printf("int8 127 -> int32: %d (expected: 127)\n", f);
    
    // Negative small value
    int8_t g = -5;
    int32_t h = (int32_t)g;
    printf("int8 -5 -> int32: %d\n", h);
    
    return 0;
}
