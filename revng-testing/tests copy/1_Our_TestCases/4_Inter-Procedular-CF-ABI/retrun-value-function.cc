#include <stdio.h>

int get_value() {
    return 42;
}

int main() {
    int x = get_value();
    printf("Value: %d\n", x);
    return 0;
}
