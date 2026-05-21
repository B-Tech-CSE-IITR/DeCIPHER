#include <stdio.h>

/* Three distinct return paths, each returning a different code:
   1 = x in (50, 150), 2 = x >= 150, 3 = x <= 50.
   Using unsigned char [0,255] as input exercises all three paths.
   KLEE verifies both the branch taken (via format string) and
   the return code for every symbolic x. */
int main(int argc, char *argv[]) {
    int x = (argc > 1) ? (int)(unsigned char)argv[1][0] : 100;
    if (x > 50) {
        if (x < 150) {
            printf("x between 50 and 150\n");
            return 1;
        } else {
            printf("x >= 150\n");
            return 2;
        }
    } else {
        printf("x <= 50\n");
        return 3;
    }
}
