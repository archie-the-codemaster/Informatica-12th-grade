long long cmmnr(long long n)
{
    int f[10] = {0};

    if (n == 0)
        return 0;

    while (n > 0)
    {
        f[n % 10]++;
        n /= 10;
    }

    long long rezultat = 0;

    for (int i = 1; i <= 9; i++)
    {
        if (f[i] > 0)
        {
            rezultat = i;
            f[i]--;
            break;
        }
    }

    for (int i = 0; i <= 9; i++)
    {
        while (f[i] > 0)
        {
            rezultat = rezultat * 10 + i;
            f[i]--;
        }
    }

    return rezultat;
}