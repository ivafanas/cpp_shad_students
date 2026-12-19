#include "cube.h"

#include "convert.h"

#include <cstdio>
#include <cstdlib>

int cube(const char *s) {
    const int n = convert_to_int(s);
    return n * n * n;
}
