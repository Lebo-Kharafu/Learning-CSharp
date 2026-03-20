# 06 — Types

## What's Expected

Understand the critical difference between value types and reference types in C#, and when to use `var` vs explicit types.

### Task 1: Value vs Reference Types
Create a demo showing that copying a value type creates an independent copy, while copying a reference type shares the same object.

**Expected Output:**
```
--- Value Type (int) ---
a = 10, b = 10
After changing b:
a = 10, b = 99       ← a is unchanged

--- Reference Type (class) ---
obj1.Name = Alice, obj2.Name = Alice
After changing obj2:
obj1.Name = Bob, obj2.Name = Bob   ← both changed!
```

Implement in `ValueVsReferenceTypes.cs`.

### Task 2: Implicit vs Explicit Typing
Show examples of both `var` (implicit) and explicit typing. Explain when each is appropriate.

```csharp
var name = "Alice";          // Compiler infers string
string name2 = "Bob";       // Explicit — same result

var x = 42;                  // int inferred
double y = 42;               // Explicit — forces double
```

**Rule of thumb:** Use `var` when the type is obvious from the right-hand side. Use explicit types when clarity matters.

Implement in `ImplicitVsExplicitTyping.cs`.
