// 1. Encapsulation 🔒
class BankAccount {
  // Private variable (by convention: starts with _)
  double _balance = 0;

  // Getter to safely access balance
  double get balance => _balance;

  // Method to deposit money
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print("Deposited: \$${amount.toStringAsFixed(2)}");
    } else {
      print("Invalid deposit amount!");
    }
  }

  // Method to withdraw money
  void withdraw(double amount) {
    if (amount <= _balance) {
      _balance -= amount;
      print("Withdrew: \$${amount.toStringAsFixed(2)}");
    } else {
      print("Insufficient funds!");
    }
  }
}

// 2. Inheritance 🌳
abstract class Animal {
  void makeSound(); // abstract method 🎨
  
  void breathe() {
    print("Breathing...");
  }
}

class Dog extends Animal {
  @override
  void makeSound() {
    print("Dog barks 🐶");
  }
}

class Cat extends Animal {
  @override
  void makeSound() {
    print("Cat meows 🐱");
  }
}

// 3. Polymorphism 🎭
void animalConcert(Animal animal) {
  animal.makeSound(); // Will call Dog’s or Cat’s version depending on the object
}

void main() {
  // Encapsulation
  print("=== Encapsulation Example ===");
  BankAccount account = BankAccount();
  account.deposit(100);
  account.withdraw(40);
  print("Current balance: \$${account.balance}");

  // Inheritance + Abstraction
  print("\n=== Inheritance & Abstraction ===");
  Animal dog = Dog();
  Animal cat = Cat();

  dog.breathe();
  dog.makeSound();

  cat.breathe();
  cat.makeSound();

  // Polymorphism
  print("\n=== Polymorphism ===");
  List<Animal> animals = [Dog(), Cat()];
  for (var animal in animals) {
    animalConcert(animal);
  }
}
