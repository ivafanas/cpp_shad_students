#include "cube.h"

#include <cstdio>
#include <cstdlib>

static int convert_to_int(const char *s) {
    return std::atoi(s);
}

int cube(const char *s) {
    const int n = convert_to_int(s);
    return n * n * n;
}
