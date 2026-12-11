# Текст и структура слайдов

Код на слайдах — фрагменты examples.cpp. Сначала digit показана в исходном виде, с шестого слайда её определение получает constexpr.

## 1. Метапрограммирование и вычисление во время компиляции в C++

**Главная мысль и подзаголовок.** Какую часть разбора байта можно закончить до первого ввода?

**На слайде**

Иван Трофименко · Б05-621  
ФПМИ МФТИ · AI360

**Композиция.** Заголовок, вопрос и подпись автора на тёмном фоне.

**Источники.** [S1](https://en.cppreference.com/w/cpp/language/constexpr.html) · [S6](https://en.cppreference.com/w/cpp/language/templates.html)

## 2. Как распознать одну цифру?

**Главная мысль и подзаголовок.** Вход — числовой код ASCII. Ответ — цифра от 0 до 15 или −1.

**На слайде**

```cpp
int digit(unsigned b) {
    if (b >= 48 && b <= 57) return b - 48;
    if (b >= 65 && b <= 70) return b - 65 + 10;
    if (b >= 97 && b <= 102) return b - 97 + 10;
    return -1;
}
```

70 · F   →   15  
71 · G   →   −1

**Композиция.** Слева листинг с подсветкой. Справа результаты или пояснения к нему.

**Источники.** [S1](https://en.cppreference.com/w/cpp/language/constexpr.html) · [S14](https://en.cppreference.com/w/cpp/language/as_if.html)

## 3. Что известно до запуска?

**Главная мысль и подзаголовок.** Таблица фиксирована правилами ASCII. Следующий байт выбирает пользователь.

**На слайде**

Исходный код  /  Правила декодирования и размер таблицы.  
Трансляция  /  Подстановка параметров шаблона и проверка обязательных констант.  
Выполнение  /  Чтение байта, проверка границы и обращение к таблице.

**Композиция.** Строки читаются сверху вниз, слева категория, справа пояснение.

**Источники.** [S6](https://en.cppreference.com/w/cpp/language/templates.html) · [S11](https://timsong-cpp.github.io/cppwp/n4861/expr.const) · [S12](https://clang.llvm.org/docs/ConstantInterpreter.html)

## 4. Как шаблон вычисляет число

**Главная мысль и подзаголовок.** Размер семибитного алфавита равен 2⁷. Рекурсию можно выразить через зависимость специализаций.

**На слайде**

```cpp
template<unsigned N> struct Pow2 {
    static constexpr unsigned value =
        2 * Pow2<N - 1>::value;
};
template<> struct Pow2<0> {
    static constexpr unsigned value = 1;
};
```

Pow2<2> зависит от Pow2<1>  
Pow2<1> зависит от Pow2<0>  
База возвращает 1

**Композиция.** Слева листинг с подсветкой. Справа результаты или пояснения к нему.

**Источники.** [S6](https://en.cppreference.com/w/cpp/language/templates.html) · [S13](https://www.youtube.com/watch?v=XN319NYEOcE)

## 5. У типа тоже можно спросить

**Главная мысль и подзаголовок.** Как библиотеке узнать целый тип, которым представлено перечисление?

**На слайде**

```cpp
enum class Wire : unsigned char { F = 70 };
using Raw = std::underlying_type_t<Wire>;
static_assert(std::is_same_v<Raw, unsigned char>);
```

Wire   →   unsigned char  
Сравнение типов   →   true

**Композиция.** Слева листинг с подсветкой. Справа результаты или пояснения к нему.

**Источники.** [S7](https://en.cppreference.com/w/cpp/header/type_traits.html) · [S8](https://en.cppreference.com/w/cpp/language/static_assert.html)

## 6. Когда результат обязан быть константой?

**Главная мысль и подзаголовок.** Добавим constexpr к определению digit. Одна функция подходит для трёх контекстов.

**На слайде**

```cpp
constexpr int known = digit(70);
static_assert(digit(71) == -1);

int read_digit(unsigned from_input) {
    return digit(from_input);
}
```

C++11 · constexpr, static_assert  
C++14 · циклы и локальные переменные

**Композиция.** Слева листинг с подсветкой. Справа результаты или пояснения к нему.

**Источники.** [S1](https://en.cppreference.com/w/cpp/language/constexpr.html) · [S8](https://en.cppreference.com/w/cpp/language/static_assert.html) · [S10](https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2013/n3652.html) · [S11](https://timsong-cpp.github.io/cppwp/n4861/expr.const)

## 7. Таблица из одного правила

**Главная мысль и подзаголовок.** Начиная с C++17 можно заполнять std::array через operator[] при константном вычислении.

**На слайде**

```cpp
constexpr auto make_table() {
    std::array<int, 128> t{};
    for (unsigned i = 0; i < t.size(); ++i)
        t[i] = digit(i);
    return t;
}
constexpr auto table = make_table();
```

Индекс      Значение  
69                 14  
70                 15  
71                 −1

**Композиция.** Слева листинг с подсветкой. Справа результаты или пояснения к нему.

**Источники.** [S1](https://en.cppreference.com/w/cpp/language/constexpr.html) · [S10](https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2013/n3652.html) · [S15](https://en.cppreference.com/w/cpp/container/array/operator_at.html)

## 8. Что осталось во время выполнения?

**Главная мысль и подзаголовок.** Известные ячейки проверяем при сборке. Произвольный индекс проверяем при обращении.

**На слайде**

```cpp
static_assert(table[70] == 15 && table[71] == -1);

int lookup(unsigned b) {
    return b < table.size() ? table[b] : -1;
}
```

70   →   читаем table[70]  
255   →   возвращаем −1

**Композиция.** Слева листинг с подсветкой. Справа результаты или пояснения к нему.

**Источники.** [S1](https://en.cppreference.com/w/cpp/language/constexpr.html) · [S8](https://en.cppreference.com/w/cpp/language/static_assert.html) · [S15](https://en.cppreference.com/w/cpp/container/array/operator_at.html)

## 9. Как потребовать верную цифру в коде?

**Главная мысль и подзаголовок.** consteval в C++20 задаёт немедленную функцию.

**На слайде**

```cpp
consteval int literal_digit(unsigned b) {
    int d = digit(b);
    if (d < 0) throw "invalid hex digit";
    return d;
}
int default_digit = literal_digit(70);
```

literal_digit(71)   →   ошибка  
Аргумент из потока   →   ошибка

**Композиция.** Слева листинг с подсветкой. Справа результаты или пояснения к нему.

**Источники.** [S3](https://en.cppreference.com/w/cpp/language/consteval.html) · [S11](https://timsong-cpp.github.io/cppwp/n4861/expr.const)

## 10. Когда счётчик получает ноль?

**Главная мысль и подзаголовок.** constinit в C++20 требует статической инициализации объекта со статической или потоковой длительностью хранения.

**На слайде**

```cpp
constinit unsigned errors = 0;

void report_error() {
    ++errors;
}
```

constexpr table · постоянные данные  
constinit errors · изменяемый счётчик

**Композиция.** Слева листинг с подсветкой. Справа результаты или пояснения к нему.

**Источники.** [S1](https://en.cppreference.com/w/cpp/language/constexpr.html) · [S4](https://en.cppreference.com/w/cpp/language/constinit.html)

## 11. Тип определяет нужную ветвь

**Главная мысль и подзаголовок.** С C++17 две реализации можно записать внутри одного шаблона.

**На слайде**

```cpp
template<class T> constexpr auto raw(T x) {
    if constexpr (std::is_enum_v<T>)
        return static_cast<
            std::underlying_type_t<T>>(x);
    else
        return x;
}
```

Wire   →   приведение к Raw  
unsigned char   →   возврат x

**Композиция.** Слева листинг с подсветкой. Справа результаты или пояснения к нему.

**Источники.** [S2](https://en.cppreference.com/w/cpp/language/if.html) · [S7](https://en.cppreference.com/w/cpp/header/type_traits.html)

## 12. Какие типы декодер принимает?

**Главная мысль и подзаголовок.** Именованное ограничение C++20 задаёт контракт до инстанцирования тела.

**На слайде**

```cpp
template<class T>
concept WireCode = std::same_as<T, unsigned char> ||
                   std::same_as<T, Wire>;

template<WireCode T> int decode(T x) {
    return lookup(raw(x));
}
```

decode(Wire::F)   →   подходит  
decode(3.14)   →   ошибка

**Композиция.** Слева листинг с подсветкой. Справа результаты или пояснения к нему.

**Источники.** [S5](https://en.cppreference.com/w/cpp/language/constraints.html) · [S9](https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines)

## 13. Чем мы платим за предвычисление?

**Главная мысль и подзаголовок.** Сравниваем реализации на одних данных при одинаковых параметрах сборки.

**На слайде**

Сборка  /  Большие таблицы и глубокие инстанцирования расходуют время и память компилятора.  
Размер  /  Материализованная таблица занимает место. Специализации могут добавить код.  
Скорость  /  Чтение из памяти конкурирует с несколькими сравнениями. Ответ даёт измерение.

**Композиция.** Строки читаются сверху вниз, слева категория, справа пояснение.

**Источники.** [S9](https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines) · [S11](https://timsong-cpp.github.io/cppwp/n4861/expr.const) · [S12](https://clang.llvm.org/docs/ConstantInterpreter.html) · [S14](https://en.cppreference.com/w/cpp/language/as_if.html)

## 14. Как выбрать инструмент

**Главная мысль и подзаголовок.** Какую ошибку или работу нужно перенести со времени выполнения?

**На слайде**

Значение  /  constexpr-функция описывает расчёт. constexpr-объект или static_assert требует константный результат.  
Тип  /  Trait извлекает свойство, if constexpr выбирает реализацию, concept ограничивает интерфейс.  
Гарантия  /  consteval задаёт требование к вызову, constinit — к инициализации объекта.

**Композиция.** Строки читаются сверху вниз, слева категория, справа пояснение.

**Источники.** [S1](https://en.cppreference.com/w/cpp/language/constexpr.html) · [S2](https://en.cppreference.com/w/cpp/language/if.html) · [S3](https://en.cppreference.com/w/cpp/language/consteval.html) · [S4](https://en.cppreference.com/w/cpp/language/constinit.html) · [S5](https://en.cppreference.com/w/cpp/language/constraints.html) · [S7](https://en.cppreference.com/w/cpp/header/type_traits.html)

## 15. С чего начать чтение

**Главная мысль и подзаголовок.** От первого примера к точным правилам языка.

**На слайде**

Для знакомства  /  Bob Steagall, Back to Basics: Templates, CppCon 2021.  
Для работы с кодом  /  cppreference, страницы constexpr, if, constraints.  
Для выбора решения  /  C++ Core Guidelines, F.4, T.10 и Per.6.  
Для точной формулировки  /  Предложение N3652 и проект C++20 N4861, [expr.const].

**Композиция.** Строки читаются сверху вниз, слева категория, справа пояснение.

**Источники.** [S13](https://www.youtube.com/watch?v=XN319NYEOcE) · [S1](https://en.cppreference.com/w/cpp/language/constexpr.html) · [S2](https://en.cppreference.com/w/cpp/language/if.html) · [S5](https://en.cppreference.com/w/cpp/language/constraints.html) · [S9](https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines) · [S10](https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2013/n3652.html) · [S11](https://timsong-cpp.github.io/cppwp/n4861/expr.const)

