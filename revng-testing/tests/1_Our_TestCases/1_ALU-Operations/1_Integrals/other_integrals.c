#include <stdio.h>

/* Tests long long, char, short, and unsigned int arithmetic.
   The early 'return 0' in the original made the char/short/unsigned code
   unreachable — fixed here so all four types are exercised.
   Lower 31 bits of each result are XOR-folded into the return value. */
int main(void) {
    /* long long */
    long long x = 10000000000000000LL;
    long long y = 20LL;
    long long z = x + y;
    printf("z: %lld\n", z);

    /* char wrap-around: 'A'(65) + 'B'(66) = 131, wraps to -125 as signed char */
    char ca = 'A';
    char cb = 'B';
    char cc = (char)(ca + cb);
    printf("char sum: %d\n", (int)cc);

    /* short arithmetic */
    short s1 = 100, s2 = 200;
    short s3 = (short)(s1 + s2);
    printf("short sum: %d\n", (int)s3);

    /* unsigned int overflow wrap */
    unsigned int u1 = 3000000000U;
    unsigned int u2 = 1500000000U;
    unsigned int u3 = u1 + u2;
    printf("uint overflow: %u\n", u3);

    int rz = (int)((z ^ (z >> 32)) & 0x7FFFFFFF);
    return rz ^ (int)cc ^ (int)s3 ^ (int)u3;
}
