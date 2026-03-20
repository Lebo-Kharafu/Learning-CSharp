# 09 — Complex Types

## What's Expected

Work with C#'s built-in generic collections and learn to write methods that accept abstract collection interfaces.

### Task 1: Collections Demo
Use `List<T>`, `Dictionary<TKey, TValue>`, and arrays. Perform add, remove, and lookup operations.

**Expected Output:**
```
--- List<string> ---
Added: Alice, Bob, Charlie
After removing Bob: Alice, Charlie

--- Dictionary<string, int> ---
Alice: 90, Charlie: 85
Looking up Alice: 90

--- Array ---
Numbers: 1, 2, 3, 4, 5
Element at index 2: 3
```

Implement in `CollectionsDemo.cs`.

### Task 2: IEnumerable Abstraction
Write a method that accepts `IEnumerable<T>` so it works with any collection type.

```csharp
static void PrintAll<T>(IEnumerable<T> items)
{
    foreach (var item in items)
        Console.WriteLine(item);
}

// Works with List, array, or any collection
PrintAll(new List<string> { "A", "B" });
PrintAll(new[] { 1, 2, 3 });
```

**Expected Output:**
```
A
B
1
2
3
```

Implement in `IEnumerableAbstraction.cs`.
