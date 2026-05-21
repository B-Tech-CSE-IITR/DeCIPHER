#include <stdio.h>

/* Symbolic x drives a single if/else.
   Return 1 for the true branch, 0 for the false branch — both the
   format string sequence and the return value encode the decision. */
int main(int argc, char *argv[]) {
    int x = (argc > 1) ? (int)(signed char)argv[1][0] : 15;
    if (x > 10) {
        printf("x is greater than 10\n");
        return 1;
    } else {
        printf("x is not greater than 10\n");
        return 0;
    }
}
