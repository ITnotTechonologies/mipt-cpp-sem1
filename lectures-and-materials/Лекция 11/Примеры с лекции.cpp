/*
 * Сценарий: розничная корзина — итоговая сумма при разных правилах скидки.
 *
 * В коде: функтор (акция «минус N %»), лямбда с захватом (VIP-клиент),
 *         std::function — единый тип для «текущей политики цены», STL: vector + accumulate.
 *
 */

#include <functional>
#include <iomanip>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>

struct Product
{
    std::string name;
    double price_rub{};
};

// Функтор: переиспользуемая скидка «минус заданный процент» (типовая акция магазина).
class FixedDiscountPercent
{
public:
    FixedDiscountPercent(double percent) : percent_(percent) {}

    double operator()(double price) const
    {
        return price * (1.0 - percent_ / 100.0);
    }

private:
    double percent_{};
};

// Итог по корзине: к каждой позиции применяется одна и та же политика цены.
static double cart_total(const std::vector<Product>& cart, const std::function<double(double)>& policy)
{
    return std::accumulate(cart.begin(), cart.end(), 0.0,
        [&policy](double acc, const Product& p) { return acc + policy(p.price_rub); });
}

static void print_receipt(const std::vector<Product>& cart, const std::function<double(double)>& policy,
    const char* title)
{
    std::cout << "\n--- " << title << " ---\n";
    std::cout << std::fixed << std::setprecision(2);
    for (const auto& p : cart) {
        const double line = policy(p.price_rub);
        std::cout << "  " << p.name << ": " << line << " руб.\n";
    }
    std::cout << "Итого: " << cart_total(cart, policy) << " руб.\n";
}

int main()
{
    const std::vector<Product> cart{
        {"Хлеб", 55.0},
        {"Молоко", 89.90},
        {"Сыр", 320.0},
    };

    std::cout << "Сценарий: касса небольшого магазина — одна корзина, разные правила скидки.\n";

    // 1) Политика как функтор: акция недели −7%.
    std::function<double(double)> policy = FixedDiscountPercent{ 7.0 };
    print_receipt(cart, policy, "Акция недели (функтор FixedDiscountPercent)");

    // 2) Политика как лямбда с захватом: VIP получает дополнительный процент к уже учтённой базе.
    const bool customer_is_vip = true;
    const double vip_extra_percent = 5.0; // ещё −5% к цене после базовой скидки магазина
    policy = [customer_is_vip, vip_extra_percent](double price) {
        if (!customer_is_vip) {
            return price;
        }
        return price * (1.0 - vip_extra_percent / 100.0);
        };
    print_receipt(cart, policy, "VIP: доп. скидка (лямбда с захватом), без учёта акции недели");

    // 3) Комбинация: сначала акция недели (функтор), затем VIP (лямбда) — одна цепочка в одной лямбде.
    const FixedDiscountPercent week_promo{ 7.0 };
    policy = [week_promo, customer_is_vip, vip_extra_percent](double price) {
        double x = week_promo(price);
        if (customer_is_vip) {
            x *= (1.0 - vip_extra_percent / 100.0);
        }
        return x;
        };
    print_receipt(cart, policy, "Акция недели + VIP (одна лямбда, захват функтора по значению)");

    return 0;
}
