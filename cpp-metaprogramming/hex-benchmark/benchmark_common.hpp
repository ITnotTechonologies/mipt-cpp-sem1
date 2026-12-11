#pragma once
#include <algorithm>
#include <charconv>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string_view>
#include <vector>

using Byte = std::uint8_t;
using Count = std::uint64_t;
constexpr unsigned buffer_limit = 1u << 20;

// A named block kernel makes the optimized loop easy to disassemble.
// Each byte contributes 0..16. Both block sums fit in 32 bits.
extern "C" [[gnu::noinline]] unsigned decode_block(const Byte* p, unsigned n) {
    unsigned sum = 0;
    for (unsigned i = 0; i < n; ++i) sum += decode(p[i]) + 1;
    return sum;
}

extern "C" [[gnu::noinline]] unsigned control_block(const Byte* p, unsigned n) {
    unsigned sum = 0;
    for (unsigned i = 0; i < n; ++i) sum += p[i];
    return sum;
}

Count number(std::string_view s, Count limit) {
    Count n{};
    auto [end, error] = std::from_chars(s.data(), s.data() + s.size(), n);
    if (error != std::errc{} || end != s.data() + s.size() || !n || n > limit)
        throw std::invalid_argument("invalid positive integer");
    return n;
}

std::vector<Byte> make_input(unsigned length, std::string_view dist,
                             std::uint32_t seed) {
    if (dist != "valid" && dist != "uniform" && dist != "invalid")
        throw std::invalid_argument("unknown distribution");
    auto next = [&seed]() {
        seed ^= seed << 13;
        seed ^= seed >> 17;
        seed ^= seed << 5;
        return seed;
    };
    auto is_hex = [](unsigned b) {
        return (b >= 48 && b <= 57) || (b >= 65 && b <= 70) ||
               (b >= 97 && b <= 102);
    };
    std::vector<Byte> data(length);
    for (Byte& b : data) {
        if (dist == "uniform") {
            b = next() >> 24;
        } else {
            const bool majority = next() % 10 != 0;
            const bool want_hex = majority == (dist == "valid");
            do { b = next() >> 24; } while (is_hex(b) != want_hex);
        }
    }
    return data;
}

template<auto Kernel>
Count process(const std::vector<Byte>& data, Count n, Count batches) {
    Count sum = 0;
    for (Count pass = 0; pass < batches; ++pass) {
        Count remaining = n;
        while (remaining) {
            unsigned k = std::min<Count>(data.size(), remaining);
            // Compiler barrier once per block. No instruction per byte.
            asm volatile("" : : "r"(data.data()) : "memory");
            sum += Kernel(data.data(), k);
            remaining -= k;
        }
    }
    return sum;
}

int main(int argc, char** argv) try {
    if (argc == 2 && std::string_view(argv[1]) == "check") {
        for (unsigned i = 0; i < 256; ++i) std::cout << decode(i) << '\n';
        return 0;
    }
    if (argc != 6) throw std::invalid_argument("use check or MODE N DIST SEED BATCHES");
    const std::string_view mode = argv[1];
    Count n = number(argv[2], 1000000000);
    auto seed = static_cast<std::uint32_t>(number(argv[4], UINT32_MAX));
    Count batches = number(argv[5], 1000000000000ULL / n);
    const auto data = make_input(std::min<Count>(n, buffer_limit), argv[3], seed);
    if (mode == "input") {
        std::cout.write(reinterpret_cast<const char*>(data.data()), data.size());
        return 0;
    }
    if (mode != "run" && mode != "control") throw std::invalid_argument("unknown mode");
    const auto kernel = mode == "run" ? process<decode_block> : process<control_block>;
    const Count warm = kernel(data, data.size(), 1);
    using Clock = std::chrono::steady_clock;
    const auto start = Clock::now();
    const Count sum = kernel(data, n, batches);
    const auto stop = Clock::now();
    auto ns = std::chrono::duration_cast<std::chrono::nanoseconds>(stop - start).count();
    std::cout << ns << ',' << n*batches << ',' << sum << ',' << warm << '\n';
} catch (const std::exception& e) {
    std::cerr << e.what() << '\n';
    return 1;
}
