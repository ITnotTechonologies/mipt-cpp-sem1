#include <functional>
#include <iostream>
#include <sstream>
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

void Demo(int length) {
  Strategy strategy = Binary;
  std::cout << "binary " << length << "\n";
  Print(length, strategy);
  strategy = Gray;
  std::cout << "gray " << length << "\n";
  Print(length, strategy);
  std::cout << "gray " << length << " brackets\n";
  Print(length, WithBrackets(strategy));
  std::cout << "gray " << length << " numbers\n";
  Print(length, WithNumbers(strategy));
  std::cout << "gray " << length << " brackets numbers\n";
  Print(length, WithNumbers(WithBrackets(strategy)));
  std::cout << "gray " << length << " numbers brackets\n";
  Print(length, WithBrackets(WithNumbers(strategy)));
}

bool Run(std::istringstream& in, const std::string& command) {
  std::string word;
  in >> word;
  std::istringstream number(word);
  int length;
  if (!(number >> length) || !number.eof() || length < 1 || length > cMaxLength) {
    return false;
  }
  std::string option;
  if (command == "demo") {
    if (in >> option) {
      return false;
    }
    Demo(length);
    return true;
  }

  Strategy strategy;
  if (command == "binary") {
    strategy = Binary;
  } else if (command == "gray") {
    strategy = Gray;
  } else {
    return false;
  }

  bool brackets = false;
  bool numbers = false;
  while (in >> option) {
    if (option == "brackets" && !brackets) {
      strategy = WithBrackets(strategy);
      brackets = true;
    } else if (option == "numbers" && !numbers) {
      strategy = WithNumbers(strategy);
      numbers = true;
    } else {
      return false;
    }
  }
  Print(length, strategy);
  return true;
}

int main() {
  std::string input;
  while (std::getline(std::cin, input)) {
    std::istringstream in(input);
    std::string command;
    in >> command;
    if (command == "stop" && (in >> std::ws).eof()) {
      break;
    }
    if (!Run(in, command)) {
      std::cout << "error\n";
    }
  }
  return 0;
}
