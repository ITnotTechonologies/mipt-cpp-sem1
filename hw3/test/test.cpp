#include <iostream>
#include <string>

int getInt(const std::string& input) {
  int res = 0;
  for (auto c : input) {
    int x = static_cast<int>(c) - 48;
    res = res * 10 + x;
  }

  return res;
}


int main() {
    std::string s;
    std::getline(std::cin, s);
    std::cout << getInt(s) << '\n';
}