#include <stdio.h>
#include <stdlib.h>

// Failure Reason : <stdlib.h> Usage

int main() {
    int* ptr = (int*)malloc(sizeof(int));
    *ptr = 42;
    printf("Value: %d\n", *ptr);
    free(ptr);
    return 0;
}