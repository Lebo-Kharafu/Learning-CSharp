# 08 — AccountController Setup

## What's Expected

Build the HTTP layer for user registration and login, secured with JWT.

### Task 1: AccountController
Create register and login endpoints with proper HTTP status codes.

```csharp
[ApiController]
[Route("api/[controller]")]
public class AccountController : ControllerBase
{
    [HttpPost("register")]
    public async Task<IActionResult> Register(RegisterDto dto)
    {
        var account = await _service.RegisterAsync(dto.Email, dto.Password);
        return CreatedAtAction(nameof(GetById), new { id = account.Id }, account);
    }

    [HttpPost("login")]
    public async Task<IActionResult> Login(LoginDto dto)
    {
        var token = await _service.LoginAsync(dto.Email, dto.Password);
        return Ok(new { Token = token });
    }
}
```

**Expected Responses:**
```
POST /api/account/register → 201 Created + account details
POST /api/account/login    → 200 OK + { "token": "eyJ..." }
POST /api/account/register (duplicate) → 400 Bad Request
POST /api/account/login (wrong password) → 401 Unauthorized
```

Implement in `AccountController.cs`.

### Task 2: JWT Authentication
Secure endpoints so only authenticated users can access them.

```bash
# Without token:
GET /api/account/profile → 401 Unauthorized

# With valid token:
GET /api/account/profile -H "Authorization: Bearer eyJ..." → 200 OK

# With expired token:
GET /api/account/profile -H "Authorization: Bearer expired..." → 401 Unauthorized
```

Document in `JwtAuthentication.md`.
