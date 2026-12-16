#include <stdio.h>

int main(void)
{
    double fahrenheit, celsius;

    printf("enter the temperature in fahrenheit: ");
    if (scanf("%lf", &fahrenheit) != 1) {
        printf("please enter a number\n");
        return 1;
    }

    celsius = (fahrenheit - 32) / 1.8;
    printf("the temperature in celsius is %.2f\n", celsius);
    return 0;
}
