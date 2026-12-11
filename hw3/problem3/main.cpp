// В operator= временная копия или перемещённый объект обменивается
// с текущим (copy-and-swap и move-and-swap). move a a сохраняет текст.
#include <algorithm>
#include <iostream>
#include <limits>
#include <map>
#include <sstream>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

class Draft {
private:
  char* data = nullptr;
  std::size_t size = 0;
  std::size_t capacity = 0;

  void Swap(Draft& other) noexcept {
    std::swap(data, other.data);
    std::swap(size, other.size);
    std::swap(capacity, other.capacity);
  }

public:
  Draft() = default;
  ~Draft() {
    delete[] data;
  }

  Draft(const Draft& other) : size(other.size), capacity(other.size) {
    if (size > 0) {
      data = new char[capacity];
      std::copy_n(other.data, size, data);
    }
  }

  Draft& operator=(const Draft& other) {
    Draft temp(other);
    Swap(temp);
    return *this;
  }

  Draft(Draft&& other) noexcept {
    Swap(other);
  }

  Draft& operator=(Draft&& other) noexcept {
    Draft temp(std::move(other));
    Swap(temp);
    return *this;
  }

  void append(const std::string& text) {
    if (text.empty()) {
      return;
    }
    const auto limit = std::numeric_limits<std::size_t>::max();
    if (text.size() > limit - size) {
      throw std::length_error("draft too large");
    }
    std::size_t required = size + text.size();
    if (required > capacity) {
      std::size_t next = required;
      if (capacity <= limit / 2) {
        next = std::max(required, capacity * 2);
      }
      char* buffer = new char[next];
      if (size > 0) {
        std::copy_n(data, size, buffer);
      }
      delete[] data;
      data = buffer;
      capacity = next;
    }
    std::copy(text.begin(), text.end(), data + size);
    size = required;
  }

  void clear() {
    size = 0;
  }

  friend std::ostream& operator<<(std::ostream& out, const Draft& draft) {
    if (draft.size == 0) {
      return out << "(empty)";
    }
    return out.write(draft.data, draft.size);
  }
};

int main() {
  std::map<std::string, Draft> drafts;
  std::string input;
  while (std::getline(std::cin, input)) {
    std::istringstream in(input);
    std::vector<std::string> args;
    std::string word;
    while (in >> word) {
      args.push_back(word);
    }
    if (args.size() == 1 && args[0] == "quit") {
      break;
    }
    if (args.size() == 2 && args[0] == "new") {
      drafts[args[1]].clear();
    } else if (args.size() < 2 || !drafts.contains(args[1])) {
      std::cout << "error\n";
    } else {
      Draft& dst = drafts.at(args[1]);
      if (args.size() == 2 && args[0] == "show") {
        std::cout << dst << '\n';
      } else if (args.size() == 3 && args[0] == "append") {
        dst.append(args[2]);
      } else if (args.size() == 3 && args[0] == "copy" && drafts.contains(args[2])) {
        dst = drafts.at(args[2]);
      } else if (args.size() == 3 && args[0] == "move" && drafts.contains(args[2])) {
        dst = std::move(drafts.at(args[2]));
      } else {
        std::cout << "error\n";
      }
    }
  }
  return 0;
}
