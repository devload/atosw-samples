// test-app/main.c — Test app for symcache end-to-end verification
// Every function name, file, and line number is known exactly.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// Line 8
int calculate_sum(int a, int b) {
    int result = a + b;        // line 9
    printf("sum=%d\n", result); // line 10
    return result;              // line 11
}

// Line 14
int calculate_product(int a, int b) {
    int result = a * b;           // line 15
    if (result < 0) {             // line 16
        printf("overflow!\n");    // line 17
        return -1;                // line 18
    }
    return result;                // line 20
}

// Line 23
static int fibonacci(int n) {
    if (n <= 0) return 0;         // line 24
    if (n == 1) return 1;         // line 25
    int a = 0, b = 1;            // line 26
    for (int i = 2; i <= n; i++) { // line 27
        int tmp = a + b;          // line 28
        a = b;                    // line 29
        b = tmp;                  // line 30
    }
    return b;                     // line 32
}

// Line 35
char* reverse_string(const char* str) {
    size_t len = strlen(str);              // line 36
    char* rev = (char*)malloc(len + 1);    // line 37
    for (size_t i = 0; i < len; i++) {     // line 38
        rev[i] = str[len - 1 - i];        // line 39
    }
    rev[len] = '\0';                       // line 41
    return rev;                            // line 42
}

// Line 45
void process_array(int* arr, int size) {
    for (int i = 0; i < size; i++) {  // line 46
        arr[i] = arr[i] * 2 + 1;     // line 47
    }
}

// Line 51
typedef struct {
    char name[64];
    int age;
    double score;
} Student;

// Line 57
Student create_student(const char* name, int age, double score) {
    Student s;                        // line 58
    strncpy(s.name, name, 63);       // line 59
    s.name[63] = '\0';              // line 60
    s.age = age;                     // line 61
    s.score = score;                 // line 62
    return s;                        // line 63
}

// Line 66
void print_student(const Student* s) {
    printf("Student: %s, age=%d, score=%.1f\n",  // line 67
           s->name, s->age, s->score);            // line 68
}

// Line 71
int binary_search(const int* arr, int size, int target) {
    int lo = 0, hi = size - 1;       // line 72
    while (lo <= hi) {               // line 73
        int mid = lo + (hi - lo) / 2; // line 74
        if (arr[mid] == target)       // line 75
            return mid;               // line 76
        else if (arr[mid] < target)   // line 77
            lo = mid + 1;             // line 78
        else                          // line 79
            hi = mid - 1;             // line 80
    }
    return -1;                        // line 82
}

// Line 85
int main(int argc, char* argv[]) {
    printf("=== SymCache Test App ===\n");  // line 86

    // Test calculate_sum
    int sum = calculate_sum(10, 20);        // line 89

    // Test calculate_product
    int prod = calculate_product(6, 7);     // line 92

    // Test fibonacci
    int fib = fibonacci(10);                // line 95
    printf("fib(10)=%d\n", fib);            // line 96

    // Test reverse_string
    char* rev = reverse_string("hello");    // line 99
    printf("reverse=%s\n", rev);            // line 100
    free(rev);                              // line 101

    // Test process_array
    int arr[] = {1, 2, 3, 4, 5};           // line 104
    process_array(arr, 5);                  // line 105

    // Test create_student & print_student
    Student s = create_student("Kim", 25, 95.5);  // line 108
    print_student(&s);                             // line 109

    // Test binary_search
    int sorted[] = {1, 3, 5, 7, 9, 11, 13}; // line 112
    int idx = binary_search(sorted, 7, 9);   // line 113
    printf("found 9 at index %d\n", idx);    // line 114

    return 0;                                // line 116
}
