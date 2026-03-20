# 24 — Introduction to Testing

## What's Expected

Write your first unit tests using a testing framework like xUnit or NUnit.

### Task 1: Calculator Tests
Write unit tests for a simple `Calculator` class. Cover happy paths and edge cases.

```csharp
public class Calculator
{
    public int Add(int a, int b) => a + b;
    public int Divide(int a, int b) =>
        b == 0 ? throw new DivideByZeroException() : a / b;
}
```

**Test examples:**
```csharp
[Fact]
public void Add_TwoPositiveNumbers_ReturnsSum()
{
    var calc = new Calculator();
    Assert.Equal(5, calc.Add(2, 3));
}

[Fact]
public void Divide_ByZero_ThrowsDivideByZeroException()
{
    var calc = new Calculator();
    Assert.Throws<DivideByZeroException>(() => calc.Divide(10, 0));
}
```

**Expected Output (dotnet test):**
```
Passed!  - Failed:  0, Passed:  5, Skipped:  0, Total:  5
```

Implement in `CalculatorTests.cs`.

### Task 2: Arrange-Act-Assert
Document the AAA pattern:

- **Arrange** — Set up the test data and objects
- **Act** — Execute the method under test
- **Assert** — Verify the result matches expectations

Use `Assert.Throws<T>` to verify exception behaviour. Document in `ArrangeActAssert.md`.
