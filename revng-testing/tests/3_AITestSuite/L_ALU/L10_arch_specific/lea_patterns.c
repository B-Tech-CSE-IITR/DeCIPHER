// Test: LEA (Load Effective Address) instruction patterns
// Focus: LEA used for arithmetic instead of ADD/MUL
// Check: Does analysis recognize LEA arithmetic patterns?

#include <stdio.h>

int main() {
    int x = 10;
    
    // LEA pattern: result = base + index
    int lea1 = x + 5;
    printf("x + 5 = %d\n", lea1);
    
    // LEA pattern: result = base + index * scale
    int lea2 = x + (x * 2);  // x + x*2 = x*3 (LEA)
    printf("x * 3 via LEA: %d\n", lea2);
    
    // LEA pattern: result = base + index * 4
    int lea3 = x + (x * 4);  // x*5
    printf("x * 5 via LEA: %d\n", lea3);
    
    // LEA pattern: result = base + index * scale + offset
    int base = 100;
    int index = 7;
    int result = base + (index * 8) + 16;  // LEA with scale and offset
    printf("Complex LEA: %d\n", result);
    
    // LEA for multiplication by constant
    int y = 42;
    int times3 = y + y * 2;     // LEA [y + y*2]
    int times5 = y + y * 4;     // LEA [y + y*4]
    int times9 = y + y * 8;     // LEA [y + y*8]
    printf("y * 3 = %d, y * 5 = %d, y * 9 = %d\n", times3, times5, times9);
    
    // LEA for shift-add combinations
    int z = 16;
    int shifted = (z << 4) + z;  // z*17 = z*16 + z
    printf("z * 17: %d\n", shifted);
    
    return 0;
}
