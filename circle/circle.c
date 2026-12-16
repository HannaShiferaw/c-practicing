#include <stdio.h>

#define PI 3.14159

int main(void)
{
    double radius = 0.0, area = 0.0;

    printf("enter radius of the circle: ");
    if (scanf("%lf", &radius) != 1 || radius < 0) {
        printf("please enter a radius that is 0 or more\n");
        return 1;
    }

    area = PI * radius * radius;
    printf("the area of the circle with %lf radius is %lf\n", radius, area);
    return 0;
}
