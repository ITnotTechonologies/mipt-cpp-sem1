// C++20. g++ -std=c++20 -Wall -Wextra -pedantic examples.cpp -o examples
// Ввод: один символ в ASCII-совместимой кодировке. Вывод: цифра или -1.
#include <array>
#include <concepts>
#include <iostream>
#include <type_traits>

// Числовые коды символов протокола ASCII.
constexpr int digit(unsigned b) {
    if (b >= 48 && b <= 57) return b - 48;
    if (b >= 65 && b <= 70) return b - 65 + 10;
    if (b >= 97 && b <= 102) return b - 97 + 10;
    return -1;
}

template<unsigned N> struct Pow2 {
    static constexpr unsigned value =
        2 * Pow2<N - 1>::value;
};

template<> struct Pow2<0> {
    static constexpr unsigned value = 1;
};
static_assert(Pow2<7>::value == 128);

enum class Wire : unsigned char { F = 70 };
using Raw = std::underlying_type_t<Wire>;
static_assert(std::is_same_v<Raw, unsigned char>);

constexpr int known = digit(70);
static_assert(digit(71) == -1);

int read_digit(unsigned from_input) {
    return digit(from_input);
}

constexpr auto make_table() {
    std::array<int, 128> t{};
    for (unsigned i = 0; i < t.size(); ++i)
        t[i] = digit(i);
    return t;
}
constexpr auto table = make_table();

static_assert(table[70] == 15 && table[71] == -1);

int lookup(unsigned b) {
    return b < table.size() ? table[b] : -1;
}

consteval int literal_digit(unsigned b) {
    int d = digit(b);
    if (d < 0) throw "invalid hex digit";
    return d;
}
int default_digit = literal_digit(70);

constinit unsigned errors = 0;

void report_error() {
    ++errors;
}

template<class T> constexpr auto raw(T x) {
    if constexpr (std::is_enum_v<T>)
        return static_cast<
            std::underlying_type_t<T>>(x);
    else
        return x;
}
static_assert(raw(Wire::F) == 70);

template<class T>
concept WireCode = std::same_as<T, unsigned char> ||
                   std::same_as<T, Wire>;

template<WireCode T> int decode(T x) {
    return lookup(raw(x));
}

// Каждая проверка включается отдельно: например, -DBAD_TYPE.
#ifdef BAD_DIGIT
int bad_digit = literal_digit(71);
#endif
#ifdef BAD_TYPE
int bad_type = decode(3.14);
#endif
#ifdef BAD_INPUT
int from_input(unsigned b) { return literal_digit(b); }
#endif
#ifdef BAD_INIT
constinit int late = std::cin.get();
#endif

int main() {
    for (unsigned i = 0; i <= 256; ++i)
        if (digit(i) != lookup(i)) return 2;
    if (decode(Wire::F) != default_digit) return 3;
    char c;
    if (!std::cin.get(c)) return 0;
    int d = decode(static_cast<unsigned char>(c));
    if (d < 0) report_error();
    std::cout << d << '\n';
}

