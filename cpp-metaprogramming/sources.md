# Маршрут чтения

Для первого прохода: S13 → S6 → S1 → S2 → S5 → S9. Обозначения S совпадают с нижними ссылками на слайдах.

## Базовый уровень

### S13. Back to Basics: Templates (part 1 of 2)

Боб Стиголл, CppCon 2021. Сложность — базовый уровень.

Посмотри части о шаблонах классов и аргументах шаблонов. Выпиши пример с числовым параметром и сопоставь его с Pow2.

[Открыть материал](https://www.youtube.com/watch?v=XN319NYEOcE)

### S6. Templates

cppreference. Сложность — базовый уровень.

Прочитай про instantiation и specialization. Для Pow2 нарисуй цепочку определений, нужных компилятору для ответа.

[Открыть материал](https://en.cppreference.com/w/cpp/language/templates.html)

### S1. constexpr specifier

cppreference. Сложность — базовый уровень.

В разделах о переменных и функциях сравни требования к инициализатору и к вызову. Проверь пример с литералом и с числом из потока.

[Открыть материал](https://en.cppreference.com/w/cpp/language/constexpr.html)

### S8. static_assert declaration

cppreference. Сложность — базовый уровень.

Сравни две формы в Syntax и даты их появления. Затем добавь собственное сообщение для неверного предположения о типе.

[Открыть материал](https://en.cppreference.com/w/cpp/language/static_assert.html)

## Средний уровень

### S2. if statement

cppreference. Сложность — средний уровень.

Подраздел Constexpr if объясняет отброшенные ветви. Найди, какие проверки происходят до инстанцирования.

[Открыть материал](https://en.cppreference.com/w/cpp/language/if.html)

### S3. consteval specifier

cppreference. Сложность — средний уровень.

Разбери immediate function и immediate invocation. Проследи вложенный вызов внутри немедленной функции.

[Открыть материал](https://en.cppreference.com/w/cpp/language/consteval.html)

### S4. constinit specifier

cppreference. Сложность — средний уровень.

Explanation и пример со статическими объектами показывают связь с начальной инициализацией и возможность последующей записи.

[Открыть материал](https://en.cppreference.com/w/cpp/language/constinit.html)

### S5. Constraints and concepts

cppreference. Сложность — средний уровень.

Начни с Concepts и Constraints, затем прочитай про дизъюнкцию. Этого достаточно, чтобы записать два допустимых типа декодера.

[Открыть материал](https://en.cppreference.com/w/cpp/language/constraints.html)

### S7. Standard library header <type_traits>

cppreference. Сложность — средний уровень.

Найди is_enum, underlying_type, is_same. Разберись, когда результатом запроса служит тип, когда значение.

[Открыть материал](https://en.cppreference.com/w/cpp/header/type_traits.html)

### S9. C++ Core Guidelines

Бьёрн Страуструп и Херб Саттер, редакторы. Сложность — средний уровень.

Правила F.4, T.10 и Per.6 помогают выбрать constexpr, сформулировать контракт и обосновать решение измерениями.

[Открыть материал](https://isocpp.github.io/CppCoreGuidelines/CppCoreGuidelines)

### S15. std::array<T,N>::operator[]

cppreference. Сложность — средний уровень.

Сравни сигнатуры двух перегрузок и версии стандарта. При заполнении таблицы нужен изменяемый доступ.

[Открыть материал](https://en.cppreference.com/w/cpp/container/array/operator_at.html)

## Продвинутый уровень

### S10. N3652 · Relaxing constraints on constexpr functions

Ричард Смит, WG21. Сложность — продвинутый уровень.

Введение и изменения требований к телу constexpr-функции объясняют переход от C++11 к циклам и локальным переменным в C++14.

[Открыть материал](https://www.open-std.org/jtc1/sc22/wg21/docs/papers/2013/n3652.html)

### S11. N4861 · Constant expressions [expr.const]

WG21, рабочий проект C++20. Сложность — продвинутый уровень.

Прочитай определение core constant expression. Разбери ограничения на вычисляемом пути, вызовы и время жизни объектов.

[Открыть материал](https://timsong-cpp.github.io/cppwp/n4861/expr.const)

### S12. Constant Interpreter

LLVM / Clang. Сложность — продвинутый уровень.

Введение и описание байткода показывают, как компилятор может исполнить допустимое константное выражение.

[Открыть материал](https://clang.llvm.org/docs/ConstantInterpreter.html)

### S14. The as-if rule

cppreference. Сложность — продвинутый уровень.

В Explanation разбери наблюдаемое поведение. Это даёт критерий для свёртки обычного вызова оптимизатором.

[Открыть материал](https://en.cppreference.com/w/cpp/language/as_if.html)

