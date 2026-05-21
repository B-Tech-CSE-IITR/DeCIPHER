#include <stdio.h>

int main(){
    int x = 5;
    int *ptr = &x; // ptr points to x
    int b = *ptr; // dereference ptr to get the value of x
    return b; // return the value of x through b
}