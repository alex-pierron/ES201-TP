#include <stdio.h>

int main() {
    // Déclaration et initialisation des variables
    int k = 2; // Exemple : k = 2
    int i = 10, j = 5;
    int g = 8, h = 3;
    int f; // Résultat

    // Structure switch
    switch (k) {
        case 0:
            f = i + j;  // k = 0
            break;
        case 1:
            f = g + h;  // k = 1
            break;
        case 2:
            f = g - h;  // k = 2
            break;
        case 3:
            f = i - j;  // k = 3
            break;
    }

    return 0;
}
