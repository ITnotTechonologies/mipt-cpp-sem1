#include <iostream>
#include <iterator>

// класс сообщения
class Message
{
public:
    // обычный конструктор
    Message(const char* data, unsigned count)
    {
        size = count;
        text = new char[size];  // выделяем память
        for (unsigned i{}; i < size; i++)    // копируем данные
        {
            text[i] = data[i];
        }

        id = ++counter;
        std::cout << "Create Message " << id << std::endl;
    }
    // обычный оператор присваивания
    Message& operator=(const Message& copy)
    {
        std::cout << "Copy assign message " << copy.id << " to " << id << std::endl;
        if (&copy != this)  // избегаем самоприсваивания
        {
            delete text;        // освобождаем память текущего объекта
            // копируем данные по указателю из перемещаемого объекта в текущий
            size = copy.size;
            text = new char[size];  // выделяем память
            for (unsigned i{}; i < size; i++)    // копируем данные
            {
                text[i] = copy.text[i];
            }
        }
        return *this; // возвращаем текущий объект
    }
    // оператор присваивания с перемещением
    Message& operator=(Message&& moved)
    {
        std::cout << "Move assign message " << moved.id << " to " << id << std::endl;
        if (&moved != this)     // избегаем самоприсваивания
        {
            delete text;        // освобождаем память текущего объекта
            text = moved.text;  // копируем указатель из перемещаемого объекта в текущий
            size = moved.size;
            moved.text = nullptr; // сбрасываем значение указателя в перемещаемом объекте
            moved.size = 0;
        }
        return *this; // возвращаем текущий объект
    }
    // деструктор
    ~Message()
    {
        std::cout << "Delete Message " << id << std::endl;
        delete[] text;  // освобождаем память
    }
    char* getText() const { return text; }
    unsigned getSize() const { return size; }
    unsigned getId() const { return id; }
private:
    char* text{};  // текст сообщения
    unsigned size{};    // размер сообщения
    unsigned id{};  // номер сообщения
    static inline unsigned counter{};   // статический счетчик для генерации номера объекта
};

int main()
{
    char text1[]{"Hello Word"};
    Message hello{text1, std::size(text1)};

    char text2[]{"Hi World!"};
    hello = Message{text2, std::size(text2)};   // присваивание объекта
    std::cout << "Message " << hello.getId() << ": " << hello.getText() << std::endl;
}
