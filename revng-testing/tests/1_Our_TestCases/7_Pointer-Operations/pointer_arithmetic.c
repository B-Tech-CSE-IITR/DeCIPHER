#include <stdio.h>

/* Pointer arithmetic: tests that revng correctly lifts
   ptr++, ptr--, ptr+n, and pointer-difference expressions.
   These lower to GEP + load in LLVM IR; wrong stride or sign
   extension would produce wrong element accesses. */
int main(void) {
    int arr[5] = {10, 20, 30, 40, 50};
    int *p = arr;

    int a = *p;         /* arr[0] = 10 */
    p++;
    int b = *p;         /* arr[1] = 20 */
    p += 2;
    int c = *p;         /* arr[3] = 40 */
    p--;
    int d = *p;         /* arr[2] = 30 */

    int diff = (int)(p - arr); /* pointer difference = 2 */

    printf("a=%d b=%d c=%d d=%d diff=%d\n", a, b, c, d, diff);

    /* XOR-pack all five values; any wrong element or stride is caught */
    return a ^ (b << 4) ^ (c << 8) ^ (d << 12) ^ (diff << 16);
}
