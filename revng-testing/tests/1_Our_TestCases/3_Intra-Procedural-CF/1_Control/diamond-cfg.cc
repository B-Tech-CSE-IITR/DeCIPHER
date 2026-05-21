#include <stdio.h>

/* Symbolic x drives a single if/else diamond.
   KLEE forks on x>5 and x<=5, verifying both branches.
   Returning 'result' (1 or 0) makes the branch decision directly observable. */
int main(int argc, char *argv[]) {
    int x      = (argc > 1) ? (int)(signed char)argv[1][0] : 10;
    int result;
    if (x > 5) {
        result = 1;
        printf("x>5\n");
    } else {
        result = 0;
        printf("x<=5\n");
    }
    printf("result: %d\n", result);
    return result;
}
