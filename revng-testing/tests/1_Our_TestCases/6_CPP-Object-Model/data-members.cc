#include <stdio.h>

/* C++ class with two public data members.
   Returning p.x + p.y encodes both field values; a wrong field offset
   in the lifted IR would produce an incorrect sum. */
class Point {
public:
    int x;
    int y;
};

int main(void) {
    Point p;
    p.x = 10;
    p.y = 20;
    printf("Point: (%d, %d)\n", p.x, p.y);
    return p.x + p.y;   /* 30 */
}
