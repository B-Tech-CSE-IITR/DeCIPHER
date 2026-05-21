/*
 * FEATURE : Recursive function call — stack frame setup and teardown
 * INPUTS  : n  — argv[1][0] masked to [0, 7]
 * OUTPUT  : n!  (factorial of n)
 *
 * KLEE checks:
 *   - return-code equality for all 8 values of n  ∈ {0,1,2,3,4,5,6,7}
 *   - each recursive call preserves the caller's registers on the stack
 *   - the base-case branch and the recursive branch are both reachable
 *   - the return-address chain is intact (no frame corruption)
 *
 * Expected values: 0!→1  1!→1  2!→2  3!→6  4!→24  5!→120  6!→720  7!→5040
 * All fit comfortably in a 32-bit signed integer (max 5040 << INT_MAX).
 *
 * Critical decompiler property:
 *   Every recursive call generates a fresh stack frame.  revng must correctly
 *   recover:
 *     1. The callee-saved register saves/restores (prologue/epilogue)
 *     2. The argument passed in rdi (n-1) for the recursive call
 *     3. The multiplication of the recursive result by the live value of n
 *   A missing save/restore causes the live `n` to be corrupted after the
 *   recursive return, producing a wrong product that KLEE detects.
 */

static int factorial(int n)
{
    if (n <= 0)
        return 1;
    return n * factorial(n - 1);
}

int main(int argc, char **argv)
{
    /* Mask to [0, 7]: max depth = 7, no integer overflow. */
    int n = (argc > 1) ? (int)((unsigned char)argv[1][0] & 0x07u) : 0;
    return factorial(n);
}
