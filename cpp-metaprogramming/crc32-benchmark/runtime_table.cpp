#include "crc.hpp"

extern "C" const Word* prepare_crc(Table& storage, Word polynomial) {
    for (Word i = 0; i < storage.size(); ++i) {
        Word v = i;
        for (int bit = 0; bit < 8; ++bit)
            v = (v >> 1) ^ ((0u - (v & 1u)) & polynomial);
        storage[i] = v;
    }
    return storage.data();
}

extern "C" Word update_crc(Word crc, const Byte* data, std::size_t n,
                           const Word* table) {
    for (std::size_t i = 0; i < n; ++i)
        crc = (crc >> 8) ^ table[(crc ^ data[i]) & 255u];
    return crc;
}

