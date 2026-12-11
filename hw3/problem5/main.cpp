// Страж занимает общий принтер. Rename меняет его отображаемое имя.
// При исключении released появляется перед error, а после catch флаг даёт free.
#include <iostream>
#include <stdexcept>
#include <string>

class PrinterGuard {
private:
  static inline bool busy = false;
  std::string name;

public:
  explicit PrinterGuard(const std::string& printer) : name(printer) {
    if (busy) {
      throw std::runtime_error("printer busy");
    }
    std::cout << "acquired " << name << '\n';
    busy = true;
  }

  PrinterGuard(const PrinterGuard&) = delete;
  PrinterGuard& operator=(const PrinterGuard&) = delete;
  PrinterGuard(PrinterGuard&&) = delete;
  PrinterGuard& operator=(PrinterGuard&&) = delete;

  ~PrinterGuard() {
    busy = false;
    std::cout << "released " << name << '\n';
  }

  void use() const {
    if (busy) {
      std::cout << "using " << name << '\n';
    }
  }

  void Rename(const std::string& new_name) {
    name = new_name;
  }

  static bool IsFree() {
    return !busy;
  }
};

int main() {
  {
    PrinterGuard printer("lab-printer");
    printer.use();
  }
  std::cout << (PrinterGuard::IsFree() ? "free" : "busy") << '\n';

  try {
    PrinterGuard printer("lab-printer");
    throw std::runtime_error("simulated failure");
  } catch (const std::exception& e) {
    std::cout << "error: " << e.what() << '\n';
  }
  std::cout << (PrinterGuard::IsFree() ? "free" : "busy") << '\n';
  return 0;
}
