// Copy-and-swap: перекодирование идёт в копии, оригинал меняется только через swap.
#include <iostream>
#include <stdexcept>
#include <string>
#include <utility>

class Text {
    std::string bytes;

public:
    explicit Text(std::string bytes) : bytes(std::move(bytes)) {}

    void swap(Text& other) noexcept {
        using std::swap;
        swap(bytes, other.bytes);
    }

    void recode() {
        Text copy = *this;
        if (copy.bytes.empty())
            throw std::runtime_error("empty");
        for (char& c : copy.bytes)
            c = static_cast<char>(c + 1);
        swap(copy);
    }

    const std::string& get() const { return bytes; }
};

int main() {
    Text text{"ab"};
    text.recode();
    std::cout << text.get() << "\n";
}
