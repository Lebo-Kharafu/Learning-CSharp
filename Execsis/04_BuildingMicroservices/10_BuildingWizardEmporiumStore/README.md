# 10 — Building WizardEmporium.Store

## What's Expected

Apply the same layered architecture to the Store microservice.

### Task 1: Store Scaffold
Repeat the pattern from the User service:

```
WizardEmporium.Store/
├── Controllers/
│   └── StoreController.cs
├── Services/
│   ├── IStoreService.cs
│   └── StoreService.cs
├── Repositories/
│   ├── IStoreRepo.cs
│   └── StoreRepo.cs
├── Models/
│   └── Product.cs
├── Data/
│   └── StoreDbContext.cs
└── Program.cs
```

Document in `StoreScaffold.md`.

### Task 2: Store Migrations
Create EF Core migrations and seed sample data.

```csharp
protected override void OnModelCreating(ModelBuilder builder)
{
    builder.Entity<Product>().HasData(
        new Product { Id = 1, Name = "Wand of Sparks", Price = 50, Stock = 10 },
        new Product { Id = 2, Name = "Potion of Healing", Price = 25, Stock = 100 },
        new Product { Id = 3, Name = "Spell Book", Price = 200, Stock = 5 }
    );
}
```

```bash
dotnet ef migrations add InitialCreate
dotnet ef database update
```

**Expected Output:**
```
SELECt * FROM Products → 3 rows seeded
```

Document in `StoreMigrations.md`.
