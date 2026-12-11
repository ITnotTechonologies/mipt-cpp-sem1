
#include <iostream>
#include <string>
#include <utility>

class Message {
public:
    explicit Message(std::string data) : text{new std::string(std::move(data))} {
        id = ++counter;
        std::cout << "Create message " << id << "\n";
    }

    Message(const Message& copy) : Message{copy.getText()} {
        std::cout << "Copy message " << copy.id << " to " << id << "\n";
    }

    Message(Message&& moved) noexcept : text{moved.text} {
        id = ++counter;
        std::cout << "Move message " << moved.id << " to " << id << "\n";
        moved.text = nullptr;
    }

    ~Message() {
        std::cout << "Delete message " << id << "\n";
        delete text;
    }

    Message& operator=(const Message& copy) {
        std::cout << "Copy assign message " << copy.id << " to " << id << "\n";
        if (&copy != this)
            *text = copy.getText();
        return *this;
    }

    Message& operator=(Message&& moved) noexcept {
        std::cout << "Move assign message " << moved.id << " to " << id << "\n";
        Message temp{std::move(moved)};
        swap(temp);
        return *this;
    }

    void swap(Message& other) noexcept { std::swap(text, other.text); }

    const std::string& getText() const { return *text; }
    unsigned getId() const { return id; }

private:
    std::string* text;
    unsigned id{};
    static inline unsigned counter{};
};

int main() {
    Message mes{""};
    mes = Message{"hello"};
    std::cout << "Message " << mes.getId() << ": " << mes.getText() << "\n";
}
