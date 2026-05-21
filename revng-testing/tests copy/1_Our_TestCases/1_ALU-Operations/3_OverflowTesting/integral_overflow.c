#include <stdio.h>
#include <limits.h>

int main(void) {
    printf("========================================\n");
    printf("   Integral Overflow Test Suite\n");
    printf("========================================\n");
    
    // Signed int
    printf("\n=== Signed Int Overflow Tests ===\n");
    int max_int = INT_MAX;
    printf("INT_MAX + 1: %d (overflow)\n", max_int + 1);
    int min_int = INT_MIN;
    printf("INT_MIN - 1: %d (underflow)\n", min_int - 1);
    
    // Signed long
    printf("\n=== Signed Long Overflow Tests ===\n");
    long max_long = LONG_MAX;
    printf("LONG_MAX + 1: %ld (overflow)\n", max_long + 1L);
    long min_long = LONG_MIN;
    printf("LONG_MIN - 1: %ld (underflow)\n", min_long - 1L);
    
    // Unsigned int
    printf("\n=== Unsigned Int Overflow Tests ===\n");
    unsigned int max_uint = UINT_MAX;
    printf("UINT_MAX + 1: %u (overflow)\n", max_uint + 1U);
    printf("0 - 1: %u (underflow)\n", 0U - 1U);
    
    // Unsigned long
    printf("\n=== Unsigned Long Overflow Tests ===\n");
    unsigned long max_ulong = ULONG_MAX;
    printf("ULONG_MAX + 1: %lu (overflow)\n", max_ulong + 1UL);
    printf("0 - 1: %lu (underflow)\n", 0UL - 1UL);
    
    return 0;
}
