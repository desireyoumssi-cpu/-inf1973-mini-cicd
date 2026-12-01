#include "unity.h"
#include "admissibilite.h"

void setUp(void) {}
void tearDown(void) {}

/* T1 : toutes les conditions sont vraies. */
void test_toutes_conditions_vraies(void)
{
    TEST_ASSERT_EQUAL_INT(1, est_admissible(20, 75));
}

/* T2 : seul le critere d'age est faux. */
void test_age_inferieur_a_18(void)
{
    TEST_ASSERT_EQUAL_INT(0, est_admissible(17, 75));
}

/* T3 : le score est inferieur au minimum. */
void test_score_inferieur_a_50(void)
{
    TEST_ASSERT_EQUAL_INT(0, est_admissible(20, 40));
}

/* T4 : le score depasse le maximum. */
void test_score_superieur_a_100(void)
{
    TEST_ASSERT_EQUAL_INT(0, est_admissible(20, 110));
}

void test_age_exactement_18(void)
{
    TEST_ASSERT_EQUAL_INT(1, est_admissible(18, 75));
}

int main(void)
{
    UNITY_BEGIN();
    RUN_TEST(test_toutes_conditions_vraies);
    RUN_TEST(test_age_inferieur_a_18);
    RUN_TEST(test_score_inferieur_a_50);
    RUN_TEST(test_score_superieur_a_100);
    RUN_TEST(test_age_exactement_18);
    return UNITY_END();
}
