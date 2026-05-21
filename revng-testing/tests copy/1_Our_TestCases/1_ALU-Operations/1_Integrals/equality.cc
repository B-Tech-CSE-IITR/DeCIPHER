#include <stdio.h>

int main(){
    int a = 10;
    int b = 10;
    int eq = (a == b); // T
    int neq = (a != b); // F
    b = 5;
    int eq2 = (a == b); // F
    int neq2 = (a != b); // T

    printf("a: %d, b: %d\n", a, b);
    printf("a == b: %d (expected 1)\n", eq);
    printf("a != b: %d (expected 0)\n", neq);
    printf("a == b (after change): %d (expected 0)\n", eq2);
    printf("a != b (after change): %d (expected 1)\n", neq2);
    
    int c = 15;
    int gt = (a > b); // T
    int gt2 = (a > c); // F
    int lt = (a < b); // F
    int lt2 = (a < c); // T

    printf("a > b: %d (expected 1)\n", gt);
    printf("a > c: %d (expected 0)\n", gt2);
    printf("a < b: %d (expected 0)\n", lt);
    printf("a < c: %d (expected 1)\n", lt2);

    // Test with unsigned
    int x = -1;
    unsigned int ux = (unsigned int)x; // 4294967295 on 32-bit
    int eq_unsigned = (ux == 4294967295U); // T
    printf("x: %d, ux: %u\n", x, ux);
    printf("ux == 4294967295U: %d (expected 1)\n", eq_unsigned);

    int y = -1, z = -2;
    int signed_gt = (y > z); // T
    int unsigned_gt = ((unsigned int)y > (unsigned int)z); // F,
    printf("y: %d, z: %d\n", y, z);
    printf("y > z (signed): %d (expected 1)\n", signed_gt);
    printf("y > z (unsigned): %d (expected 0)\n", unsigned_gt);

}