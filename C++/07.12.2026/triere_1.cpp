#include <iostream>
using namespace std;


bool pass_no_pass(float num)
    {
        if(num >= 8.50 )
        {
            return true;
        }
        else 
            return false;        
    };



int main()
    {
        float n;
        cout<<"Introdu media elevului: "; 
        cin>>n;
        if (pass_no_pass(n) == true)
            {
                cout<<"Elevul cu media "<<n<<" a fost promovat";
            }
        else 
            {
                cout<<"Elevul cu media "<<n<<" nu a fost promovat";
            };
    return 0;
    }