/*
 * FEATURE : Struct field alignment and implicit padding
 * INPUTS  : x  — argv[1][0]  signed byte  [-128, 127]
 *           y  — argv[1][1]  signed byte  [-128, 127]
 * OUTPUT  : weighted sum of all four fields read back from the struct
 *
 * KLEE checks:
 *   - return-code equality for all (x, y) pairs
 *   - every field is read from the CORRECT byte offset in the struct
 *   - padding bytes between fields are NOT read as field data
 *
 * Struct layout (x86-64 SysV, natural alignment):
 *
 *   offset  0 :  char  a   (1 byte)
 *   offset  1 :  [3 bytes implicit padding]
 *   offset  4 :  int   b   (4 bytes)
 *   offset  8 :  char  c   (1 byte)
 *   offset  9 :  [1 byte implicit padding]
 *   offset 10 :  short d   (2 bytes)
 *   sizeof(Mixed) = 12 bytes
 *
 * Critical decompiler property:
 *   If revng emits a GEP for field `b` at byte offset 1 instead of 4,
 *   the read overlaps the padding bytes and returns garbage.  With symbolic
 *   (x, y) KLEE detects the divergence in the weighted return value.
 */

typedef struct {
    char  a;
    int   b;
    char  c;
    short d;
} Mixed;

static int struct_ops(int x, int y)
{
    Mixed s;
    s.a = (char)x;
    s.b = y;
    s.c = (char)(x ^ y);
    s.d = (short)(x + y);

    /* Read each field back and combine with distinct weights so that
       a wrong value in any single field changes the overall result. */
    int ra = (int)(signed char)s.a;    /* expected: x             */
    int rb = s.b;                       /* expected: y             */
    int rc = (int)(signed char)s.c;    /* expected: x ^ y (char)  */
    int rd = (int)(signed short)s.d;   /* expected: x + y (short) */

    return ra + rb * 3 + rc * 5 + rd * 7;
}

int main(int argc, char **argv)
{
    int x = (argc > 1) ? (int)(signed char)argv[1][0] : 0;
    int y = (argc > 1) ? (int)(signed char)argv[1][1] : 0;
    return struct_ops(x, y);
}
