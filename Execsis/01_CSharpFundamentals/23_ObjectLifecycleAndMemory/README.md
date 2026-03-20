# 23 — Object Lifecycle and Memory Management

## What's Expected

Understand how .NET manages object lifetimes, and how to release unmanaged resources with `IDisposable`.

### Task 1: IDisposable Demo
Implement `IDisposable` on a class that holds an unmanaged resource (e.g., a file handle or database connection).

```csharp
using (var resource = new ManagedResource("data.log"))
{
    resource.Write("Hello from managed resource!");
} // Dispose() called automatically here

Console.WriteLine("Resource has been disposed.");
```

**Expected Output:**
```
Opening resource: data.log
Writing: Hello from managed resource!
Disposing resource: data.log
Resource has been disposed.
```

Implement in `DisposableDemo.cs`.

### Task 2: Finalizer Demo
Show when the finalizer (`~ClassName`) runs and explain why it should rarely be used.

```csharp
public class FinalizerExample
{
    ~FinalizerExample()
    {
        Console.WriteLine("Finalizer called — GC is cleaning up.");
    }
}

var obj = new FinalizerExample();
obj = null;
GC.Collect();
GC.WaitForPendingFinalizers();
```

**Expected Output:**
```
Object created.
Object set to null.
Forcing GC...
Finalizer called — GC is cleaning up.
```

> ⚠️ Note: Finalizers are non-deterministic — you can't predict exactly when they run. Prefer `IDisposable` for cleanup.

Implement in `FinalizerDemo.cs`.
