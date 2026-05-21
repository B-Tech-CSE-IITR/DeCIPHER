#include <stdio.h>


int main(){
    long long x = 10000000000000000LL; // using LL to avoid default int immediate truncation
    long long y = 20LL;
    long long z = x + y;
    printf("Value of z: %lld\n", z);
    return 0;

    // Char
    char a = 'A';
    char b = 'B';
    char c = a + b;
    printf("Value of c: %c\n", c);

    // Short
    short s1 = 100;
    short s2 = 200;
    short s3 = s1 + s2;
    printf("Value of s3: %d\n", s3);

    // Unsigned int
    unsigned int u1 = 3000000000;
    unsigned int u2 = 1500000000;
    unsigned int u3 = u1 + u2;
    printf("Value of u3(expected overflow): %u\n", u3);
}