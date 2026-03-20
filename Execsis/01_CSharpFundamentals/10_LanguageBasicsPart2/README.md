# 10 — Language Basics Part 2

## What's Expected

Explore more expressive C# syntax: pattern matching, switch expressions, and efficient string handling.

### Task 1: Pattern Matching and Switch
Write a decision-making program using modern C# features.

```csharp
string Classify(object obj) => obj switch
{
    int i when i > 0  => $"{i} is a positive integer",
    int i             => $"{i} is zero or negative",
    string s          => $"\"{s}\" is a string of length {s.Length}",
    null              => "It's null!",
    _                 => $"Unknown type: {obj.GetType().Name}"
};
```

**Expected Output:**
```
42 is a positive integer
-5 is zero or negative
"hello" is a string of length 5
It's null!
```

Implement in `PatternMatchingAndSwitch.cs`.

### Task 2: String Handling
Compare string interpolation, verbatim strings, and `StringBuilder`.

```csharp
// Interpolation
var greeting = $"Hello, {name}!";

// Verbatim string (preserves backslashes)
var path = @"C:\Users\LeboK\Documents";

// StringBuilder for large concatenations
var sb = new StringBuilder();
for (int i = 0; i < 10000; i++) sb.Append(i);
```

**Benchmark your results** — `StringBuilder` should be dramatically faster for large concatenations. Document the timing difference.

Implement in `StringHandling.cs`.
