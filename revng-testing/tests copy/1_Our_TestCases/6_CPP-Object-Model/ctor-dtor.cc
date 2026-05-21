#include <stdio.h>

class Counter {
public:
    int value;
    
    Counter() {
        value = 0;
        printf("Constructor\n");
    }
    
    ~Counter() {
        printf("Destructor\n");
    }
};

int main() {
    Counter c;
    printf("Value: %d\n", c.value);
    return 0;
}
