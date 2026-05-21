// Test: truncation from int64 to int32
// Focus: Implicit truncation, upper bits discarded
// Check: trunc lowering, data loss

#include <stdio.h>
#include <stdint.h>

int main() {
    int64_t a = 0x123456789ABCDEFLL;
    int32_t b = (int32_t)a; // Truncate to lower 32 bits
    printf("int64 0x123456789ABCDEF -> int32: 0x%08X\n", b);
    
    int64_t c = 0x100000001LL;
    int32_t d = (int32_t)c;
    printf("int64 0x100000001 -> int32: %d (expected: 1)\n", d);
    
    // Negative value truncation
    int64_t e = -1LL;
    int32_t f = (int32_t)e;
    printf("int64 -1 -> int32: %d (expected: -1)\n", f);
    
    return 0;
}
