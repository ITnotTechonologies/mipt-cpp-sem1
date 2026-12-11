// Параметр по значению: lvalue копируется, rvalue перемещается, затем swap.
#include <iostream>
template <typename T>
class Array
{
public:
    Array(unsigned size) : data{ new T[size] }, size{ size } {}  // выделяем память
    ~Array() { delete[] data; }          // освобождаем память 

    // оператор присвоения
    Array<T>& operator=(const Array& array)
    {
        if (&array != this)
        {
            delete[] data;      // освобождаем память
            size = array.size;
            data = new T[size];          // выделяем память - может столкнуться с std::bad_alloc
            // копируем значения
            for (unsigned i{}; i < size; ++i)
                data[i] = array.data[i];  // можем столкнуться с исключением в зависимости от типа T
        }
        return *this;
    }
    // оператор индексирования для доступа к элементам
    T& operator[](unsigned index) { return data[index]; }
    unsigned getSize() const { return size; }
private:
    T* data;         // хранимые данные
    unsigned size;  // размер массива
};