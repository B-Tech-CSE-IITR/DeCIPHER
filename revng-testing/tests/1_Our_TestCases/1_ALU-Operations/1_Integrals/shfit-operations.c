#include <stdio.h>

/* Covers left/right shifts on int, long, long long, signed (arithmetic),
   and unsigned (logical).  All shift results are XOR-packed into the return
   value so KLEE detects any mis-lifted shift instruction. */
int main(void) {
    int a = 5;
    int shl2 = a << 2;          /* 5 << 2 = 20 */
    printf("int %d << 2 = %d\n", a, shl2);

    int b = 32;
    int shr2 = b >> 2;          /* 32 >> 2 = 8 */
    printf("int %d >> 2 = %d\n", b, shr2);

    int signed_val   = -16;
    int arith_shr    = signed_val >> 2;   /* arithmetic: -16>>2 = -4 */
    printf("signed %d >> 2 (arith) = %d\n", signed_val, arith_shr);

    unsigned int uval    = 16U;
    unsigned int logic_shr = uval >> 2;   /* logical: 16>>2 = 4 */
    printf("unsigned %u >> 2 (logic) = %u\n", uval, logic_shr);

    long lv  = 104232232333L;
    long lsl = lv << 3;
    printf("long %ld << 3 = %ld\n", lv, lsl);

    long long llv  = 6400000LL;
    long long llsr = llv >> 3;   /* 6400000 >> 3 = 800000 */
    printf("longlong %lld >> 3 = %lld\n", llv, llsr);

    int r  = shl2 ^ shr2 ^ arith_shr ^ (int)logic_shr;
    int r2 = (int)(lsl  & 0x7FFFFFFF);
    int r3 = (int)(llsr & 0x7FFFFFFF);
    return r ^ r2 ^ r3;
}
