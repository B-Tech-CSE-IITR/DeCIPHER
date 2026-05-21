// Test: implicit upper bit clearing on x86-64
// Focus: 32-bit register write clears upper 32 bits of 64-bit register
// Check: Critical x86-64 semantic that must be preserved

#include <stdio.h>
#include <stdint.h>

int main() {
    // Test 1: MOV with 32-bit register
    uint64_t reg = 0xFFFFFFFFFFFFFFFFULL;
    printf("Before: 0x%016lX\n", reg);
    
    uint32_t temp = 0x12345678;
    reg = temp;  // In real x86-64, this clears upper bits
    printf("After 32-bit MOV: 0x%016lX\n", reg);
    
    if ((reg >> 32) == 0) {
        printf("Upper bits cleared correctly\n");
    } else {
        printf("ERROR: Upper bits not cleared!\n");
    }
    
    // Test 2: Arithmetic with implicit zero-extension
    uint64_t x = 0xFFFFFFFFFFFFFFFFULL;
    printf("\nOriginal: 0x%016lX\n", x);
    
    uint32_t lower = (uint32_t)x + 1;
    x = lower;
    printf("After 32-bit add: 0x%016lX\n", x);
    
    // Test 3: Masked conversion
    uint64_t y = 0x8888888888888888ULL;
    y = (uint32_t)(y & 0xFFFFFFFF);
    printf("Masked & converted: 0x%016lX\n", y);
    
    return 0;
}
