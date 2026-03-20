# Execsis — C# & .NET Learning Scaffold

A hands-on, structured learning project that tracks the [C# & .NET Learning Checklist](../csharp_learning_checklist.md). Each section maps to a real-world skill area and contains focused tasks you must implement yourself.

---

## Prerequisites

Before you begin, make sure the following are installed on your machine:

| Tool | Minimum Version | Download |
|---|---|---|
| [.NET SDK](https://dotnet.microsoft.com/download) | 8.0+ | dotnet.microsoft.com |
| [Visual Studio](https://visualstudio.microsoft.com/) **or** [VS Code](https://code.visualstudio.com/) | VS 2022 / VS Code latest | — |
| [C# Dev Kit](https://marketplace.visualstudio.com/items?itemName=ms-dotnettools.csdevkit) (VS Code only) | latest | VS Code Extensions |
| [Docker Desktop](https://www.docker.com/products/docker-desktop/) | 24+ | (Section 4 only) |
| [Git](https://git-scm.com/) | any | git-scm.com |

Verify your setup:

```bash
dotnet --version   # should print 8.x.x or higher
git --version
```

---

## Opening the Project

### Visual Studio 2022
1. Open **`Execsis.sln`** via **File → Open → Project/Solution**.
2. Each topic folder is its own project — right-click any project in the Solution Explorer and choose **Set as Startup Project** to run it.

### VS Code
1. Open the **`Execsis`** root folder: `File → Open Folder`.
2. The C# Dev Kit will auto-detect `.csproj` files in each topic folder.
3. Use the **Run and Debug** panel (`Ctrl+Shift+D`) or the terminal to run individual projects.

---

## How to Run a Project

Each topic sub-folder that contains a `.csproj` can be run independently.

### Using the .NET CLI (recommended)

```bash
# Navigate into the specific topic folder first
cd 01_CSharpFundamentals/04_YourFirstCSharpProgram

# Run the project
dotnet run

# Run all tests (if the folder is a test project)
dotnet test
```

### Using Visual Studio
- Right-click the project → **Set as Startup Project** → press **F5** (Debug) or **Ctrl+F5** (Run without debug).

### Using VS Code
- Open the integrated terminal (`Ctrl+\``) and use `dotnet run` from inside the project folder.
- Alternatively, use the **Run** button that appears above `static void Main` when C# Dev Kit is installed.

---

## How to Complete a Task

Every topic folder follows the same pattern:

```
TopicFolder/
├── README.md          ← Read this first — explains the task, expected output, and hints
├── Program.cs         ← Entry point; contains // TODO comments to guide your work
├── *.cs               ← Supporting files; also contain // TODO comments where applicable
└── *.csproj           ← Project file (auto-managed, no edits needed)
```

**Workflow for each task:**

1. **Read the `README.md`** in the topic folder to understand what you need to build.
2. **Open the `.cs` files** and look for `// TODO` comments — these are your implementation prompts.
3. **Implement** the required code.
4. **Run** the project with `dotnet run` and verify the output matches the expected output in the README.
5. **Check off** the corresponding item in [`csharp_learning_checklist.md`](../csharp_learning_checklist.md).

---

## Project Structure

```
Execsis/
├── Execsis.sln
├── README.md                          ← You are here
│
├── 01_CSharpFundamentals/             ← Section 1 (24 topics)
│   ├── 01_IntroductionToCSharp/
│   ├── 02_DotNetStandard/
│   ├── 03_Tooling/
│   ├── 04_YourFirstCSharpProgram/
│   ├── 05_LanguageBasicsPart1/
│   ├── 06_Types/
│   ├── 07_ClassesAndStructs/
│   ├── 08_ObjectOrientation/
│   ├── 09_ComplexTypes/
│   ├── 10_LanguageBasicsPart2/
│   ├── 11_Events/
│   ├── 12_Generics/
│   ├── 13_IteratorsAndLinq/
│   ├── 14_Attributes/
│   ├── 15_Lambdas/
│   ├── 16_Reflection/
│   ├── 17_ErrorHandling/
│   ├── 18_RetrievingAndModifyingData/
│   ├── 19_Serialization/
│   ├── 20_ThreadingAndAsync/
│   ├── 21_Assemblies/
│   ├── 22_FileSystem/
│   ├── 23_ObjectLifecycleAndMemory/
│   └── 24_IntroductionToTesting/
│
├── 02_IntroductionToDotNetCore/       ← Section 2 (10 topics)
│   ├── 01_IntroductionToDotNetCore/
│   ├── 02_NuGet/
│   ├── 03_EntityFrameworkCore/
│   ├── 04_TheMvcPattern/
│   ├── 05_Controllers/
│   ├── 06_Views/
│   ├── 07_Models/
│   ├── 08_AspNetCoreWebApi/
│   ├── 09_SwaggerHelpPages/
│   └── 10_UnitTestsForWebApis/
│
├── 03_AdvancedCSharpConcepts/         ← Section 3
│
└── 04_BuildingMicroservices/          ← Section 4 (16 topics — requires Docker)
    ├── 01_Introduction/
    ├── 02_GettingStarted/
    ├── 03_DesigningServiceLayers/
    ├── ...
    └── 16_DockerizeTheMicroservices/
```

---

## Section Overview

### 1 · C# Fundamentals
Core language skills: syntax, types, OOP, generics, LINQ, async/await, error handling, reflection, and testing. Start here if you are new to C#.

### 2 · Introduction to .NET Core
Building real apps: ASP.NET Core, EF Core, MVC, Web APIs, Swagger, and unit testing. Requires a local SQL Server or SQLite instance for the EF Core topics.

### 3 · Advanced C# Concepts
Deep dives into performance, memory management, the garbage collector, benchmarking with BenchmarkDotNet, and advanced async patterns.

### 4 · Building Microservices — WizardEmporium
A guided multi-service project (User, Store, Delivery services + API Gateway). Requires **Docker Desktop**. Run all services together with:

```bash
cd 04_BuildingMicroservices
docker-compose up --build
```

---

## Tips

- **Work in order** — later topics build on concepts from earlier ones.
- **Don't skip the README** inside each folder — it contains the expected output you need to match.
- **Use `dotnet watch run`** during development to auto-reload on file save.
- **Stuck?** The `// TODO` comments include hints. The topic README includes example inputs/outputs and common pitfalls.
- Track your progress in [`csharp_learning_checklist.md`](../csharp_learning_checklist.md).
