# 20 — Threading and Asynchronous Tasks

## What's Expected

Write non-blocking code using `async`/`await` and run operations in parallel with `Task.WhenAll`.

### Task 1: Async/Await with Cancellation
Simulate a slow API call and support cancellation.

```csharp
using var cts = new CancellationTokenSource(TimeSpan.FromSeconds(3));

try
{
    var result = await CallSlowApiAsync(cts.Token);
    Console.WriteLine($"Result: {result}");
}
catch (OperationCanceledException)
{
    Console.WriteLine("Request was cancelled after 3 seconds.");
}
```

**Expected Output (if completed):**
```
Calling API... please wait.
Result: { data: "success" }
```

**Expected Output (if cancelled):**
```
Calling API... please wait.
Request was cancelled after 3 seconds.
```

Implement in `AsyncAwaitDemo.cs`.

### Task 2: Task.WhenAll
Run three async operations concurrently and collect results.

```csharp
var tasks = new[]
{
    FetchDataAsync("Service A", 1000),
    FetchDataAsync("Service B", 2000),
    FetchDataAsync("Service C", 1500),
};

var results = await Task.WhenAll(tasks);
```

**Expected Output:**
```
All 3 tasks completed in ~2 seconds (not 4.5 seconds!)
Service A: OK (1.0s)
Service B: OK (2.0s)
Service C: OK (1.5s)
```

Implement in `TaskWhenAllDemo.cs`.
