#include <stdio.h>

/* Minimal class with one public member.
   Returning s.value directly verifies the store/load of the
   member through the class layout in the lifted IR. */
class Simple {
public:
    int value;
};

int main(void) {
    Simple s;
    s.value = 42;
    printf("Value: %d\n", s.value);
    return s.value;
}
