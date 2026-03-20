# 07 — Classes and Structs

## What's Expected

Build the same data model as both a `class` and a `struct`, then observe the fundamental difference in copy behaviour.

### Task 1: Person Class
Build a `Person` class.

```csharp
var p = new Person("Alice", 30);
p.Introduce();
```

**Expected Output:**
```
Hi, I'm Alice and I'm 30 years old.
```

Implement in `PersonClass.cs`.

### Task 2: Person Struct
Recreate `Person` as a `struct` and demonstrate the copy-behaviour difference:

```csharp
var p1 = new PersonStruct("Alice", 30);
var p2 = p1;             // copy
p2.Name = "Bob";

Console.WriteLine(p1.Name); // Alice — struct copied independently
Console.WriteLine(p2.Name); // Bob
```

**Expected Output:**
```
p1.Name = Alice   ← unchanged (struct = value type)
p2.Name = Bob
```

Compare this to the class version where both would show "Bob". Implement in `PersonStruct.cs`.
