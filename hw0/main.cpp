#include <iostream>
#include <string>
#include <vector>

constexpr int cMaxLength = 12;

void Generate(std::string& word, int pos, std::vector<std::string>& words) {
  if (pos == static_cast<int>(word.size())) {
    words.push_back(word);
    return;
  }
  word[pos] = '0';
  Generate(word, pos + 1, words);
  word[pos] = '1';
  Generate(word, pos + 1, words);
}

std::vector<std::string> Binary(int length) {
  std::vector<std::string> words;
  std::string word(length, '0');
  Generate(word, 0, words);
  return words;
}

int main() {
  int length;
  if (!(std::cin >> length) || length < 1 || length > cMaxLength) {
    std::cout << "error\n";
    return 1;
  }
  for (const auto& word : Binary(length)) {
    std::cout << word << '\n';
  }
  return 0;
}
