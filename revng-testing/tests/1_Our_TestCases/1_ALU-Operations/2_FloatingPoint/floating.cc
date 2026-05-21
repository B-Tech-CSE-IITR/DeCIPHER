#include <stdio.h>

int main(){
    float a = 10.5f;
    float b = 3.2f;

    float add = a + b;
    float subtract = a - b;

    printf("add: %.2f (expected 13.70)\n", add);
    printf("subtract: %.2f (expected 7.30)\n", subtract);

    // Multiplication and Division
    float multiply = a * b;
    float divide = a / b;

    printf("multiply: %.2f (expected 33.60)\n", multiply);
    printf("divide: %.2f (expected 3.28)\n", divide);
    return 0;
}