int baza(long long n, int b)
{
    do
    {
        if (n % 10 >= b)
            return 0;

        n /= 10;

    } while (n > 0);

    return 1;
}