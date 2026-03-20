# 05 — Controllers

## What's Expected

Build API controllers with full CRUD endpoints and learn how ASP.NET Core binds request data to method parameters.

### Task 1: API Controller CRUD
Create a controller with all four HTTP verbs.

```csharp
[ApiController]
[Route("api/[controller]")]
public class BooksController : ControllerBase
{
    [HttpGet]        // GET    /api/books
    [HttpGet("{id}")] // GET    /api/books/5
    [HttpPost]       // POST   /api/books
    [HttpPut("{id}")] // PUT    /api/books/5
    [HttpDelete("{id}")] // DELETE /api/books/5
}
```

**Expected Responses:**
```
GET    /api/books     → 200 OK + [list of books]
GET    /api/books/1   → 200 OK + { book }
POST   /api/books     → 201 Created + { new book }
PUT    /api/books/1   → 204 No Content
DELETE /api/books/1   → 204 No Content
GET    /api/books/999 → 404 Not Found
```

Implement in `ApiControllerCrud.cs`.

### Task 2: Parameter Binding
Demonstrate binding from route, query string, and request body.

```csharp
[HttpGet("{id}")]                           // [FromRoute]
public IActionResult Get(int id) { }

[HttpGet]                                    // [FromQuery]
public IActionResult Search([FromQuery] string term) { }

[HttpPost]                                   // [FromBody]
public IActionResult Create([FromBody] BookDto book) { }
```

**Example Requests:**
```
GET  /api/books/5           → id = 5 (from route)
GET  /api/books?term=csharp → term = "csharp" (from query)
POST /api/books (JSON body) → book object (from body)
```

Implement in `ParameterBinding.cs`.
