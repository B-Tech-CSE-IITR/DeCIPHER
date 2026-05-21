#include <stdio.h>

/* Six switch test cases covering basic, dense (jump-table), sparse,
   fallthrough, grouped empty cases, and nested switch.
   Each result is saved and all six are XOR-packed into the return value
   so KLEE detects any mis-lifted jump table or branch target. */
int main(void) {
    int x, y, result;
    int r1, r2, r3, r4, r5, r6;

    /* TC1: basic (if-chain lowering) */
    x = 2; result = 0;
    switch (x) {
        case 1: result = 10; break;
        case 2: result = 20; break;
        case 3: result = 30; break;
        case 4: result = 40; break;
        default: result = -1; break;
    }
    r1 = result;
    printf("TC1 x=%d result=%d\n", x, result);

    /* TC2: dense switch — compiler generates a jump table */
    x = 5; result = 0;
    switch (x) {
        case 0: result = 100; break;
        case 1: result = 101; break;
        case 2: result = 102; break;
        case 3: result = 103; break;
        case 4: result = 104; break;
        case 5: result = 105; break;
        case 6: result = 106; break;
        case 7: result = 107; break;
        case 8: result = 108; break;
        case 9: result = 109; break;
        default: result = -1; break;
    }
    r2 = result;
    printf("TC2 x=%d result=%d\n", x, result);

    /* TC3: sparse switch — compiler uses a binary search or chained cmp */
    x = 500; result = 0;
    switch (x) {
        case 1:    result = 1000; break;
        case 10:   result = 1010; break;
        case 50:   result = 1050; break;
        case 100:  result = 1100; break;
        case 500:  result = 1500; break;
        case 1000: result = 2000; break;
        default:   result = -1;   break;
    }
    r3 = result;
    printf("TC3 x=%d result=%d\n", x, result);

    /* TC4: fallthrough (case 1 → 2 → 3, result = 1+2+3 = 6) */
    x = 1; result = 0;
    switch (x) {
        case 1: result += 1; /* fallthrough */
        case 2: result += 2; /* fallthrough */
        case 3: result += 3; break;
        case 4: case 5: case 6: result = 456; break;
        case 7: result += 7;    /* fallthrough */
        case 8: result += 8;    /* fallthrough */
        default: result += 100; break;
    }
    r4 = result;
    printf("TC4 x=%d result=%d\n", x, result);

    /* TC5: grouped empty cases */
    x = 5; result = 0;
    switch (x) {
        case 4: case 5: case 6: result = 456; break;
        case 7: case 8: case 9: result = 789; break;
        default: result = 0; break;
    }
    r5 = result;
    printf("TC5 x=%d result=%d\n", x, result);

    /* TC6: nested switch */
    x = 1; y = 20; result = 0;
    switch (x) {
        case 1:
            switch (y) {
                case 10: result = 110; break;
                case 20: result = 120; break;
                default: result = 100; break;
            }
            break;
        case 2:
            switch (y) {
                case 10: result = 210; break;
                case 20: result = 220; break;
                default: result = 200; break;
            }
            break;
        default: result = -1; break;
    }
    r6 = result;
    printf("TC6 x=%d y=%d result=%d\n", x, y, result);

    return r1 ^ r2 ^ r3 ^ r4 ^ r5 ^ r6;
}
