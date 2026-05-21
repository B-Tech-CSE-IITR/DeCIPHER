/*
 * FEATURE : Sparse switch statement → binary-search / if-chain in the binary
 * INPUTS  : x  — symbolic int (full 32-bit range via two symbolic bytes)
 * OUTPUT  : rank of the matched case (1-4) or 0 for default
 *
 * KLEE checks:
 *   - return-code equality across 5 symbolic paths
 *   - all four case edges and the default edge are reachable
 *
 * Cases are widely spaced {1, 10, 100, 1000} so the compiler cannot use
 * a jump table; it instead emits a comparison tree or cascaded branches.
 * revng must recover each branch target without a .rodata table.
 *
 * Input construction: combine two symbolic bytes into a 16-bit signed value
 * so KLEE can reach all four case values and the surrounding default region
 * within a bounded exploration space.
 */

static int sparse_dispatch(int x)
{
    switch (x) {
        case 1:    return 1;
        case 10:   return 2;
        case 100:  return 3;
        case 1000: return 4;
        default:   return 0;
    }
}

int main(int argc, char **argv)
{
    /* Build a 16-bit value from two symbolic bytes: range [-32768, 32767].
       All four case constants (1, 10, 100, 1000) are reachable. */
    int lo = (argc > 1) ? (int)(unsigned char)argv[1][0] : 0;
    int hi = (argc > 1) ? (int)(signed char)argv[1][1]  : 0;
    int x  = (hi << 8) | lo;
    return sparse_dispatch(x);
}
