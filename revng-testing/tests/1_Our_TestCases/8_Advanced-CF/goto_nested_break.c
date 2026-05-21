#include <stdio.h>

/* goto used to break out of nested loops — a common C pattern with no
   direct structured equivalent (unlike single-loop break).
   Revng must lift the unconditional jump and the label as a basic-block
   boundary, then correctly place the join point after both loop bodies.
   Concrete values keep KLEE in a single path; the return value encodes
   which cell was found. */
int main(void) {
    /* Element-by-element assignment avoids a compiler-generated memcpy
       that revng cannot fully recover (it loses the source/dest/size args). */
    int mat[4][4];
    for (int i = 0; i < 4; i++)
        for (int j = 0; j < 4; j++)
            mat[i][j] = i * 4 + j + 1;  /* 1..16 in row-major order */
    int target    = 11;   /* located at mat[2][2] */
    int found_row = -1;
    int found_col = -1;

    for (int i = 0; i < 4; i++) {
        for (int j = 0; j < 4; j++) {
            if (mat[i][j] == target) {
                found_row = i;
                found_col = j;
                goto found;
            }
        }
    }
found:
    printf("found %d at [%d][%d]\n", target, found_row, found_col);

    /* target=11, row=2, col=2 → 11 ^ (2<<4) ^ (2<<8) = 539 */
    return target ^ (found_row << 4) ^ (found_col << 8);
}
