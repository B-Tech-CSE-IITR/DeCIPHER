// Test: implicit zero-extension on x86-64 (32-bit write clears upper 32)
// Focus: x86-64 architecture-specific behavior
// Check: Does lifter preserve implicit zero-extension?

#include <stdio.h>
#include <stdint.h>

int main() {
    // Simulate register operation
    uint64_t reg = 0xFFFFFFFFFFFFFFFFULL; // All bits set
    
    // 32-bit operation should clear upper 32 bits on x86-64
    uint32_t val32 = 0x12345678;
    reg = val32; // Implicit zero-extension
    
    printf("After 32-bit assign: 0x%016lX\n", reg);
    printf("Expected: 0x0000000012345678\n");
    
    // Verify upper bits are zero
    if (reg == 0x12345678ULL) {
        printf("Implicit zero-extension preserved!\n");
    } else {
        printf("ERROR: Upper bits not cleared!\n");
    }
    
    return 0;
}
