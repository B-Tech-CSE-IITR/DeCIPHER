#include <stdio.h>

union Data {
    int i;
    float f;
    char c;
};

int main() {
    union Data data;
    data.i = 10;
    printf("int: %d\n", data.i);
    data.f = 3.14f;
    printf("float: %.2f\n", data.f);
    return 0;
}
