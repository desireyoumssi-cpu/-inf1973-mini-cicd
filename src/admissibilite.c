#include "admissibilite.h"

int est_admissible(int age, int score)
{
    if (age >= 18 && score >= 50 && score <= 100)
    {
        return 1;
    }

    return 0;
}
