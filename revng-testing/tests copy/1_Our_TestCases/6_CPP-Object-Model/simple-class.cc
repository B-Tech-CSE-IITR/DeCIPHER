#include <stdio.h>

class Simple {
public:
    int value;
};

int main() {
    Simple s;
    s.value = 42;
    printf("Value: %d\n", s.value);
    return 0;
}
