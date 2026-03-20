# 06 — Building the AccountRepo

## What's Expected

Implement the data access layer for user accounts using EF Core.

### Task 1: AccountRepo Implementation
Implement `IAccountRepo` with full CRUD operations.

```csharp
public class AccountRepo : IAccountRepo
{
    private readonly AppDbContext _db;

    public async Task<Account?> GetByIdAsync(int id)
        => await _db.Accounts.FindAsync(id);

    public async Task<Account> CreateAsync(Account account)
    {
        _db.Accounts.Add(account);
        await _db.SaveChangesAsync();
        return account;
    }
    // ... Update, Delete
}
```

Implement in `AccountRepo.cs`.

### Task 2: AccountRepo Tests
Test with an in-memory EF Core database.

```csharp
[Fact]
public async Task CreateAsync_AddsAccountToDatabase()
{
    using var db = new AppDbContext(InMemoryOptions());
    var repo = new AccountRepo(db);

    var account = await repo.CreateAsync(new Account { Email = "test@test.com" });

    Assert.NotEqual(0, account.Id);
    Assert.Equal("test@test.com", (await repo.GetByIdAsync(account.Id))?.Email);
}
```

**Expected Output:**
```
Passed!  - Failed: 0, Passed: 5, Skipped: 0
```

Implement in `AccountRepoTests.cs`.
