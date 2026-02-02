#include <stdio.h>

int main() {
    int sum = 0;
    int i, j, k;

    for (i = 0; i < 1000; i++) {
        for (j = 500; j > 0; j--) {
            for (k = 0; k < 300; k += 10) {
                sum = sum + (i + j + k);
            }
        }
    }
}