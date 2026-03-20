# 01 — Introduction to .NET Core

## What's Expected

Understand why .NET Core exists and get your first ASP.NET Core project running.

### Task 1: Core vs Framework
Write a comparison covering:

| Aspect | .NET Framework | .NET Core |
|--------|---------------|-----------|
| Platform | Windows only | Cross-platform |
| Performance | Good | Excellent |
| Deployment | Machine-wide | Self-contained or framework-dependent |
| Open Source | Partially | Fully |

List **3 reasons** to choose .NET Core for a new project. Save in `CoreVsFramework.md`.

### Task 2: Web API Scaffold
Create your first ASP.NET Core Web API:

```bash
dotnet new webapi -n MyFirstApi
cd MyFirstApi
dotnet run
```

Explore the generated files and note the purpose of each:
- `Program.cs` — App entry point and middleware config
- `Controllers/` — API endpoint definitions
- `appsettings.json` — Configuration
- `*.csproj` — Project definition

**Expected Output (browser/curl):**
```
GET https://localhost:5001/weatherforecast
→ [{"date":"2026-03-20","temperatureC":25, ...}]
```

Document in `WebApiScaffold.md`.
