#pragma once
#include <array>
#include <cstddef>
#include <cstdint>

using Word = std::uint32_t;
using Byte = std::uint8_t;
using Table = std::array<Word, 256>;
constexpr Word ieee = 0xedb88320u;
constexpr Word complement = 0xffffffffu;
extern "C" const Word* prepare_crc(Table& storage, Word polynomial);
extern "C" Word update_crc(Word state, const Byte* data, std::size_t n,
                           const Word* table);

