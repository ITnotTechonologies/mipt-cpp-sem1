#include <functional>
#include <iostream>
#include <string>
#include <vector>

constexpr int cMaxLength = 12;

using Strategy = std::function<std::vector<std::string>(int)>;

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

std::vector<std::string> Gray(int length) {
  std::vector<std::string> words = {""};
  for (int i = 0; i < length; ++i) {
    // Вторую половину получаем из первой в обратном порядке.
    int size = static_cast<int>(words.size());
    for (int j = size - 1; j >= 0; --j) {
      words.push_back('1' + words[j]);
      words[j] = '0' + words[j];
    }
  }
  return words;
}

Strategy WithBrackets(const Strategy& generate) {
  return [generate](int length) {
    auto words = generate(length);
    for (auto& word : words) {
      word = '[' + word + ']';
    }
    return words;
  };
}

Strategy WithNumbers(const Strategy& generate) {
  return [generate](int length) {
    auto words = generate(length);
    for (std::size_t i = 0; i < words.size(); ++i) {
      words[i] = std::to_string(i + 1) + ". " + words[i];
    }
    return words;
  };
}

void Print(int length, const Strategy& strategy) {
  for (const auto& word : strategy(length)) {
    std::cout << word << '\n';
  }
}

int main() {
  int length;
  if (!(std::cin >> length) || length < 1 || length > cMaxLength) {
    std::cout << "error\n";
    return 1;
  }
  Strategy strategy = Binary;
  std::cout << "binary\n";
  Print(length, strategy);
  strategy = Gray;
  std::cout << "gray\n";
  Print(length, strategy);
  std::cout << "gray brackets\n";
  Print(length, WithBrackets(strategy));
  std::cout << "gray numbers\n";
  Print(length, WithNumbers(strategy));
  std::cout << "gray brackets numbers\n";
  Print(length, WithNumbers(WithBrackets(strategy)));
  return 0;
}
