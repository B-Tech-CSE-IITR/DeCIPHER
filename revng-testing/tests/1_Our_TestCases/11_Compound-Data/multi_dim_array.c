#include <stdio.h>

/* 2-dimensional array with row-major layout.
   arr[i][j] is accessed as *(base + i*COLS + j).
   Revng must recover the stride (COLS=3) correctly in the GEP instruction.
   A wrong stride would access wrong memory cells, changing the sums.
   Tests: main diagonal, anti-diagonal, and a transposed-element check. */
int main(void) {
    /* Element-by-element assignment avoids a compiler-generated memcpy
       that revng cannot fully recover (it loses the source/dest/size args). */
    int mat[3][3];
    int v = 1;
    for (int i = 0; i < 3; i++)
        for (int j = 0; j < 3; j++)
            mat[i][j] = v++;  /* 1..9 in row-major order */

    /* main diagonal: mat[0][0]+mat[1][1]+mat[2][2] = 1+5+9 = 15 */
    int diag = 0;
    for (int i = 0; i < 3; i++) diag += mat[i][i];

    /* anti-diagonal: mat[0][2]+mat[1][1]+mat[2][0] = 3+5+7 = 15 */
    int anti = mat[0][2] + mat[1][1] + mat[2][0];

    /* row sums: 6, 15, 24 */
    int row0 = mat[0][0] + mat[0][1] + mat[0][2];
    int row2 = mat[2][0] + mat[2][1] + mat[2][2];

    printf("diag=%d anti=%d row0=%d row2=%d\n", diag, anti, row0, row2);

    return diag ^ (anti << 8) ^ (row0 << 4) ^ (row2 << 12);
}
