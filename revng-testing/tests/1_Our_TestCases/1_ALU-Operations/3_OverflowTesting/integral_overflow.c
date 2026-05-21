#include <stdio.h>
#include <limits.h>

/* Two's-complement wrap-around for signed/unsigned int and long.
   The XOR of all overflow results is returned so KLEE verifies the
   actual wrapped values, not just that the printf format strings match. */
int main(void) {
    /* signed int */
    int max_int = INT_MAX;
    int min_int = INT_MIN;
    int si_over  = max_int + 1;   /* wraps to INT_MIN */
    int si_under = min_int - 1;   /* wraps to INT_MAX */
    printf("INT_MAX+1: %d\n",  si_over);
    printf("INT_MIN-1: %d\n",  si_under);

    /* unsigned int */
    unsigned int max_uint  = UINT_MAX;
    unsigned int ui_over   = max_uint + 1U;   /* wraps to 0 */
    unsigned int ui_under  = 0U - 1U;         /* wraps to UINT_MAX */
    printf("UINT_MAX+1: %u\n", ui_over);
    printf("0U-1:       %u\n", ui_under);

    /* signed long (64-bit on Linux x86-64) */
    long max_long = LONG_MAX;
    long min_long = LONG_MIN;
    long sl_over  = max_long + 1L;
    long sl_under = min_long - 1L;
    printf("LONG_MAX+1: %ld\n", sl_over);
    printf("LONG_MIN-1: %ld\n", sl_under);

    /* unsigned long */
    unsigned long max_ulong = ULONG_MAX;
    unsigned long ul_over   = max_ulong + 1UL;
    unsigned long ul_under  = 0UL - 1UL;
    printf("ULONG_MAX+1: %lu\n", ul_over);
    printf("0UL-1:       %lu\n", ul_under);

    int rl = (int)((sl_over ^ sl_under) & 0x7FFFFFFF);
    int ru = (int)((ul_over ^ ul_under) & 0x7FFFFFFF);
    return si_over ^ si_under ^ (int)ui_over ^ (int)ui_under ^ rl ^ ru;
}
