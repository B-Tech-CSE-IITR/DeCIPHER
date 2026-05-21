#include <stdio.h>
#include <stdlib.h>

/* Heap allocation: the value written through the pointer and read back
   is encoded in the return value so KLEE verifies the store/load pair,
   not just that printf was called. */
int main(void) {
    int *ptr = (int *)malloc(sizeof(int));
    *ptr = 42;
    printf("Value: %d\n", *ptr);
    int val = *ptr;
    free(ptr);
    return val;
}
