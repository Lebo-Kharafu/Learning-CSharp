# 03 — Entity Framework Core

## What's Expected

Set up an ORM (EF Core) to work with a database using C# objects instead of raw SQL.

### Task 1: Setup
Configure EF Core with SQLite, define a `DbContext` and entity classes, and run your first migration.

```bash
dotnet add package Microsoft.EntityFrameworkCore.Sqlite
dotnet add package Microsoft.EntityFrameworkCore.Design
dotnet ef migrations add InitialCreate
dotnet ef database update
```

```csharp
public class AppDbContext : DbContext
{
    public DbSet<Product> Products { get; set; }
    public DbSet<Category> Categories { get; set; }

    protected override void OnConfiguring(DbContextOptionsBuilder options)
        => options.UseSqlite("Data Source=app.db");
}
```

**Expected Output:**
```
Migration 'InitialCreate' created.
Database updated successfully.
```

Document in `Setup.md`.

### Task 2: CRUD Operations
Perform Create, Read, Update, Delete using both LINQ and raw SQL.

```csharp
// LINQ
var products = db.Products.Where(p => p.Price > 10).ToList();

// Raw SQL
var cheap = db.Products.FromSqlRaw("SELECT * FROM Products WHERE Price < {0}", 5).ToList();
```

**Expected Output:**
```
Added: Widget (R25.00)
Query (LINQ): Widget, Gadget
Query (Raw SQL): Pen, Eraser
Updated: Widget → R30.00
Deleted: Eraser
```

Implement in `CrudOperations.cs`.
