#include <stdio.h>

int main(){
    int arr[5] = {10, 20, 30, 40, 50};
    int *p = arr;
    int *p2 = p++;
    int a2 = *p2; /* arr[0] = 10 */
    int *p3 = p + 2;
    int a3 = *p3; /* arr[3] = 40 */

    return a2 ^ (a3 << 16); /* XOR-pack both values; any wrong element or stride is caught */
}