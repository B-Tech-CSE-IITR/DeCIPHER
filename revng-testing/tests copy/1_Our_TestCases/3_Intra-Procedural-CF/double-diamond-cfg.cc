#include <stdio.h>

int main() {
    int x = 10;
    int y = 5;
    int result = 0;
    
    if (x > 5) {
        result += 10;
    } else {
        result += 5;
    }
    
    if (y > 3) {
        result += 20;
    } else {
        result += 15;
    }
    
    printf("Result: %d\n", result);
    return 0;
}
