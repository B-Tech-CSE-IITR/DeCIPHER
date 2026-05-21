#include <stdio.h>

int main(void) {
    int a = 10;
    printf("%d\n", a);
    return a;   /* verifies the variable value is preserved through lifting */
}
