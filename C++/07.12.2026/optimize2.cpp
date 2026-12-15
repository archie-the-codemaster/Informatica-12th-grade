#include <iostream>
#include <cmath>
using namespace std;

const int nmax = 30;

struct Punct {
    double x, y;
};

typedef int Indice;

Punct P[nmax + 1];
Indice j, m, n;
double dmax;
Punct PA, PB;

double Distanta(Punct A, Punct B) {
    return sqrt(pow(A.x - B.x, 2) + pow(A.y - B.y, 2));
}

bool SolutiePosibila(Indice j, Indice m) {
    return j != m;
}

void PrelucrareaSolutiei(Punct A, Punct B) {
    double dist = Distanta(A, B);
    if (dist > dmax) {
        PA = A;
        PB = B;
        dmax = dist;
    }
}

int main() {
    cout << "Dati n=";
    cin >> n;

    cout << "Dati coordonatele x, y ale punctelor" << endl;
    for (j = 1; j <= n; j++) {
        cout << "P[" << j << "]=";
        cin >> P[j].x >> P[j].y;
    }

    dmax = 0;
    for (j = 1; j < n; j++) {
        for (m = j + 1; m <= n; m++) {
            if (SolutiePosibila(j, m)) {
                PrelucrareaSolutiei(P[j], P[m]);
            }
        }
    }

    cout << "Solutia: PA=(" << PA.x << ", " << PA.y << ")" << endl;
    cout << "         PB=(" << PB.x << ", " << PB.y << ")" << endl;

    return 0;
}
