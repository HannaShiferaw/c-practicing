#include <stdio.h>

int main(void)
{
    int a, b, sum;

    printf("enter two numbers: ");
    if (scanf("%d %d", &a, &b) != 2) {
        printf("please enter two whole numbers\n");
        return 1;
    }

    printf("the numbers you entered are %d and %d\n", a, b);
    sum = a + b;
    printf("the sum of %d and %d is %d\n", a, b, sum);
    return 0;
}
