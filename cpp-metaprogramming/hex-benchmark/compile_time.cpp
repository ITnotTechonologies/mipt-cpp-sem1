#include <array>

constexpr int digit(unsigned b) {
    if (b >= 48 && b <= 57) return b - 48;
    if (b >= 65 && b <= 70) return b - 65 + 10;
    if (b >= 97 && b <= 102) return b - 97 + 10;
    return -1;
}

constexpr auto make_table() {
    std::array<int, 128> t{};
    for (unsigned i = 0; i < t.size(); ++i)
        t[i] = digit(i);
    return t;
}

constexpr auto table = make_table();
static_assert(table[70] == 15 && table[71] == -1);

static inline int decode(unsigned b) {
    return b < table.size() ? table[b] : -1;
}

#include "benchmark_common.hpp"

