// filter_priority k оставляет заявки с приоритетом не ниже k.
#include <algorithm>
#include <functional>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>

struct Request {
  int id;
  int course;
  int priority;
};

class IsCourse {
private:
  int course;

public:
  explicit IsCourse(int value) : course(value) {}

  bool operator()(const Request& request) const {
    return request.course == course;
  }
};

void Filter(std::vector<Request>& requests, const std::function<bool(const Request&)>& keep) {
  std::erase_if(requests, std::not_fn(keep));
}

void Print(const std::vector<Request>& requests) {
  if (requests.empty()) {
    std::cout << "(empty)";
  }
  for (std::size_t i = 0; i < requests.size(); ++i) {
    if (i > 0) {
      std::cout << ' ';
    }
    const auto& r = requests[i];
    std::cout << r.id << ':' << r.course << ':' << r.priority;
  }
  std::cout << '\n';
}

bool ReadInt(const std::string& word, int& value) {
  std::istringstream in(word);
  return (in >> value) && in.eof();
}

int main() {
  std::vector<Request> requests;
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
    Request r;
    int value;
    if (args.size() == 4 && args[0] == "add" && ReadInt(args[1], r.id) &&
        ReadInt(args[2], r.course) && ReadInt(args[3], r.priority)) {
      requests.push_back(r);
    } else if (args.size() == 1 && args[0] == "print") {
      Print(requests);
    } else if (args.size() == 2 && args[0] == "filter_course" && ReadInt(args[1], value)) {
      Filter(requests, IsCourse(value));
    } else if (args.size() == 2 && args[0] == "filter_priority" && ReadInt(args[1], value)) {
      Filter(requests, [value](const Request& r) { return r.priority >= value; });
    } else if (args.size() == 1 && args[0] == "sort_priority") {
      std::stable_sort(requests.begin(), requests.end(), [](const Request& a, const Request& b) {
        return a.priority > b.priority;
      });
    } else {
      std::cout << "error\n";
    }
  }
  return 0;
}
