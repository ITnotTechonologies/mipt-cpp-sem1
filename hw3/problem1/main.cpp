// best печатает максимальный балл. Пример ввода:
// add 1 8
// best
// stop
#include <sstream>
#include <utility>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

class LabError : public std::runtime_error {
public:
  using std::runtime_error::runtime_error;
};

class ParseError : public LabError {
public:
  explicit ParseError(const char* message = "unknown command") : LabError(message) {}
};

class RangeError : public LabError {
public:
  RangeError() : LabError("score out of range") {}
};

class StateError : public LabError {
public:
  explicit StateError(const char* message = "nothing to undo") : LabError(message) {}
};

class Journal {
private:
  std::vector<std::pair<int, int>> data;

public:
  Journal() = default;

  ~Journal() = default;

  Journal(const Journal &other) = default;

  void List() const {
    if (data.size() > 0) {
      for (const auto& p : data) {
        if (&p != &data.front()) {
          std::cout << ' ';
        }
        std::cout << p.first << ":" << p.second;
      }
      std::cout << '\n';
    } else {
      std::cout << "(empty)\n";
    }
  }

  void Add(std::pair<int, int> p) {
    if (p.second < 0 || p.second > 10) {
      throw RangeError();
    } else {
      data.push_back(p);
    }
  }

  void Best() const {
    if (data.empty()) {
      throw StateError("empty journal");
    }
    int best = data.front().second;
    for (const auto& p : data) {
      if (p.second > best) {
        best = p.second;
      }
    }
    std::cout << best << '\n';
  }

  void Undo() {
    if (data.empty()) {
      throw StateError();
    } else {
      data.pop_back();
    }
  }
};

int getInt(const std::string& input) {
  std::istringstream token(input);
  int value;
  if (!(token >> value) || !token.eof()) {
    throw ParseError("invalid number");
  }
  return value;
}

void parseInput(const std::string& input, Journal& journal, bool& active_input) {
  std::istringstream in(input);
  std::string cmd, extra;
  in >> cmd;
  if (cmd == "add") {
    std::string id, score;
    if (!(in >> id >> score) || in >> extra) {
      throw ParseError("invalid arguments");
    }
    journal.Add({getInt(id), getInt(score)});
  } else if (in >> extra) {
    throw ParseError("invalid arguments");
  } else if (cmd == "undo") {
    journal.Undo();
  } else if (cmd == "list") {
    journal.List();
  } else if (cmd == "best") {
    journal.Best();
  } else if (cmd == "stop") {
    active_input = false;
  } else {
    throw ParseError();
  }
}

int main() {
  Journal journal;
  std::string input;
  bool active_input = true;
  while (active_input && std::getline(std::cin, input)) {
    try {
      parseInput(input, journal, active_input);
    } catch (const LabError& e) {
      std::cout << "error: " << e.what() << '\n';
    }
  }
  return 0;
}
