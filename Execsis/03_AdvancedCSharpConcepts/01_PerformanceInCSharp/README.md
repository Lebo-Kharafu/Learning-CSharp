# 01 — Performance in C#

## What's Expected

Write high-performance code using stack-allocated types and learn to spot and fix boxing overhead.

### Task 1: Span and Memory
Use `Span<T>` and `Memory<T>` to process data without heap allocations.

```csharp
ReadOnlySpan<char> fullName = "Alice Johnson".AsSpan();
var firstName = fullName[..5];   // No allocation!
var lastName = fullName[6..];

Console.WriteLine($"First: {firstName}, Last: {lastName}");
```

**Expected Output:**
```
First: Alice, Last: Johnson
No heap allocations for slicing — verified with memory profiler.
```

Measure the memory savings vs `string.Substring()`. Implement in `SpanAndMemory.cs`.

### Task 2: Boxing/Unboxing
Identify a boxing hotspot and fix it.

```csharp
// BEFORE (boxing: int → object)
object sum = 0;
for (int i = 0; i < 1_000_000; i++)
    sum = (int)sum + i; // boxes every iteration!

// AFTER (no boxing)
int sum = 0;
for (int i = 0; i < 1_000_000; i++)
    sum += i;
```

Document the performance difference. Implement in `BoxingUnboxing.cs`.
