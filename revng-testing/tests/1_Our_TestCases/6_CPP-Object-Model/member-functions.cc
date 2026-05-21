#include <stdio.h>

/* Member function call: symbolic x is passed to calc.add(x, 3).
   KLEE verifies: for all x, add(x,3) == x+3, testing that the implicit
   'this' pointer and the method call ABI are correctly lifted. */
class Calculator {
public:
    int add(int a, int b) { return a + b; }
};

int main(int argc, char *argv[]) {
    int x      = (argc > 1) ? (int)(signed char)argv[1][0] : 5;
    Calculator calc;
    int result = calc.add(x, 3);
    printf("Result: %d\n", result);
    return result;
}
