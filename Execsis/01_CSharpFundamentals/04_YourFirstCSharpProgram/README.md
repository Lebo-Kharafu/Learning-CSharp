# 04 — Your First C# Program

## What's Expected

Write your first C# console application and learn to identify the structural parts of a C# program.

### Task 1: Hello World
Write a console app that greets the user by name.

**Example Input:**
```
What is your name? Alice
```

**Expected Output:**
```
Hello, Alice! Welcome to C#.
```

Implement in `HelloWorld.cs`.

### Task 2: Program Anatomy
Take your Hello World program and annotate every structural element:

```csharp
namespace Execsis.YourFirstProgram  // <-- Namespace: organises code
{
    class HelloWorld               // <-- Class: a blueprint/container
    {
        static void Main()        // <-- Method: the entry point
        {
            Console.WriteLine("Hello!"); // <-- Statement: an instruction
        }
    }
}
```

Document your annotations in `ProgramAnatomy.md`.
