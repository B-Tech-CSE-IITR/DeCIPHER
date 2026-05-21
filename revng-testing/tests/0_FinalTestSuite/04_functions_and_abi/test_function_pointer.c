/*
 * FEATURE : Indirect call through a function pointer
 * INPUTS  : sel — argv[1][0] & 1  (0 → add,  1 → sub)
 *           x   — argv[1][1]  signed byte  [-128, 127]
 *           y   — argv[1][2]  signed byte  [-128, 127]
 * OUTPUT  : add(x, y) = x+y   OR   sub(x, y) = x-y
 *
 * KLEE checks:
 *   - return-code equality for all (sel, x, y) triples — 2 call targets
 *   - the indirect call jumps to the CORRECT function for each value of sel
 *   - the function pointer variable is live in the callee register at CALL time
 *
 * Critical decompiler property:
 *   A direct call in LLVM IR is `call @add(...)`.
 *   An indirect call through a function pointer is `call %fn(...)` where %fn
 *   holds the address of the selected function.
 *   revng must preserve the conditional assignment of the function pointer and
 *   emit an indirect call rather than collapsing it into a direct call to one
 *   of the two targets.
 *
 *   If revng always calls `add` regardless of sel, then for sel=1 the
 *   baseline returns x-y but the lifted code returns x+y.  KLEE detects
 *   this divergence whenever x ≠ y (which symbolic exploration covers).
 *
 * No function-pointer table is used (avoids .rodata global dependency);
 * the pointer is selected via a conditional expression in a local variable.
 */

typedef int (*bin_op)(int, int);

static int add(int x, int y) { return x + y; }
static int sub(int x, int y) { return x - y; }

static int apply(bin_op fn, int x, int y)
{
    return fn(x, y);
}

int main(int argc, char **argv)
{
    int sel = (argc > 1) ? (int)((unsigned char)argv[1][0] & 0x01u) : 0;
    int x   = (argc > 1) ? (int)(signed char)argv[1][1] : 0;
    int y   = (argc > 1) ? (int)(signed char)argv[1][2] : 0;

    bin_op fn = (sel == 0) ? add : sub;
    return apply(fn, x, y);
}
