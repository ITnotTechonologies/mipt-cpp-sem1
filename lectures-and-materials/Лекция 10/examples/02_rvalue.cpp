
#include <iostream>
#include <string>
#include <utility>

void print(std::string&& text)
{
    std::cout << text << std::endl;
}

std::string defaultMessage()
{
    std::string message{"hello world"};
    return message;
}

int main()
{
    int n{5};
    int&& tempRef{n + 3};                 // ссылка rvalue
    std::cout << tempRef << std::endl;    // 8

    // int&& bad = n;                     // так нельзя: n — lvalue
    int&& fromLvalue = std::move(n);      // преобразуем int в int&&
    std::cout << fromLvalue << std::endl; // 5

    const int m{2};
    const int&& mRef = std::move(m);      // результат — константная ссылка
    std::cout << mRef << std::endl;

    print("hello");
    std::string message = "hi world";
    // print(message);                    // ошибка: передаём lvalue
    print(std::move(message));

    print(defaultMessage());              // функция возвращает rvalue

    std::string text = defaultMessage();
    std::cout << text << std::endl;
}
