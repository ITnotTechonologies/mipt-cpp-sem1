#include "crc.hpp"

extern "C" const Word* prepare_crc(Table&, Word) { return nullptr; }

extern "C" Word update_crc(Word crc, const Byte* data, std::size_t n, const Word*) {
    for (std::size_t i = 0; i < n; ++i) {
        crc ^= data[i];
        for (int bit = 0; bit < 8; ++bit)
            crc = (crc >> 1) ^ ((0u - (crc & 1u)) & ieee);
    }
    return crc;
}

