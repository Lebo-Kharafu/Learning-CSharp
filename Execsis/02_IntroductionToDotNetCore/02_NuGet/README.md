# 02 — NuGet

## What's Expected

Manage third-party dependencies with NuGet — both consuming and creating packages.

### Task 1: Package Management
Add a NuGet package via CLI and pin it to a specific version.

```bash
dotnet add package Newtonsoft.Json --version 13.0.3
```

Verify it appears in your `.csproj`:
```xml
<PackageReference Include="Newtonsoft.Json" Version="13.0.3" />
```

Then use it:
```csharp
var json = JsonConvert.SerializeObject(new { Name = "Alice" });
Console.WriteLine(json);
```

**Expected Output:**
```
{"Name":"Alice"}
```

Document in `PackageManagement.md`.

### Task 2: Create a Local Package
Pack your own NuGet package and use it in another project.

```bash
dotnet pack --configuration Release
dotnet nuget add source ./nupkgs --name LocalFeed
dotnet add package MyLocalPackage --source LocalFeed
```

**Expected Output:**
```
Successfully created package 'MyLocalPackage.1.0.0.nupkg'
Package installed successfully.
```

Document in `CreateLocalPackage.md`.
