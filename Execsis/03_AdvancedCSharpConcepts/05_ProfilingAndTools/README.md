# 05 — Profiling and Tools

## What's Expected

Use profiling tools to find memory and CPU bottlenecks in real applications.

### Task 1: Memory Profiling
Profile a sample app using dotMemory or Visual Studio Diagnostics Tools.

**Steps:**
1. Open your app in Visual Studio
2. Go to **Debug → Performance Profiler → .NET Object Allocation Tracking**
3. Run the app and perform typical operations
4. Stop profiling and review the results

**What to look for:**
- Top memory-consuming types
- Objects that live longer than expected (Gen 2 survivors)
- Potential memory leaks (growing object counts)

Document your findings with screenshots in `MemoryProfiling.md`.

### Task 2: CPU Tracing
Capture a CPU trace and analyse it.

```bash
dotnet tool install -g dotnet-trace
dotnet trace collect --process-id <PID> --duration 00:00:10
```

Open the `.nettrace` file in PerfView or SpeedScope and identify:
- The hottest method (most CPU time)
- The deepest call stack
- Any unexpected methods consuming time

Document your findings in `CpuTracing.md`.
