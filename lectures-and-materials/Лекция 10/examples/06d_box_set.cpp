// Copy-and-swap: новое значение записывается в копию, затем указатели меняются местами.
#include <iostream>
#include <utility>

class Box {
    int* value;

public:
    explicit Box(int v) : value(new int(v)) {}

    Box(const Box& other) : value(new int(*other.value)) {}

    ~Box() { delete value; }

    Box& operator=(const Box&) = delete;

    void swap(Box& other) noexcept {
        std::swap(value, other.value);
    }

    void set(int v) {
        Box copy = *this;
        *copy.value = v;
        swap(copy);
    }

    int get() const { return *value; }
};

int main() {
    Box box(1);
    box.set(7);
    std::cout << box.get() << "\n";
}
