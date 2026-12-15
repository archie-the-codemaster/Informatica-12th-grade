#include <iostream>
using namespace std;

typedef int Natural;

Natural SumaCifrelor(Natural i) {
    Natural suma = 0;
    do {
        suma += i % 10;
        i /= 10;
    } while (i != 0);
    return suma;
}

bool SolutiePosibila(Natural i, Natural m) {
    return SumaCifrelor(i) == m;
}

void PrelucrareaSolutiei(Natural i, Natural &K) {
    cout << "i=" << i << endl;
    K++;
}

int main() {
    Natural i, K, m, n;

    cout << "Dati n=";
    cin >> n;
    cout << "Dati m=";
    cin >> m;

    K = 0;
    for (i = 0; i <= n; i++) {
        if (SolutiePosibila(i, m)) {
            PrelucrareaSolutiei(i, K);
        }
    }

    cout << "K=" << K << endl;
    return 0;
}
