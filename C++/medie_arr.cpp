
#include <iostream>
#include <vector>

int main()
{
    int ctr_el_adm = 0;
    int ctr_el = 0;

    float med_adm = 0;
    float med_ex = 0;
    float med_gimn = 0;

    std::cout << "Introdu numarul de elevi: ";
    std::cin >> ctr_el;

    std::vector<float> arr(ctr_el);

    for (int i = 0; i < ctr_el; i++)
    {
        std::cout << "Introdu media examen a elevului: "
                  << i + 1 << std::endl;
        std::cin >> med_ex;

        std::cout << "Introdu media gimnaziu a elevului: "
                  << i + 1 << std::endl;
        std::cin >> med_gimn;

        med_adm = (med_gimn + med_ex) / 2;

        std::cout << "Media elevului este: "
                  << med_adm << std::endl;

        if (med_adm >= 8.5)
        {
            std::cout << "Elevul nr: " << i + 1
                      << " a fost admis" << std::endl;

            arr[ctr_el_adm] = med_adm;
            ctr_el_adm++;
        }
        else
        {
            std::cout << "Elevul nr: " << i + 1
                      << " a fost respins" << std::endl;
        }
    }

    std::cout << "\nNumarul elevilor admisi: "
              << ctr_el_adm << std::endl;

    std::cout << "Mediile elevilor admisi:\n";

    for (int i = 0; i < ctr_el_adm; i++)
    {
        std::cout << arr[i] << std::endl;
    }

    return 0;
}
