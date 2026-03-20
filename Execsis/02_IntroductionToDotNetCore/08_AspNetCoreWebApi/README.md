# 08 — ASP.NET Core Web API

## What's Expected

Build a proper RESTful API following HTTP conventions for status codes and resource routes.

### Task 1: RESTful Books API
Build a complete CRUD API for a "Books" resource.

| Method | Route | Status | Description |
|--------|-------|--------|-------------|
| GET | `/api/books` | 200 OK | List all books |
| GET | `/api/books/{id}` | 200 / 404 | Get one book |
| POST | `/api/books` | 201 Created | Create a book |
| PUT | `/api/books/{id}` | 204 / 404 | Update a book |
| DELETE | `/api/books/{id}` | 204 / 404 | Delete a book |

**Example — POST Request:**
```json
POST /api/books
{ "title": "C# in Depth", "author": "Jon Skeet", "price": 45.99 }
```

**Expected Response:**
```
201 Created
Location: /api/books/1
{ "id": 1, "title": "C# in Depth", "author": "Jon Skeet", "price": 45.99 }
```

Implement in `RestfulBooksApi.cs`.

### Task 2: Model Validation
Return `400 Bad Request` with structured validation errors.

**Example — Invalid POST:**
```json
POST /api/books
{ "title": "", "price": -5 }
```

**Expected Response:**
```json
400 Bad Request
{
  "type": "https://tools.ietf.org/html/rfc7231#section-6.5.1",
  "title": "One or more validation errors occurred.",
  "errors": {
    "Title": ["The Title field is required."],
    "Price": ["Price must be a positive number."]
  }
}
```

Implement in `ModelValidation.cs`.
