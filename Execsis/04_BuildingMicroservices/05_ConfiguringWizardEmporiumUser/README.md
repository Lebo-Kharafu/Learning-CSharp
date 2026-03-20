# 05 — Configuring WizardEmporium.User

## What's Expected

Use ASP.NET Core's configuration system with strongly-typed options and startup validation.

### Task 1: AppSettings
Configure the User service with environment-specific settings.

```json
// appsettings.json
{
  "ConnectionStrings": {
    "DefaultConnection": "Data Source=user.db"
  },
  "JwtSettings": {
    "Secret": "your-secret-key-here",
    "Issuer": "WizardEmporium",
    "ExpiryMinutes": 60
  }
}
```

Document setup in `AppSettings.md`.

### Task 2: Strongly-Typed Options
Bind configuration to a C# class and validate at startup.

```csharp
public class JwtSettings
{
    [Required]
    public string Secret { get; set; } = string.Empty;
    public string Issuer { get; set; } = "WizardEmporium";
    public int ExpiryMinutes { get; set; } = 60;
}

// Registration
builder.Services.AddOptions<JwtSettings>()
    .BindConfiguration("JwtSettings")
    .ValidateDataAnnotations()
    .ValidateOnStart(); // Fails fast if misconfigured
```

**Expected Output (missing Secret):**
```
Unhandled exception: OptionsValidationException:
DataAnnotation validation failed for 'JwtSettings':
The Secret field is required.
```

Implement in `StronglyTypedOptions.cs`.
