#include <stdio.h>

/* Array of structs: element stride = sizeof(Item) = 8 bytes.
   GEP for items[i].value must multiply i by 8 (not 4).
   A wrong stride would read from the wrong struct member.
   Symbolic x is placed in items[1].value so KLEE verifies the
   correct maximum is found for all possible x. */
typedef struct { int id; int value; } Item;

int find_max_value(const Item *arr, int n) {
    int max = arr[0].value;
    for (int i = 1; i < n; i++) {
        if (arr[i].value > max) max = arr[i].value;
    }
    return max;
}

int find_max_id(const Item *arr, int n) {
    int best_id = arr[0].id, best_val = arr[0].value;
    for (int i = 1; i < n; i++) {
        if (arr[i].value > best_val) {
            best_val = arr[i].value;
            best_id  = arr[i].id;
        }
    }
    return best_id;
}

int main(int argc, char *argv[]) {
    int x = (argc > 1) ? (int)(signed char)argv[1][0] : 10;

    Item items[4] = {{0, 5}, {1, x}, {2, 8}, {3, 3}};

    int mv = find_max_value(items, 4);
    int mi = find_max_id(items, 4);

    printf("max_value=%d max_id=%d\n", mv, mi);

    return mv ^ (mi << 8);
}
