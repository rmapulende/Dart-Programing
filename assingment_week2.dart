// Dart Program: Online Shopping Cart Simulation
// Demonstrates anonymous, higher-order, and recursive functions.

void main() {
  // Initial shopping cart with item prices
  List<double> cart = [5.0, 12.5, 30.0, 8.0, 50.0];

  print("Original Cart: $cart");

  // 1. Filter Items: remove items below $10 (using anonymous function)
  cart = cart.where((price) => price >= 10).toList();
  print("After filtering (<10 removed): $cart");

  // 2. Apply Discount: higher-order function
  List<double> applyDiscount(List<double> prices, double discountPercent) {
    return prices.map((p) => p - (p * discountPercent / 100)).toList();
  }

  cart = applyDiscount(cart, 10); // 10% discount
  print("After 10% discount: $cart");

  // 3. Calculate Total: with optional tax
  double calculateTotal(List<double> prices, {double taxRate = 0}) {
    double subtotal = prices.reduce((a, b) => a + b);
    return subtotal + (subtotal * taxRate / 100);
  }

  double total = calculateTotal(cart, taxRate: 5); // add 5% tax
  print("After 5% tax: $total");

  // 4. Factorial Discount: recursive function
  int factorial(int n) => (n <= 1) ? 1 : n * factorial(n - 1);

  int itemCount = cart.length;
  int fact = factorial(itemCount);
  double extraDiscount = fact.toDouble(); // factorial-based discount (%)

  total -= (total * extraDiscount / 100);
  print("After factorial($itemCount) = $fact% discount: $total");

  // 5. Final price
  print("\n✅ Final Price: \$${total.toStringAsFixed(2)}");
}
