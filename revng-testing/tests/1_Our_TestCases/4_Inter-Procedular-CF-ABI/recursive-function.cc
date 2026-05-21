#include <stdio.h>

/* Fixed input (n=5) keeps the recursion depth bounded and KLEE path-count
   manageable.  Returning the result directly verifies that the recursive
   call chain and the multiply-then-return ABI are correctly reconstructed. */
int factorial(int n) {
    if (n <= 1) return 1;
    return n * factorial(n - 1);
}

int main(void) {
    int result = factorial(5);   /* 5! = 120 */
    printf("Factorial: %d\n", result);
    return result;
}
