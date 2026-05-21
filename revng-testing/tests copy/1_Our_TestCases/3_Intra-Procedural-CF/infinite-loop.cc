#include <stdio.h>

// ⚠️ DANGER : Inifinite Loop : Don't Run

int main() {
    int count = 0;
    while (1) {
        count++;
        if(count > 100) {
            break; // This will never be reached
        }
    }
    printf("Count: %d\n", count);
    return 0;
}
