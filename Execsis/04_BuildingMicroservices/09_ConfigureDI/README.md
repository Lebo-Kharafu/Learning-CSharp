# 09 — Configure DI for WizardEmporium.User

## What's Expected

Wire everything together using ASP.NET Core's built-in dependency injection container.

### Task 1: DI Registration
Register services with appropriate lifetimes.

```csharp
// Program.cs
builder.Services.AddDbContext<AppDbContext>();           // Scoped
builder.Services.AddScoped<IAccountRepo, AccountRepo>(); // Scoped (matches DbContext)
builder.Services.AddScoped<IAccountService, AccountService>(); // Scoped
builder.Services.AddSingleton<ITokenService, JwtTokenService>(); // Singleton (stateless)
```

| Lifetime | When to Use |
|----------|------------|
| **Singleton** | Stateless services, caches, configuration |
| **Scoped** | Per-request services (DbContext, repos) |
| **Transient** | Lightweight, stateless utilities |

Document in `DiRegistration.md`.

### Task 2: DI Integration Test
Verify the container resolves everything correctly.

```csharp
[Fact]
public void ServiceProvider_ResolvesIAccountService()
{
    using var factory = new WebApplicationFactory<Program>();
    using var scope = factory.Services.CreateScope();

    var service = scope.ServiceProvider.GetRequiredService<IAccountService>();

    Assert.NotNull(service);
    Assert.IsType<AccountService>(service);
}
```

**Expected Output:**
```
Passed!  - Failed: 0, Passed: 2, Skipped: 0
```

Implement in `DiIntegrationTest.cs`.
