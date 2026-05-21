/*
 * FEATURE : while loop with an arbitrary back-edge
 * INPUTS  : n  — argv[1][0] masked to [0, 15] (unsigned nibble)
 * OUTPUT  : descending sum  n + (n-1) + … + 1  =  n*(n+1)/2
 *
 * KLEE checks:
 *   - return-code equality for all 16 trip-count values
 *   - back-edge and exit-edge from the loop header are both explored
 *   - decrement of the induction variable is correctly lifted
 *
 * Expected values: n=0→0, n=1→1, n=2→3, n=5→15, n=15→120.
 */

static int descend_sum(int n)
{
    int s = 0;
    while (n > 0) {
        s += n;
        n--;
    }
    return s;
}

int main(int argc, char **argv)
{
    int n = (argc > 1) ? (int)((unsigned char)argv[1][0] & 0x0Fu) : 0;
    return descend_sum(n);
}
