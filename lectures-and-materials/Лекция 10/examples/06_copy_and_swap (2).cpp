#include <iostream>

template <typename T>
class Array
{
public:
    Array(unsigned size) : data{ new T[size] }, size{ size } {}  // выделяем память
    ~Array() { delete[] data; }          // освобождаем память 

    Array(const Array& array) : Array{ array.size }
    {
        for (unsigned i{}; i < size; ++i)
            data[i] = array.data[i];
    }
    // оператор присвоения
    Array<T>& operator=(const Array& other)
    {
        Array<T> copy{ other };     // вызываем конструктор копирования
        swap(copy);                 // обмениваем значениями
        return *this;
    }

    // оператор индексирования для доступа к элементам
    T& operator[](unsigned index) { return data[index]; }

    // функция обмена значениями
    void swap(Array& other) noexcept
    {
        std::swap(data, other.data);    // обмениваем два указателя
        std::swap(size, other.size);    // обмениваем размеры
    }
    unsigned getSize() const { return size; }
private:
    T* data;         // хранимые данные
    unsigned size;  // размер массива
};

int main()
{
    const unsigned count{ 5 };   // количество элементов
    Array<int> values{ count };     // создаем объект

    // присваиваем элементам values некоторые значения
    for (unsigned i{}; i < count; ++i)
    {
        values[i] = i;
    }
    Array<int> numbers{ 0 };
    numbers = values;     // применение оператора присвоения
    // выводим элементы из объекта numbers на консоль
    for (unsigned i{}; i < numbers.getSize(); ++i)
    {
        std::cout << numbers[i] << "\t";
    }
    std::cout << std::endl;
}