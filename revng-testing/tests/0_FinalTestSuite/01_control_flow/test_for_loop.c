/*
 * FEATURE : for loop (init ; condition ; increment)
 * INPUTS  : n  — argv[1][0] masked to [0, 15] (unsigned nibble)
 * OUTPUT  : triangular sum  0 + 1 + … + (n-1)  =  n*(n-1)/2
 *
 * KLEE checks:
 *   - return-code equality for all 16 trip-count values
 *   - loop header, body, and exit blocks are all reachable
 *   - no off-by-one error in the lifted back-edge condition
 *
 * Masking to 4 bits keeps exploration bounded (at most 15 iterations).
 * The expected formula gives: n=0→0, n=1→0, n=2→1, n=5→10, n=15→105.
 */

static int tri_sum(int n)
{
    int s = 0;
    for (int i = 0; i < n; i++)
        s += i;
    return s;
}

int main(int argc, char **argv)
{
    /* Mask to [0, 15] — bounds loop without klee_assume. */
    int n = (argc > 1) ? (int)((unsigned char)argv[1][0] & 0x0Fu) : 0;
    return tri_sum(n);
}
