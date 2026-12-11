// Copy-and-swap не в operator=: правка списка на копии.
#include <iostream>
#include <string>
#include <utility>
#include <vector>

class Notes {
    std::vector<std::string> lines;

public:
    void swap(Notes& other) noexcept {
        using std::swap;
        swap(lines, other.lines);
    }

    void add(std::string line) {
        Notes copy = *this;
        copy.lines.push_back(std::move(line));
        swap(copy);
    }

    void print() const {
        for (const std::string& line : lines)
            std::cout << line << "\n";
    }
};

int main() {
    Notes notes;
    notes.add("first");
    notes.add("second");
    notes.print();
}
