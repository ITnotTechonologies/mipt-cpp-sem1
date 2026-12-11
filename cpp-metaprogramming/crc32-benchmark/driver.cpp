#include "crc.hpp"
#include <algorithm>
#include <charconv>
#include <chrono>
#include <iostream>
#include <stdexcept>
#include <string>
#include <string_view>
#include <vector>

using Count = std::uint64_t;
using Buffer = std::vector<Byte>;
constexpr Count capacity = 1u << 20;
using Clock = std::chrono::steady_clock;

Count number(std::string_view s, Count limit, int base = 10) {
    Count n{};
    auto [p, ec] = std::from_chars(s.data(), s.data() + s.size(), n, base);
    if (ec != std::errc{} || p != s.data() + s.size() || n > limit)
        throw std::invalid_argument("invalid integer");
    return n;
}

Buffer input(Count n, std::string_view dist, Word seed) {
    if (!seed || (dist != "uniform" && dist != "zero" && dist != "repeat"))
        throw std::invalid_argument("invalid seed or distribution");
    auto next = [&seed] {
        seed ^= seed << 13;
        seed ^= seed >> 17;
        seed ^= seed << 5;
        return seed;
    };
    Buffer buf(std::min(n, capacity));
    std::array<Byte,16> pattern;
    for (auto& b : pattern) b = next() >> 24;
    for (std::size_t i = 0; i < buf.size(); ++i) {
        if (dist == "repeat") buf[i] = pattern[i % pattern.size()];
        else if (dist == "zero" && next() % 10 != 0) buf[i] = 0;
        else buf[i] = next() >> 24;
    }
    return buf;
}

// Keep unfinalized state across chunks; finalize once for the whole message.
Word message(const Buffer& buf, Count n, const Word* table) {
    Word crc = complement;
    while (n) {
        auto k = std::min<Count>(buf.size(), n);
        crc = update_crc(crc, buf.data(), k, table);
        n -= k;
    }
    return crc ^ complement;
}

int main(int argc, char** argv) try {
    Table storage;  // Runtime preparation overwrites every element.
    if (argc == 3 && std::string_view(argv[1]) == "check") {
        const Count chunk = number(argv[2], 1000000000);
        if (!chunk) throw std::invalid_argument("chunk must be positive");
        const auto* table = prepare_crc(storage, ieee);
        std::string line;
        while (std::getline(std::cin,line)) {
            if (line.size()%2) throw std::invalid_argument("odd hex length");
            Buffer data;
            for (std::size_t i = 0; i < line.size(); i+=2)
                data.push_back(number(std::string_view(line).substr(i,2),255,16));
            Word state = complement;
            for (std::size_t pos=0; pos<data.size();) {
                auto k = std::min<Count>(chunk, data.size()-pos);
                state=update_crc(state,data.data()+pos,k,table);
                pos+=k;
            }
            std::cout << (state ^ complement) << '\n';
        }
        return 0;
    }
    if (argc != 7) throw std::invalid_argument("MODE N DIST SEED BATCHES POLY_HEX");
    std::string_view mode = argv[1];
    Count n = number(argv[2],1000000000);
    Word seed = number(argv[4],UINT32_MAX);
    Count batches = number(argv[5],1000000000000ULL/std::max<Count>(1,n));
    Word poly = number(argv[6],UINT32_MAX,16);
    if (!batches || poly!=ieee) throw std::invalid_argument("requires positive batches and IEEE polynomial");
    auto buf = input(n,argv[3],seed);
    if (mode=="input") {
        std::cout.write(reinterpret_cast<const char*>(buf.data()),buf.size());
        return 0;
    }
    const auto* prepared = prepare_crc(storage,poly);
    Word warm = message(buf,buf.size(),prepared);
    Count sum=0;
    auto start=Clock::now();
    if (mode=="steady") {
        for (Count i=0;i<batches;++i) sum+=message(buf,n,prepared);
    } else if (mode=="total") {
        for (Count i=0;i<batches;++i)
            sum+=message(buf,n,prepare_crc(storage,poly));
    } else if (mode=="init") {
        for (Count i=0;i<batches;++i) prepare_crc(storage,poly);
    } else throw std::invalid_argument("unknown mode");
    auto end=Clock::now();
    std::cout << std::chrono::duration_cast<std::chrono::nanoseconds>(end-start).count()
              << ',' << batches << ',' << sum << ',' << warm << '\n';
} catch (const std::exception& e) {
    std::cerr << e.what() << '\n';
    return 1;
}

