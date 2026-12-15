#include "iostream"
using namespace std;

bool check_pt(int bp_sys, int bp_dias, int hr, float bv)
    {
        if (((bp_sys >= 140 and bp_dias >= 90) or (bp_sys < 90 and bp_dias < 60)) and (hr < 80 or hr > 120) and bv <= 4.5 )
            return true;
        else
            return false;
    }

int main()
    {
        int bp_sys, bp_dias, hr;
        cin >> bp_sys;
        cin>>bp_dias;
        cin>>hr;

        float bv;
        cin>>bv;

        if (check_pt(bp_sys,bp_dias,hr,bv) == true)
            cout<<"Pacientul este admis la terapie intensiva"<<endl;
        else
            cout<<"Pacientul este admis la primiri urgente"<<endl;
    return 0; 
    }