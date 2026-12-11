// Copy-and-swap: новый буфер заполняется в копии, затем указатели меняются местами.
#include <algorithm>
#include <cstddef>
#include <iostream>
#include <utility>

class IntBuf {
    int* data;
    std::size_t n;

public:
    explicit IntBuf(std::size_t n) : data(new int[n]{}), n(n) {}

    IntBuf(const IntBuf& other) : data(new int[other.n]), n(other.n) {
        std::copy(other.data, other.data + n, data);
    }

    ~IntBuf() { delete[] data; }

    IntBuf& operator=(const IntBuf&) = delete;

    void swap(IntBuf& other) noexcept {
        std::swap(data, other.data);
        std::swap(n, other.n);
    }

    void grow(std::size_t extra) {
        IntBuf copy(n + extra);
        std::copy(data, data + n, copy.data);
        swap(copy);
    }

    std::size_t size() const { return n; }
};

int main() {
    IntBuf buf(2);
    buf.grow(3);
    std::cout << buf.size() << "\n";
}
