#include <stdio.h>

int main(void) {
    int x = 100;
    int *p1 = &x;
    int **p2 = &p1;
    int y = **p2;
    printf("%d\n", y);
    return y;
}