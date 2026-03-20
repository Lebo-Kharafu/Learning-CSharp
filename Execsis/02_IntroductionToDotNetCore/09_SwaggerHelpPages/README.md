# 09 — Help Pages with Swagger

## What's Expected

Auto-generate interactive API documentation using Swagger/OpenAPI.

### Task 1: Swagger Setup
Add Swashbuckle and verify the Swagger UI loads.

```bash
dotnet add package Swashbuckle.AspNetCore
```

```csharp
// Program.cs
builder.Services.AddSwaggerGen();
// ...
app.UseSwagger();
app.UseSwaggerUI();
```

**Expected Output (browser):**
Navigate to `https://localhost:5001/swagger` and see all your endpoints listed with "Try it out" buttons.

Document in `SwaggerSetup.md`.

### Task 2: XML Comments and Response Types
Annotate endpoints to enrich the Swagger docs.

```csharp
/// <summary>
/// Gets a book by its ID.
/// </summary>
/// <param name="id">The book ID</param>
/// <returns>The matching book</returns>
/// <response code="200">Returns the book</response>
/// <response code="404">Book not found</response>
[HttpGet("{id}")]
[ProducesResponseType(typeof(Book), 200)]
[ProducesResponseType(404)]
public IActionResult GetById(int id) { ... }
```

**Expected Result:** Swagger UI shows the response schema, status codes, and parameter descriptions.

Document in `XmlCommentsAndResponseTypes.md`.
