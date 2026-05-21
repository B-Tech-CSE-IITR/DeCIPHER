#include <stdio.h>

int main(){
    double a = 10.5;
    double b = 3.2;

    double add = a + b;
    double subtract = a - b;

    printf("add: %.2lf (expected 13.70)\n", add);
    printf("subtract: %.2lf (expected 7.30)\n", subtract);

    // Multiplication and Division
    double multiply = a * b;
    double divide = a / b;

    printf("multiply: %.2lf (expected 33.60)\n", multiply);
    printf("divide: %.2lf (expected 3.28)\n", divide);
    return 0;
}