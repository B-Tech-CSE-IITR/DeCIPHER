// Test: mixing 64-bit and 32-bit arithmetic
// Focus: Register aliasing (RAX/EAX), implicit zero-extension
// Check: Does lifter correctly model 32-bit ops clearing upper 32 bits?

#include <stdio.h>
#include <stdint.h>

int main() {
    // 64-bit value
    uint64_t val64 = 0xFFFFFFFFFFFFFFFFULL;
    printf("Initial 64-bit: 0x%016lX\n", val64);
    
    // 32-bit operation (simulating EAX write clearing upper RAX)
    uint32_t val32 = 0x12345678;
    val64 = val32;  // Implicit zero-extension on x86-64
    printf("After 32-bit assign: 0x%016lX\n", val64);
    
    // Mixed arithmetic
    uint64_t a64 = 0x100000000ULL;
    uint32_t b32 = 0x12345678;
    uint64_t sum = a64 + b32;  // b32 zero-extended
    printf("64+32 sum: 0x%016lX\n", sum);
    
    // 32-bit arithmetic on lower part
    uint64_t base = 0xABCDEF0000000000ULL;
    uint32_t add_val = 0x100;
    uint32_t lower = (uint32_t)base;
    lower = lower + add_val;
    base = (base & 0xFFFFFFFF00000000ULL) | lower;
    printf("32-bit add on lower: 0x%016lX\n", base);
    
    // Sign extension check (32-bit to 64-bit)
    int32_t signed32 = -1;
    int64_t signed64 = signed32;  // Sign-extended
    printf("Sign ext -1: 0x%016lX\n", (uint64_t)signed64);
    
    return 0;
}
