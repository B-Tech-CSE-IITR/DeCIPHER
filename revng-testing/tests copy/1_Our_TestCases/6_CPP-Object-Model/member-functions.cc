#include <stdio.h>

class Calculator {
public:
    int add(int a, int b) {
        return a + b;
    }
};

int main() {
    Calculator calc;
    int result = calc.add(5, 3);
    printf("Result: %d\n", result);
    return 0;
}
