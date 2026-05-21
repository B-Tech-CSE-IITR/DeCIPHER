#include <stdio.h>

/* Struct member access: p.x and p.y are stored and loaded through
   the struct layout.  The return value p.x + p.y encodes both field
   values so KLEE verifies field offset arithmetic in the lifted IR. */
struct Point {
    int x;
    int y;
};

int main(void) {
    struct Point p;
    p.x = 10;
    p.y = 20;
    printf("Point: (%d, %d)\n", p.x, p.y);
    return p.x + p.y;   /* 30 — verifies both field stores and loads */
}
