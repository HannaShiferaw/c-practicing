#include <stdio.h>
#include <math.h>

double computeSine(double x)
{
    return sin(x);
}

int main(void)
{
    double x;
    double result;

    printf("Enter a number between 0 and 1 (not inclusive): ");
    if (scanf("%lf", &x) != 1) {
        printf("Error: please enter a number.\n");
        return 1;
    }
    if (x <= 0 || x >= 1) {
        printf("Error: value must be between 0 and 1.\n");
        return 1;
    }

    result = computeSine(x);
    printf("sin(%lf) = %lf\n", x, result);
    return 0;
}
