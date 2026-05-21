// Test: RDX:RAX register dependency in division
// Focus: IDIV/DIV using RDX:RAX as 128-bit dividend
// Check: Does lifter model RDX dependency correctly?

#include <stdio.h>
#include <stdint.h>

int main() {
    // Simulate 64-bit division (uses RDX:RAX on x86-64)
    uint64_t dividend = 1000000000000ULL;
    uint64_t divisor = 7;
    uint64_t quotient = dividend / divisor;
    uint64_t remainder = dividend % divisor;
    
    printf("Division: %lu / %lu\n", dividend, divisor);
    printf("Quotient: %lu\n", quotient);
    printf("Remainder: %lu\n", remainder);
    
    // Large dividend
    uint64_t large = 0xFFFFFFFFFFFFFFFFULL;
    uint64_t div = 0x100000;
    uint64_t quot = large / div;
    uint64_t rem = large % div;
    
    printf("\nLarge division: 0x%lX / 0x%lX\n", large, div);
    printf("Quotient: 0x%lX\n", quot);
    printf("Remainder: 0x%lX\n", rem);
    
    // Signed division with negative values
    int64_t signed_dividend = -1000000000000LL;
    int64_t signed_divisor = 7;
    int64_t signed_quot = signed_dividend / signed_divisor;
    int64_t signed_rem = signed_dividend % signed_divisor;
    
    printf("\nSigned division: %ld / %ld\n", signed_dividend, signed_divisor);
    printf("Quotient: %ld\n", signed_quot);
    printf("Remainder: %ld\n", signed_rem);
    
    // Edge case: division by power of 2 (might be optimized to shift)
    uint64_t power2_div = 1000000;
    uint64_t power2_result = power2_div / 256;
    printf("\nDiv by 256: %lu\n", power2_result);
    
    return 0;
}
