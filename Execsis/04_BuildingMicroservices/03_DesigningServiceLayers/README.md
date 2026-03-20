# 03 — Designing the Service Layers

## What's Expected

Apply the layered architecture pattern — separate concerns into Repository, Service, and Controller layers.

### Task 1: Layer Responsibilities
Define and document each layer:

| Layer | Responsibility | Example |
|-------|---------------|---------|
| **Repository** | Data access (EF Core) | `IAccountRepo` → `AccountRepo` |
| **Service** | Business logic | `IAccountService` → `AccountService` |
| **Controller** | HTTP handling | `AccountController` |

Each layer should **only depend on the layer directly below it** (Controller → Service → Repository).

Document in `LayerResponsibilities.md`.

### Task 2: Interface Contracts
Define the interfaces before implementing them.

```csharp
public interface IAccountRepo
{
    Task<Account?> GetByIdAsync(int id);
    Task<Account?> GetByEmailAsync(string email);
    Task<Account> CreateAsync(Account account);
    Task UpdateAsync(Account account);
    Task DeleteAsync(int id);
}

public interface IAccountService
{
    Task<Account> RegisterAsync(string email, string password);
    Task<string> LoginAsync(string email, string password); // returns JWT
}
```

Implement the interfaces in `InterfaceContracts.cs`.
