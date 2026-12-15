#include <iostream>
using namespace std;

double a, b;

void P(double* x, double* y)
    {
        a = *x;
        *y = *x;
        a = *y;
    }

int main()
    {
        a = 1, b = 2;
        P(&a, &b);
        cout<<a<<" "<<b<<endl;
        a = 3, b = 4;
        P(&a, &b);
        cout<<a<<" "<<b<<endl;
        
        return 0;
    };
