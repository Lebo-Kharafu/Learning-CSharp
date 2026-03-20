# 02 — Benchmarking and Metrics

## What's Expected

Use BenchmarkDotNet for rigorous, repeatable performance measurements.

### Task 1: BenchmarkDotNet Setup
Benchmark two competing implementations.

```csharp
[MemoryDiagnoser]
public class StringBenchmarks
{
    [Benchmark]
    public string Concatenation()
    {
        string s = "";
        for (int i = 0; i < 100; i++) s += i;
        return s;
    }

    [Benchmark]
    public string StringBuilderApproach()
    {
        var sb = new StringBuilder();
        for (int i = 0; i < 100; i++) sb.Append(i);
        return sb.ToString();
    }
}
```

```bash
dotnet run -c Release
```

**Expected Output (partial):**
```
|              Method |       Mean |   Gen0 | Allocated |
|-------------------- |-----------:|-------:|----------:|
|       Concatenation | 5,234.2 ns | 3.2000 |   13616 B |
| StringBuilderAppr.  |   523.1 ns | 0.1500 |     640 B |
```

Implement in `BenchmarkDotNetSetup.cs`.

### Task 2: Interpreting Reports
Read a BenchmarkDotNet report and identify:
- **Mean** — average execution time
- **StdDev** — consistency of measurements
- **Gen0/Gen1/Gen2** — GC pressure
- **Allocated** — total memory allocated

Document your findings in `InterpretingReports.md`.
