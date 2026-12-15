#include <iostream>

bool estePalindromRecursiv(const int v[], int st, int dr)
{
    // Cazul de bază: a rămas cel mult un element.
    if (st >= dr) {
        return true;
    }

    // Capetele trebuie să fie egale.
    if (v[st] != v[dr]) {
        return false;
    }

    // Continuăm cu secvența dintre capete.
    return estePalindromRecursiv(v, st + 1, dr - 1);
}

int main()
{
    constexpr int capacitate = 100;
    int v[capacitate];
    int n;
    std::cout << "Introduceți numărul de elemente (0-" << capacitate << "): ";
    if (!(std::cin >> n) || n < 0 || n > capacitate) {
        return 1;
    }

    for (int i = 0; i < n; ++i) {
        std::cout << "Introduceți elementul v[" << i << "]: ";
        if (!(std::cin >> v[i])) {
            return 1;
        }
    }

    int st;
    std::cout << "Introduceți indicele din stânga st (0.." << n << "): ";
    if (!(std::cin >> st) || st < 0 || st > n) {
        return 1;
    }

    int dr;
    std::cout << "Introduceți indicele din dreapta dr (" << st - 1 << ".." << n - 1 << "): ";
    if (!(std::cin >> dr) || dr < st - 1 || dr >= n) {
        return 1;
    }

    std::cout << std::boolalpha << estePalindromRecursiv(v, st, dr) << '\n';
}
