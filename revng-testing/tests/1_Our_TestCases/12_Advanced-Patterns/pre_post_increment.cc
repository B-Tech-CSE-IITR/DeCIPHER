#include <stdio.h>

/* Pre-increment (++i) vs post-increment (i++): the difference is WHEN the
   side-effect occurs relative to reading the value.
   - i++ evaluates to the OLD value, then increments
   - ++i increments first, evaluates to the NEW value
   Revng must correctly order the load, the increment, and the store when
   lifting these compound expressions.  A wrong order gives wrong values
   for a, b, c, d.  Symbolic x as the initial value lets KLEE verify
   the relationships for all inputs. */
int main(int argc, char *argv[]) {
    int x = (argc > 1) ? (int)(signed char)argv[1][0] : 5;

    int a = x++;   /* a = x,   x = x+1 */
    int b = ++x;   /* x = x+2, b = x+2 */
    int c = x--;   /* c = x+2, x = x+1 */
    int d = --x;   /* x = x,   d = x   */

    printf("a=%d b=%d c=%d d=%d final_x=%d\n", a, b, c, d, x);

    /* Invariants for any x:  a==x_orig, b==x_orig+2, c==x_orig+2, d==x_orig */
    return a ^ (b << 8) ^ c ^ (d << 8) ^ x;
}
