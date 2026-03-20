# 13 — Iterators and LINQ

## What's Expected

Learn lazy evaluation with `yield return` and master LINQ for querying data.

### Task 1: Fibonacci Iterator
Use `yield return` to create an infinite Fibonacci sequence.

```csharp
foreach (var n in Fibonacci().Take(8))
    Console.Write($"{n} ");
```

**Expected Output:**
```
0 1 1 2 3 5 8 13
```

Implement in `FibonacciIterator.cs`.

### Task 2: LINQ Queries
Write 5 LINQ queries against a list of objects. Given a list of students:

```csharp
var students = new List<Student>
{
    new("Alice", 90, "Science"),
    new("Bob", 75, "Arts"),
    new("Charlie", 85, "Science"),
    new("Diana", 92, "Arts"),
    new("Eve", 60, "Science"),
};
```

| Query | Description | Expected Output |
|-------|------------|-----------------|
| Filter | Students scoring > 80 | Alice, Charlie, Diana |
| Project | Names only | Alice, Bob, Charlie, Diana, Eve |
| Sort | By score descending | Diana(92), Alice(90), Charlie(85)… |
| Group | By department | Science: 3, Arts: 2 |
| Aggregate | Average score | 80.4 |

Implement in `LinqQueries.cs`.
