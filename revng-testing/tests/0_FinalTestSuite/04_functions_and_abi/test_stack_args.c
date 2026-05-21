/*
 * FEATURE : Stack-spilled arguments — x86-64 SysV ABI, 8 int parameters
 * INPUTS  : x  — argv[1][0]  signed byte  [-128, 127]
 *           y  — argv[1][1]  signed byte  [-128, 127]
 * OUTPUT  : weighted sum using prime coefficients across all 8 parameters
 *
 * KLEE checks:
 *   - return-code equality for all (x, y) combinations
 *   - arguments 7 and 8 (g, h) are passed on the stack and read back correctly
 *
 * x86-64 SysV ABI argument passing:
 *   arg 1 (a) → rdi    arg 2 (b) → rsi    arg 3 (c) → rdx
 *   arg 4 (d) → rcx    arg 5 (e) → r8     arg 6 (f) → r9
 *   arg 7 (g) → [rsp+8]  (first stack slot above return address)
 *   arg 8 (h) → [rsp+16] (second stack slot)
 *
 * Critical decompiler property:
 *   The caller must push g and h onto the stack BEFORE the CALL instruction.
 *   The callee must read them at the correct positive offsets from rsp.
 *   If revng misidentifies the stack layout (e.g., swaps g and h, or reads
 *   from rsp+0 instead of rsp+8), the prime-weighted sum diverges and KLEE
 *   detects the error for most (x, y) pairs.
 *
 * Parameters derived from two symbolic inputs to keep KLEE state count
 * bounded while exercising all 8 argument slots:
 *   a = x         b = y         c = x+1       d = y+1
 *   e = x-1       f = y-1       g = x^y (stack slot 1)
 *                               h = x+y (stack slot 2)
 */

static int eight_args(int a, int b, int c, int d,
                       int e, int f, int g, int h)
{
    return a      + b  * 2
         + c  * 3 + d  * 5
         + e  * 7 + f  * 11
         + g  * 13                /* stack-passed */
         + h  * 17;               /* stack-passed */
}

int main(int argc, char **argv)
{
    int x = (argc > 1) ? (int)(signed char)argv[1][0] : 0;
    int y = (argc > 1) ? (int)(signed char)argv[1][1] : 0;

    return eight_args(
        x,     y,
        x + 1, y + 1,
        x - 1, y - 1,
        x ^ y,           /* arg 7 — stack slot 1 */
        x + y            /* arg 8 — stack slot 2 */
    );
}
