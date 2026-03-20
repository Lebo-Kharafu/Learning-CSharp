# 16 — Reflection

## What's Expected

Use reflection to inspect and interact with types at runtime — useful for frameworks, serializers, and plugin systems.

### Task 1: Type Inspection
Inspect a class's properties, methods, and attributes at runtime.

```csharp
var type = typeof(Person);

Console.WriteLine($"Type: {type.Name}");
Console.WriteLine("Properties:");
foreach (var prop in type.GetProperties())
    Console.WriteLine($"  {prop.PropertyType.Name} {prop.Name}");

Console.WriteLine("Methods:");
foreach (var method in type.GetMethods(BindingFlags.Public | BindingFlags.Instance | BindingFlags.DeclaredOnly))
    Console.WriteLine($"  {method.Name}()");
```

**Expected Output:**
```
Type: Person
Properties:
  String Name
  Int32 Age
Methods:
  Introduce()
```

Implement in `TypeInspection.cs`.

### Task 2: Dynamic Invocation
Invoke a method by name using `MethodInfo.Invoke`.

```csharp
var obj = new Calculator();
var method = obj.GetType().GetMethod("Add");
var result = method.Invoke(obj, new object[] { 3, 4 });
Console.WriteLine($"Result: {result}");
```

**Expected Output:**
```
Dynamically invoked Add(3, 4) = 7
```

Implement in `DynamicInvocation.cs`.
