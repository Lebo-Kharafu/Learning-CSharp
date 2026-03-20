# 02 — .NET Standard

## What's Expected

Understand the relationship between .NET Standard, .NET Framework, and .NET Core — and when to use each.

### Task 1: Standard vs Framework vs Core
Write a comparison in your own words covering:
- What each one is and its purpose
- Key differences in portability and platform support
- When you would choose one over another

Save in `StandardVsFrameworkVsCore.md`.

### Task 2: Class Library Demo
Create a .NET Standard class library and reference it from a console app.

```bash
dotnet new classlib -n MyLibrary --framework netstandard2.0
dotnet new console -n MyConsoleApp
dotnet add MyConsoleApp reference MyLibrary
```

**Example — MyLibrary/Greeter.cs:**
```csharp
public class Greeter
{
    public static string Greet(string name) => $"Hello, {name}!";
}
```

**Example — MyConsoleApp/Program.cs:**
```csharp
Console.WriteLine(Greeter.Greet("World"));
```

**Expected Output:**
```
Hello, World!
```
