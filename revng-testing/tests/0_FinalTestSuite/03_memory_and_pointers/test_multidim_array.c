/*
 * FEATURE : 2-D array (row-major) — access via mat[r][c]
 * INPUTS  : r  — argv[1][0] masked to [0, 3]  (row index)
 *           c  — argv[1][1] masked to [0, 3]  (column index)
 * OUTPUT  : mat[r][c]  =  r * COLS + c + 1
 *
 * KLEE checks:
 *   - return-code equality for all 16 (r, c) combinations
 *   - row stride is COLS * sizeof(int) = 4 * 4 = 16 bytes
 *   - mat[r][c] lowers to GEP with indices [r][c], not a flat [r*4+c]
 *
 * Critical decompiler property:
 *   In LLVM IR, `getelementptr [4 x i32], [4 x i32]* mat, i64 r, i64 c`
 *   multiplies `r` by the FULL ROW SIZE (4 ints = 16 bytes), then adds
 *   `c * sizeof(int)` (4 bytes) for the column.
 *   If revng uses element stride (4 bytes) instead of row stride (16 bytes),
 *   access to mat[2][0] would return the value at mat[0][2], causing a
 *   divergence that KLEE detects.
 *
 * Matrix filled element-by-element (1..16 in row-major order):
 *   mat[0][] = { 1,  2,  3,  4}
 *   mat[1][] = { 5,  6,  7,  8}
 *   mat[2][] = { 9, 10, 11, 12}
 *   mat[3][] = {13, 14, 15, 16}
 */

static int mat_access(int r, int c)
{
    int mat[4][4];
    int v = 1;
    for (int i = 0; i < 4; i++)
        for (int j = 0; j < 4; j++)
            mat[i][j] = v++;

    return mat[r][c];
}

int main(int argc, char **argv)
{
    /* Both dimensions masked to [0, 3] — always within the 4x4 matrix. */
    int r = (argc > 1) ? (int)((unsigned char)argv[1][0] & 0x03u) : 0;
    int c = (argc > 1) ? (int)((unsigned char)argv[1][1] & 0x03u) : 0;
    return mat_access(r, c);
}
