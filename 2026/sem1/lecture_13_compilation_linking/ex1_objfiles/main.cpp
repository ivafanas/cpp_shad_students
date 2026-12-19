#include "cube.h"

#include <cstdio>
#include <cstdlib>

void print_help(const char *program) {
    std::printf("USAGE: %s <number>\n", program);
}

int convert_to_int(const char *s) {
    return std::atoi(s);
}

int sqr(const char *s) {
    const int n = convert_to_int(s);
    return n * n;
}

int main(int argc, char** argv) {
    if (argc != 2) {
        print_help(argv[0]);
        return 1;
    }
    std::printf("n**2 = %d\n", sqr(argv[1]));
    std::printf("n**3 = %d\n", cube(argv[1]));
    return 0;
}
