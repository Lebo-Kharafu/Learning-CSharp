# 06 — Optimising an Existing Application

## What's Expected

Apply profiling skills to find and fix real performance issues, then prove the improvement.

### Task 1: Profile and Fix
Take a slow sample application, identify the bottleneck, fix it, and measure the improvement.

**Workflow:**
1. **Baseline** — Measure current performance (response time, memory usage)
2. **Profile** — Use tools from the previous topic to find the hot spot
3. **Fix** — Apply an optimisation (caching, algorithm change, reducing allocations)
4. **Measure** — Compare before/after

**Expected Outcome:**
```
Before: Average response time 850ms, 50MB allocated per request
After:  Average response time 120ms, 8MB allocated per request
Improvement: 7x faster, 6x less memory
```

Document in `ProfileAndFix.md`.

### Task 2: Response Caching
Add caching to an ASP.NET Core endpoint and prove the latency reduction.

```csharp
[HttpGet]
[ResponseCache(Duration = 60)]
public IActionResult GetProducts() { ... }
```

Or use Output Caching (ASP.NET Core 7+):
```csharp
builder.Services.AddOutputCache();
app.UseOutputCache();

app.MapGet("/products", () => GetProducts())
   .CacheOutput(p => p.Expire(TimeSpan.FromMinutes(1)));
```

**Expected Outcome:**
```
First request:  250ms (cache miss)
Second request:   3ms (cache hit)
```

Document in `ResponseCaching.md`.
