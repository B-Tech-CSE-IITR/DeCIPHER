#include <stdio.h>

int main() {
    // Different Type Shfiting
    int int_val = 5;
    int int_left = int_val << 2;  // 5 << 2 = 20
    printf("int: %d << 2 = %d\n", int_val, int_left);
    
    long long_val = 104232232333L;
    long long_left = long_val << 3;  // 10 << 3 = 80
    printf("long: %ld << 3 = %ld\n", long_val, long_left);
    
    int int_val2 = 32;
    int int_right = int_val2 >> 2;  // 32 >> 2 = 8
    printf("int: %d >> 2 = %d\n", int_val2, int_right);
    
    long long long_val2 = 6400000LL;
    long long long_right = long_val2 >> 3;  // 64 >> 3 = 8
    printf("long: %lld >> 3 = %lld\n", long_val2, long_right);
    

    // Logical and Arithmetic Shifts
    int signed_val = -16;  // 0xFFFFFFF0 in 32-bit
    int signed_right_arith = signed_val >> 2;  // Arithmetic shift: -16 >> 2 = -4
    printf("signed int: %d >> 2 (arithmetic) = %d\n", signed_val, signed_right_arith);

    unsigned int unsigned_val = 16;  // 0x00000010
    unsigned int unsigned_right_logical = unsigned_val >> 2;  // Logical shift: 16 >> 2 = 4
    printf("unsigned int: %u >> 2 (logical) = %u\n", unsigned_val, unsigned_right_logical);

    // Shift by more than bit width
    int shift_excess = 1 << 32;  // Shifting by 32 bits on a 32-bit int is undefined behavior, but often results in 0
    printf("1 << 32 = %d (undefined behavior, often 0)\n", shift_excess);

    // Negative shift counts

    return 0;
}