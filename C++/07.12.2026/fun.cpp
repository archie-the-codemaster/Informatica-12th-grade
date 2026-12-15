#include <iostream>
using namespace std;
int SumaCifrelor(int num)
    {
        int suma = 0;
    while (num > 0)
        {
        suma += num % 10;
        num /= 10;
        };
        return suma;
    };

bool SolutiaPosibila(int num, int k)
    {
        if (SumaCifrelor(num) % k == 0)
            return true;
        else
            return false;
    };

void PrelucrareSolutie(int num)
    {
        cout << num << " ";
    }

int main()
    {
        int n,k;
        cout<< "n = "; cin>>n;
        cout<< "k = "; cin>>k;
        cout << "Numerele care respecta proprietatea sunt: ";
            for (int i = 1; i <=n; i++)
                {
                    if (SolutiaPosibila(i, k))
                        PrelucrareSolutie(i);
                };
        cout << endl;
        return 0;
    };