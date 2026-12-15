#include <iostream>

int NumarCifreImpare(long long n)
{
    // Cazul de bază: nu mai sunt cifre de parcurs.
    if (n == 0) {
        return 0;
    }

    const int ultimaCifra = n % 10;
    const int contributie = ultimaCifra % 2;
    // Pasul recursiv: adunăm contribuția și continuăm fără ultima cifră.
    return contributie + NumarCifreImpare(n / 10);
}

int main()
{
    long long n;
    std::cout << "Introduceți numărul natural n (poate fi și 0): ";
    if (!(std::cin >> n) || n < 0) {
        return 1;
    }

    std::cout << NumarCifreImpare(n) << '\n';
}
