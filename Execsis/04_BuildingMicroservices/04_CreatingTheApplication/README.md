# 04 — Creating the Application

## What's Expected

Configure `Program.cs` as the composition root — DI, middleware, and health checks.

### Task 1: Program Setup
Set up the application entry point with all wiring.

```csharp
var builder = WebApplication.CreateBuilder(args);

// DI registration
builder.Services.AddScoped<IAccountRepo, AccountRepo>();
builder.Services.AddScoped<IAccountService, AccountService>();
builder.Services.AddControllers();
builder.Services.AddHealthChecks();

var app = builder.Build();

// Middleware pipeline
app.UseHttpsRedirection();
app.UseAuthorization();
app.MapControllers();
app.MapHealthChecks("/health");

app.Run();
```

Document in `ProgramSetup.md`.

### Task 2: Health Checks
Add health check endpoints to each service.

```csharp
builder.Services.AddHealthChecks()
    .AddCheck("database", new SqliteHealthCheck(connectionString));
```

**Expected Output:**
```bash
GET /health → 200 OK
{
  "status": "Healthy",
  "checks": [
    { "name": "database", "status": "Healthy" }
  ]
}
```

Document in `HealthChecks.md`.
