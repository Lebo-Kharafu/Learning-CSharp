# 03 — Tooling

## What's Expected

Become comfortable with the `dotnet` CLI and project-level configuration for code style and analysis.

### Task 1: Dotnet CLI Commands
Practice these 5 commands and document what each does:

| Command | What It Does |
|---------|-------------|
| `dotnet new console` | Creates a new console application |
| `dotnet build` | Compiles the project |
| `dotnet run` | Builds and runs the project |
| `dotnet test` | Runs unit tests |
| `dotnet publish` | Packages the app for deployment |

**Example:**
```bash
dotnet new console -n ToolingDemo
cd ToolingDemo
dotnet run
```

**Expected Output:**
```
Hello, World!
```

Save your notes in `DotNetCliCommands.md`.

### Task 2: EditorConfig & Code Analysis
Configure the `.editorconfig` file in this folder to enforce coding style rules. Then enable code analysis warnings in your project:

```xml
<!-- In your .csproj -->
<PropertyGroup>
  <EnableNETAnalyzers>true</EnableNETAnalyzers>
  <AnalysisLevel>latest</AnalysisLevel>
</PropertyGroup>
```

Try intentionally violating a rule (e.g., naming convention) and observe the warning.
