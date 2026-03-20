# 04 — Asynchronous Programming

## What's Expected

Go beyond basic `async`/`await` — refactor synchronous code and implement concurrency throttling.

### Task 1: Async Refactor
Take a synchronous I/O-bound method and convert it to `async`.

**Before (blocking):**
```csharp
var data = httpClient.GetStringAsync(url).Result; // blocks the thread!
```

**After (non-blocking):**
```csharp
var data = await httpClient.GetStringAsync(url); // thread is free during wait
```

Verify no thread is blocked using `ThreadPool.GetAvailableThreads()` before and after.

**Expected Output:**
```
Synchronous: Thread blocked for 2000ms
Asynchronous: Thread freed during wait — completed in 2000ms
Available threads before: 32767
Available threads during await: 32767 (unchanged!)
```

Implement in `AsyncRefactor.cs`.

### Task 2: Semaphore Throttle
Limit concurrent async operations using `SemaphoreSlim`.

```csharp
var semaphore = new SemaphoreSlim(5); // max 5 concurrent

async Task ThrottledWorkAsync(int id)
{
    await semaphore.WaitAsync();
    try { await DoWorkAsync(id); }
    finally { semaphore.Release(); }
}

// Launch 20 tasks — only 5 run at a time
await Task.WhenAll(Enumerable.Range(1, 20).Select(ThrottledWorkAsync));
```

**Expected Output:**
```
[00.0s] Starting tasks 1-5 (5 concurrent)
[01.0s] Tasks 1-5 done; starting tasks 6-10
[02.0s] Tasks 6-10 done; starting tasks 11-15
...
All 20 tasks completed. Max concurrent: 5
```

Implement in `SemaphoreThrottle.cs`.
