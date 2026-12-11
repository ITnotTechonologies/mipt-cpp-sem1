// PairValue требует вывод в поток и сравнение на равенство.
// Pair<std::vector<int>, int> не подходит: у vector нет operator<<.
// Метод HasFirst проверяет ключ при поиске записи.
#include <concepts>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>

template <typename T>
concept PairValue = requires(std::ostream& out, const T& a, const T& b) {
  { out << a } -> std::same_as<std::ostream&>;
  { a == b } -> std::convertible_to<bool>;
};

template <PairValue T1, PairValue T2>
class Pair {
public:
  T1 first;
  T2 second;

  Pair(const T1& val_first, const T2& val_second)
      : first(val_first), second(val_second) {}

  bool operator==(const Pair& other) const {
    return (this->first == other.first && this->second == other.second);
  }

  bool HasFirst(const T1& key) const {
    return first == key;
  }

  friend std::ostream& operator<<(std::ostream& out, const Pair& p) {
    return out << '(' << p.first << ", " << p.second << ')';
  }

  Pair(const Pair& P) = default;
  ~Pair() = default;
};

template <typename T>
class Journal {
private:
  std::vector<T> data;

public:
  Journal() = default;
  ~Journal() = default;
  Journal(const Journal &other) = default;

  void List() const {
    if (data.empty()) {
      std::cout << "(empty)";
    }
    for (std::size_t i = 0; i < data.size(); ++i) {
      if (i > 0) {
        std::cout << ' ';
      }
      std::cout << data[i];
    }
    std::cout << '\n';
  }

  void Add(const T& val) {
    data.push_back(val);
  }

  void Find(const std::string& name) const {
    for (const auto& p : data) {
      if (p.HasFirst(name)) {
        std::cout << p << '\n';
        return;
      }
    }
    std::cout << "error\n";
  }

  void Equal(int i, int j) const {
    if (i < 0 || j < 0 || static_cast<std::size_t>(i) >= data.size() ||
        static_cast<std::size_t>(j) >= data.size()) {
      std::cout << "error\n";
    } else {
      std::cout << (data[i] == data[j] ? "equal" : "not equal") << '\n';
    }
  }
};

bool ReadInt(const std::string& word, int& value) {
  std::istringstream in(word);
  return (in >> value) && in.eof();
}

int main() {
  Journal<Pair<std::string, int>> room;
  Journal<Pair<int, std::string>> course;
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
    int i, j;
    if (args.size() == 4 && args[0] == "put" && args[1] == "room" && ReadInt(args[3], i)) {
      room.Add({args[2], i});
    } else if (args.size() == 4 && args[0] == "put" && args[1] == "course" && ReadInt(args[2], i)) {
      course.Add({i, args[3]});
    } else if (args.size() == 2 && args[0] == "print" && args[1] == "room") {
      room.List();
    } else if (args.size() == 2 && args[0] == "print" && args[1] == "course") {
      course.List();
    } else if (args.size() == 3 && args[0] == "find" && args[1] == "room") {
      room.Find(args[2]);
    } else if (args.size() == 4 && args[0] == "eq" && ReadInt(args[2], i) && ReadInt(args[3], j)) {
      if (args[1] == "room") {
        room.Equal(i, j);
      } else if (args[1] == "course") {
        course.Equal(i, j);
      } else {
        std::cout << "error\n";
      }
    } else {
      std::cout << "error\n";
    }
  }
  return 0;
}
