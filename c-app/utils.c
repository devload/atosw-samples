// test-app/utils.c — Additional source file for multi-file test
#include <stdio.h>
#include <math.h>

// Line 5
double distance_2d(double x1, double y1, double x2, double y2) {
    double dx = x2 - x1;    // line 6
    double dy = y2 - y1;    // line 7
    return sqrt(dx*dx + dy*dy);  // line 8
}

// Line 11
int gcd(int a, int b) {
    while (b != 0) {        // line 12
        int t = b;          // line 13
        b = a % b;          // line 14
        a = t;              // line 15
    }
    return a;               // line 17
}

// Line 20
long factorial(int n) {
    if (n <= 1) return 1;   // line 21
    long result = 1;        // line 22
    for (int i = 2; i <= n; i++) {  // line 23
        result *= i;        // line 24
    }
    return result;          // line 26
}

// Line 29
int is_prime(int n) {
    if (n < 2) return 0;          // line 30
    if (n < 4) return 1;          // line 31
    if (n % 2 == 0) return 0;     // line 32
    for (int i = 3; i * i <= n; i += 2) {  // line 33
        if (n % i == 0) return 0; // line 34
    }
    return 1;                     // line 36
}

// Line 39
void bubble_sort(int* arr, int n) {
    for (int i = 0; i < n - 1; i++) {     // line 40
        for (int j = 0; j < n-i-1; j++) { // line 41
            if (arr[j] > arr[j+1]) {      // line 42
                int tmp = arr[j];         // line 43
                arr[j] = arr[j+1];        // line 44
                arr[j+1] = tmp;           // line 45
            }
        }
    }
}
