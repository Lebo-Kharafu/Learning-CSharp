# 07 — Building the AccountService

## What's Expected

Implement the business logic layer — password hashing, validation, and dependency on abstractions only.

### Task 1: AccountService Implementation
Implement registration and login with business rules.

```csharp
public class AccountService : IAccountService
{
    private readonly IAccountRepo _repo; // depends on interface, not concrete

    public async Task<Account> RegisterAsync(string email, string password)
    {
        if (await _repo.GetByEmailAsync(email) != null)
            throw new InvalidOperationException("Email already registered");

        var account = new Account
        {
            Email = email,
            PasswordHash = BCrypt.Net.BCrypt.HashPassword(password)
        };

        return await _repo.CreateAsync(account);
    }
}
```

Implement in `AccountService.cs`.

### Task 2: AccountService Tests
Unit test each business rule with a mocked repository.

```csharp
[Fact]
public async Task RegisterAsync_DuplicateEmail_ThrowsException()
{
    var mockRepo = new Mock<IAccountRepo>();
    mockRepo.Setup(r => r.GetByEmailAsync("used@test.com"))
        .ReturnsAsync(new Account());

    var service = new AccountService(mockRepo.Object);

    await Assert.ThrowsAsync<InvalidOperationException>(
        () => service.RegisterAsync("used@test.com", "password"));
}
```

**Expected Output:**
```
Passed!  - Failed: 0, Passed: 4, Skipped: 0
```

Implement in `AccountServiceTests.cs`.
