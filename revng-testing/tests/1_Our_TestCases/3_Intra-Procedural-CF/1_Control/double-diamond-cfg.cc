#include <stdio.h>

/* Two independent if/else diamonds chained together.
   Symbolic x drives the first diamond; y=5 (concrete) drives the second.
   KLEE forks on x and verifies result = {10 or 5} + {20 or 15}. */
int main(int argc, char *argv[]) {
    int x      = (argc > 1) ? (int)(signed char)argv[1][0] : 10;
    int y      = 5;
    int result = 0;

    if (x > 5) {
        result += 10;
        printf("x>5\n");
    } else {
        result += 5;
        printf("x<=5\n");
    }

    if (y > 3) {
        result += 20;
        printf("y>3\n");
    } else {
        result += 15;
        printf("y<=3\n");
    }

    printf("result: %d\n", result);
    return result;
}
