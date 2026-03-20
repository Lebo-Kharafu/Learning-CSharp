# 08 — Object Orientation

## What's Expected

Demonstrate the four pillars of OOP in C#: inheritance, encapsulation, abstraction, and polymorphism.

### Task 1: Inheritance
Create a `Vehicle` base class with `Car` and `Truck` subclasses that override a virtual method.

```csharp
Vehicle[] vehicles = { new Car(), new Truck() };
foreach (var v in vehicles)
    v.Describe();
```

**Expected Output:**
```
I'm a Car — I carry passengers.
I'm a Truck — I haul cargo.
```

Implement in `InheritanceDemo.cs`.

### Task 2: Encapsulation, Abstraction, Polymorphism
Write three small, focused examples — one for each concept:

- **Encapsulation:** A `BankAccount` class with a private `_balance` field and public `Deposit`/`GetBalance` methods.
- **Abstraction:** An `abstract Shape` class with an `abstract double Area()` method, implemented by `Circle` and `Rectangle`.
- **Polymorphism:** A method that accepts `Shape` and prints the area — works for any shape.

**Expected Output (example):**
```
Balance after deposit: R1500.00
Circle area: 78.54
Rectangle area: 24.00
```

Implement in `EncapsulationAbstractionPolymorphism.cs`.
