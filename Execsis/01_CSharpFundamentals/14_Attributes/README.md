# 14 — Attributes

## What's Expected

Understand how metadata is attached to code via attributes — both custom and built-in.

### Task 1: Custom Attribute
Create a custom `[Author]` attribute and read it at runtime via reflection.

```csharp
[AttributeUsage(AttributeTargets.Class)]
public class AuthorAttribute : Attribute
{
    public string Name { get; }
    public AuthorAttribute(string name) => Name = name;
}

[Author("Lebo")]
public class MyService { }
```

**Expected Output:**
```
MyService was written by: Lebo
```

Implement in `CustomAttribute.cs`.

### Task 2: Built-In Attributes
Demonstrate at least three built-in attributes and explain each:

| Attribute | Effect |
|-----------|--------|
| `[Obsolete("Use NewMethod")]` | Compiler warning when used |
| `[Serializable]` | Marks a class for serialization |
| `[Required]` | Model validation — field must have a value |

**Expected Output (compiler):**
```
warning CS0618: 'OldMethod' is obsolete: 'Use NewMethod instead'
```

Implement in `BuiltInAttributes.cs`.
