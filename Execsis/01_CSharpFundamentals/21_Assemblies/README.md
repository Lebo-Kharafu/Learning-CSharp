# 21 — Assemblies

## What's Expected

Understand how C# code is compiled into assemblies (.dll / .exe) and how projects reference each other.

### Task 1: Project Reference Demo
Create two projects and reference one from the other.

```bash
dotnet new classlib -n Execsis.SharedLib
dotnet new console -n Execsis.ConsoleApp
dotnet add Execsis.ConsoleApp reference Execsis.SharedLib
```

Put a public class in the library, call it from the console app, and run it.

**Expected Output:**
```
Calling SharedLib: Hello from the shared library!
```

Document your steps in `ProjectReferenceDemo.md`.

### Task 2: Assembly Metadata
Inspect the running assembly at runtime.

```csharp
var assembly = Assembly.GetExecutingAssembly();
Console.WriteLine($"Name: {assembly.GetName().Name}");
Console.WriteLine($"Version: {assembly.GetName().Version}");
Console.WriteLine($"Location: {assembly.Location}");
```

**Expected Output:**
```
Name: Execsis.ConsoleApp
Version: 1.0.0.0
Location: C:\...\bin\Debug\net8.0\Execsis.ConsoleApp.dll
```

Implement in `AssemblyMetadata.cs`.
