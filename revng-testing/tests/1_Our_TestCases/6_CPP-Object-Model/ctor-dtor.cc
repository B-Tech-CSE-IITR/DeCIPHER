#include <stdio.h>

/* C++ constructor/destructor: the constructor sets value=7 (non-zero so
   a missed ctor is distinguishable from zero-initialisation).
   Returning c.value verifies the constructor ran and the member was stored. */
class Counter {
public:
    int value;
    Counter()  { value = 7; printf("Constructor\n"); }
    ~Counter() { printf("Destructor\n"); }
};

int main(void) {
    Counter c;
    printf("Value: %d\n", c.value);
    return c.value;
}
