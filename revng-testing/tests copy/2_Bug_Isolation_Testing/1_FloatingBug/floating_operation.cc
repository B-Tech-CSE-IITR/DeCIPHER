#include <stdio.h>

int main(){
    float a = 10.5f;
    float b = 3.2f;

    float add = a + b;
    float subtract = a - b;

    printf("add: %.2f (expected 13.70)\n", add);
    printf("subtract: %.2f (expected 7.30)\n", subtract);
    return 0;
}