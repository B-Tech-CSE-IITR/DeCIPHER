/*
 * FEATURE : Short-circuit evaluation of && and ||
 * INPUTS  : a  — argv[1][0],  b  — argv[1][1]  (symbolic signed bytes)
 * OUTPUT  : bit-mask return value — each bit flags a distinct predicate
 *
 * KLEE checks:
 *   - return-code equality for all sign-combinations of (a, b)
 *   - right-hand side of && must NOT be evaluated when left side is false
 *   - right-hand side of || must NOT be evaluated when left side is true
 *
 * Bit 0  : (a > 0) && (b > 0)   — both positive
 * Bit 1  : (a < 0) || (b < 0)   — at least one negative
 * Bit 2  : (a == 0) || (b == 0) — at least one zero
 */

static int short_circuit(int a, int b)
{
    int r = 0;
    if (a > 0  && b > 0)   r |= 1;
    if (a < 0  || b < 0)   r |= 2;
    if (a == 0 || b == 0)  r |= 4;
    return r;
}

int main(int argc, char **argv)
{
    int a = (argc > 1) ? (int)(signed char)argv[1][0] : 0;
    int b = (argc > 1) ? (int)(signed char)argv[1][1] : 0;
    return short_circuit(a, b);
}
