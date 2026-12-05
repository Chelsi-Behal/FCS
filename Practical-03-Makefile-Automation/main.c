#include <stdio.h>
#include "calc.h"

int main(void)
{
    int x = 12, y = 4;
    printf("Numbers: %d and %d\n", x, y);
    printf("Sum        = %d\n", add(x, y));
    printf("Difference = %d\n", sub(x, y));
    printf("Product    = %d\n", mul(x, y));
    return 0;
}
