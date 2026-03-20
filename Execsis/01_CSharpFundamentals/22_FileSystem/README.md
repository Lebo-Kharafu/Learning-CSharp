# 22 — File System

## What's Expected

Read and write files, scan directories, and handle I/O errors gracefully.

### Task 1: Directory Scanner
Write a program that reads all `.txt` files in a directory, counts lines in each, and writes a summary.

Given a directory with:
```
notes.txt      (15 lines)
readme.txt     (42 lines)
data.txt       (100 lines)
```

**Expected Output (console + summary.txt):**
```
Scanning: ./sample_files/
  notes.txt — 15 lines
  readme.txt — 42 lines
  data.txt — 100 lines
Total: 3 files, 157 lines
Summary written to summary.txt
```

Implement in `DirectoryScanner.cs`.

### Task 2: Streams and Paths
Practice `FileStream`, `StreamReader`, and `Path` utilities. Handle missing files gracefully.

```csharp
var path = Path.Combine("data", "config.txt");
Console.WriteLine($"Full path: {Path.GetFullPath(path)}");
Console.WriteLine($"Extension: {Path.GetExtension(path)}");

try
{
    using var reader = new StreamReader(path);
    Console.WriteLine(reader.ReadToEnd());
}
catch (FileNotFoundException)
{
    Console.WriteLine($"File not found: {path}");
}
```

**Expected Output (file missing):**
```
Full path: C:\...\data\config.txt
Extension: .txt
File not found: data\config.txt
```

Implement in `StreamsAndPaths.cs`.
