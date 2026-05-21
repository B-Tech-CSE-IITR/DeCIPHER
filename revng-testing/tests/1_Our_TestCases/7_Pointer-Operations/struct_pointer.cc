#include <stdio.h>

/* Struct access via pointer ('->') operator.
   In contrast to struct.cc which uses value semantics, this test exercises:
   - Passing a struct pointer to a function (&vec argument)
   - Field mutation through a pointer (->x, ->y, ->z)
   - Returning a computed result from pointer-based accesses
   Revng must correctly recover: base_ptr + field_byte_offset. */

typedef struct { int x; int y; int z; } Vec3;

void scale(Vec3 *v, int factor) {
    v->x *= factor;
    v->y *= factor;
    v->z *= factor;
}

int dot(const Vec3 *a, const Vec3 *b) {
    return a->x * b->x + a->y * b->y + a->z * b->z;
}

int main(int argc, char *argv[]) {
    int f = (argc > 1) ? (int)(signed char)argv[1][0] : 2;

    Vec3 v = {1, 2, 3};
    scale(&v, f);                   /* v = {f, 2f, 3f} */

    Vec3 u = {1, 1, 1};
    int d = dot(&v, &u);            /* f + 2f + 3f = 6f */

    printf("v=(%d,%d,%d) dot=%d\n", v.x, v.y, v.z, d);

    /* KLEE verifies: for all symbolic f, d == 6*f */
    return d;
}
