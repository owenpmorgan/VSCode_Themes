/**
 * Theme preview: C
 * @brief Exercises common C token scopes.
 */
#include <stdio.h>
#include <stdint.h>
#include "local.h"

#define BUF_SIZE 64U
#define SQUARE(x) ((x) * (x))

typedef struct {
    uint8_t  id;
    float    value;
    const char *name;
} sensor_t;

enum mode { MODE_OFF = 0, MODE_ON = 1 };

static volatile int g_ticks = 0;

/* Block comment. TODO: something */
int sum(const int *arr, size_t n)
{
    int total = 0;
    for (size_t i = 0; i < n; ++i) {
        total += arr[i];
    }
    return total;
}

int main(void)
{
    sensor_t s = { .id = 0x1F, .value = 3.14f, .name = "temp" };
    sensor_t *p = &s;
    int nums[] = { 1, 2, 3, 0b1010 };

    if (p->value > 2.0 && g_ticks == 0) {
        printf("Sensor %s: %.2f\n", p->name, p->value);
    } else {
        return -1;
    }

    printf("sum=%d sq=%d\n", sum(nums, sizeof nums / sizeof *nums), SQUARE(4));
    return 0;
}
