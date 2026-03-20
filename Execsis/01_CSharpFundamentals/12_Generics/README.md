# 12 — Generics

## What's Expected

Write type-safe, reusable data structures and methods using C# generics.

### Task 1: Generic Stack
Implement your own `Stack<T>` from scratch (don't use `System.Collections.Generic.Stack<T>`).

```csharp
var stack = new GenericStack<int>();
stack.Push(10);
stack.Push(20);
stack.Push(30);

Console.WriteLine(stack.Peek());  // 30
Console.WriteLine(stack.Pop());   // 30
Console.WriteLine(stack.Pop());   // 20
```

**Expected Output:**
```
Peek: 30
Pop: 30
Pop: 20
Count: 1
```

Implement in `GenericStack.cs`.

### Task 2: Generic Constraints
Add a constraint and write a generic `Max<T>` method.

```csharp
static T Max<T>(T a, T b) where T : IComparable<T>
    => a.CompareTo(b) >= 0 ? a : b;

Console.WriteLine(Max(10, 20));        // 20
Console.WriteLine(Max("apple", "zoo")); // zoo
```

**Expected Output:**
```
Max(10, 20) = 20
Max("apple", "zoo") = zoo
```

Implement in `GenericConstraints.cs`.
