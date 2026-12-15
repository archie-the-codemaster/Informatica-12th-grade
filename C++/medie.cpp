#include <iostream>

int main()
    {
        // Media admitere Aristotel
        float med_ex = 0, med_gimn = 0, med_adm = 0;
            std::cout<<"Introdu media examen național gimnaziu (Zecimală): ";
            std::cin>>med_ex;
            std::cout<<"Introdu media gimnazială: ";
            std::cin>>med_gimn;
        med_adm = (med_gimn + med_ex)/2;
        if(med_adm > 8.5)
            {
                std::cout<<"Media ta este:"<<med_adm<<std::endl;
                std::cout<<"Felicitări, ești admis! "<<std::endl;
            }
        else 
            {
                std::cout<<"Media ta este:"<<med_adm<<std::endl;
                std::cout<<"Din păcate nu ai fost admis... "<<std::endl;
            }
        exit(0);
    };
