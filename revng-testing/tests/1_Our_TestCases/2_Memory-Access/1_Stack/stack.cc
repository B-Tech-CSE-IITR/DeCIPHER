#include <cstdio>

/* Stack variables: the %p address lines produce different concrete pointers
   in each KLEE phase, but our printf stub captures the format string only,
   so they compare equal.  The final return value encodes the modified x and c
   so arithmetic on stack variables is also verified. */
int main(void) {
    int  x = 42;
    char c = 'A';

    printf("Stack variable x: %d\n", x);
    printf("Stack variable c: %c\n", c);
    printf("Address of x: %p\n", (void *)&x);
    printf("Address of c: %p\n", (void *)&c);

    x = 100;
    c = 'B';
    printf("Modified x: %d\n", x);
    printf("Modified c: %c\n", c);

    return x ^ (int)(unsigned char)c;
}
