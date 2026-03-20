# 03 — The Garbage Collector

## What's Expected

Understand how the .NET GC works with generational collection and object promotion.

### Task 1: GC Generations Demo
Write code demonstrating the three GC generations.

```csharp
var obj = new byte[1024]; // Gen 0
GC.Collect(0);            // Survives → promoted to Gen 1
GC.Collect(1);            // Survives → promoted to Gen 2

Console.WriteLine($"Generation: {GC.GetGeneration(obj)}"); // 2
```

**Expected Output:**
```
Before any GC: Generation 0
After Gen 0 collect: Generation 1
After Gen 1 collect: Generation 2
Gen 0 collections: 1
Gen 1 collections: 1
Gen 2 collections: 0
```

Implement in `GcGenerationsDemo.cs`.

### Task 2: Object Promotion
Use `GC.Collect()` in a test to observe objects being promoted across generations.

**Expected Output:**
```
Short-lived objects: collected in Gen 0 (never promoted)
Long-lived objects: promoted to Gen 2 after surviving 2 collections
Total Gen 0 collections: 3
Total Gen 1 collections: 2
Total Gen 2 collections: 1
```

> ⚠️ Never call `GC.Collect()` in production code — this is for learning only.

Implement in `ObjectPromotion.cs`.
