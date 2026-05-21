#include <stdio.h>

int main(void) {
    int a = 100;
    printf("%d", a);
    return a;   /* verifies the variable value is preserved through lifting */
}
