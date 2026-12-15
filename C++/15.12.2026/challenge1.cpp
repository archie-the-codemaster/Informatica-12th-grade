#include <iostream>

void analizeazaNumar(int n, int &sumaCifre, int &maxCifra, bool &estePrim)
{
    sumaCifre = 0;
    maxCifra = 0;

    // Parcurgem cifrele fără să modificăm numărul.
    for (int copie = n; copie > 0; copie /= 10) {
        const int cifra = copie % 10;
        sumaCifre += cifra;
        if (cifra > maxCifra) {
            maxCifra = cifra;
        }
    }

    estePrim = n > 1;
    // Verificăm divizorii până la rădăcina pătrată.
    for (int divizor = 2; estePrim && divizor <= n / divizor; ++divizor) {
        if (n % divizor == 0) {
            estePrim = false;
        }
    }
}

int main()
{
    int n;
    std::cout << "Introduceți numărul natural n (mai mare decât 1): ";
    if (!(std::cin >> n) || n <= 1) {
        return 1;
    }

    int sumaCifre;
    int maxCifra;
    bool estePrim;
    analizeazaNumar(n, sumaCifre, maxCifra, estePrim);

    std::cout << "Suma cifrelor: " << sumaCifre << '\n';
    std::cout << "Cifra maximă: " << maxCifra << '\n';
    std::cout << "Este prim: " << std::boolalpha << estePrim << '\n';
}
