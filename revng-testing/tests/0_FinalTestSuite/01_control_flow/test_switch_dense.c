/*
 * FEATURE : Dense switch statement → jump table in the binary
 * INPUTS  : x  — argv[1][0] (symbolic signed byte, full range)
 * OUTPUT  : case-specific constant, or 0 for default
 *
 * KLEE checks:
 *   - return-code equality for all 9 symbolic paths
 *   - all 8 case targets of the jump table are reachable
 *   - the default edge (x < 0 or x > 7) is also reachable
 *
 * At -O1/-O2 the compiler emits:
 *   range-check → indirect jump through a pointer table in .rodata
 * revng must recover all 9 branch targets from the table.
 */

static int dense_dispatch(int x)
{
    switch (x) {
        case 0: return 10;
        case 1: return 20;
        case 2: return 30;
        case 3: return 40;
        case 4: return 50;
        case 5: return 60;
        case 6: return 70;
        case 7: return 80;
        default: return 0;
    }
}

int main(int argc, char **argv)
{
    /* Full signed-byte range; values outside [0,7] hit the default. */
    int x = (argc > 1) ? (int)(signed char)argv[1][0] : 0;
    return dense_dispatch(x);
}
