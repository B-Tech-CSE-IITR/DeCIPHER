// Test: inequality comparison
// Focus: CMP + SETNE
// Check: icmp ne lowering

#include <stdio.h>

int main() {
    int a = 42;
    int b = 43;
    int not_equal = (a != b);
    printf("42 != 43: %d\n", not_equal);
    
    int c = 10;
    int d = 10;
    int equal = (c != d);
    printf("10 != 10: %d\n", equal);
    
    // Non-zero check (common pattern)
    int e = 5;
    int is_nonzero = (e != 0);
    printf("5 != 0: %d\n", is_nonzero);
    
    return 0;
}
