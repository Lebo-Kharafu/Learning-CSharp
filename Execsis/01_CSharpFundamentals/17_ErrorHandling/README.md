# 17 — Error Handling

## What's Expected

Handle errors predictably using structured exception handling — `try/catch/finally` and custom exceptions.

### Task 1: Exception Catching
Deliberately throw and catch specific exception types.

```csharp
try
{
    string name = null;
    ValidateName(name); // throws ArgumentNullException
}
catch (ArgumentNullException ex)
{
    Console.WriteLine($"Caught: {ex.GetType().Name} — {ex.Message}");
}
```

**Expected Output:**
```
Caught: ArgumentNullException — Value cannot be null. (Parameter 'name')
Caught: InvalidOperationException — Cannot process an empty queue.
```

Implement in `ExceptionCatching.cs`.

### Task 2: Custom Exception
Create your own exception class and demonstrate `finally`.

```csharp
public class InsufficientFundsException : Exception
{
    public decimal Balance { get; }
    public decimal Amount { get; }

    public InsufficientFundsException(decimal balance, decimal amount)
        : base($"Cannot withdraw {amount:C} — balance is only {balance:C}")
    {
        Balance = balance;
        Amount = amount;
    }
}
```

**Expected Output:**
```
Attempting withdrawal...
Error: Cannot withdraw R500.00 — balance is only R200.00
Cleanup: closing database connection (always runs).
```

Implement in `CustomException.cs`.
