#include <stdio.h>

/* Multiple return values via output-pointer parameters.
   This pattern is ubiquitous in C system code.  Revng must correctly lift:
   - Passing `&min` and `&max` (stack addresses) in rsi/rdx/rcx
   - Writing to those addresses inside min_max()
   - Reading the updated values back in main()
   Symbolic x is placed as one array element so KLEE verifies the
   correct min/max for all possible inputs. */

void min_max(const int *arr, int n, int *out_min, int *out_max) {
    *out_min = arr[0];
    *out_max = arr[0];
    for (int i = 1; i < n; i++) {
        if (arr[i] < *out_min) *out_min = arr[i];
        if (arr[i] > *out_max) *out_max = arr[i];
    }
}

int main(int argc, char *argv[]) {
    int x   = (argc > 1) ? (int)(signed char)argv[1][0] : 5;
    int arr[5] = {3, x, 7, 1, 9};
    int mn, mx;

    min_max(arr, 5, &mn, &mx);
    printf("min=%d max=%d\n", mn, mx);

    /* KLEE verifies: mn and mx are the actual minimum and maximum */
    return mn ^ (mx << 8);
}
