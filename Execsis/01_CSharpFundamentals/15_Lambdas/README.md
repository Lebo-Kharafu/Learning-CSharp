# 15 — Lambdas

## What's Expected

Replace verbose loops with concise lambda expressions and understand delegate types (`Func<>` and `Action<>`).

### Task 1: Lambda Expressions
Rewrite three `foreach` loops using LINQ methods with lambdas.

**Before:**
```csharp
foreach (var n in numbers)
    if (n > 5) filtered.Add(n);
```

**After:**
```csharp
var filtered = numbers.Where(n => n > 5).ToList();
```

Do the same for `Select` and `ForEach`. Show before/after for each.

**Expected Output (same for both versions):**
```
Filtered: 6, 7, 8, 9, 10
Doubled: 2, 4, 6, 8, 10
Printed: 1 2 3 4 5
```

Implement in `LambdaExpressions.cs`.

### Task 2: Func and Action Delegates
Assign lambdas to typed delegates and invoke them.

```csharp
Func<int, int, int> add = (a, b) => a + b;
Action<string> greet = name => Console.WriteLine($"Hello, {name}!");

Console.WriteLine(add(3, 4));  // 7
greet("Alice");                // Hello, Alice!
```

**Expected Output:**
```
3 + 4 = 7
Hello, Alice!
```

Implement in `FuncAndActionDelegates.cs`.
