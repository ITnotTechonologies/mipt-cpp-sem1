#include "crc.hpp"

constexpr Table make_table(Word polynomial) {
    Table table{};
    for (Word i = 0; i < table.size(); ++i) {
        Word v = i;
        for (int bit = 0; bit < 8; ++bit)
            v = (v >> 1) ^ ((0u - (v & 1u)) & polynomial);
        table[i] = v;
    }
    return table;
}
constexpr Table lookup = make_table(ieee);
static_assert(lookup[0] == 0 && lookup[1] == 0x77073096u);
static_assert(lookup[128] == ieee && lookup[255] == 0x2d02ef8du);

extern "C" const Word* prepare_crc(Table&, Word) { return lookup.data(); }

extern "C" Word update_crc(Word crc, const Byte* data, std::size_t n,
                           const Word* table) {
    for (std::size_t i = 0; i < n; ++i)
        crc = (crc >> 8) ^ table[(crc ^ data[i]) & 255u];
    return crc;
}

