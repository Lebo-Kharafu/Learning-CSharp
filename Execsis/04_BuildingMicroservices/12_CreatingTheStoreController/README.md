# 12 — Creating the StoreController

## What's Expected

Expose Store endpoints with proper HTTP conventions and API versioning.

### Task 1: StoreController
Build GET and POST endpoints for the store.

| Method | Route | Description |
|--------|-------|-------------|
| GET | `/api/v1/store` | List all products |
| GET | `/api/v1/store/{id}` | Get product details |
| POST | `/api/v1/store/purchase` | Purchase a product |

**Expected Responses:**
```
GET  /api/v1/store     → 200 OK + [product list]
GET  /api/v1/store/1   → 200 OK + { product }
POST /api/v1/store/purchase {productId: 1, quantity: 2}
                       → 200 OK + "Purchase successful"
POST /api/v1/store/purchase {productId: 1, quantity: 999}
                       → 400 Bad Request + "Insufficient stock"
```

Implement in `StoreController.cs`.

### Task 2: Route Versioning
Add version-based routing.

```csharp
[ApiController]
[Route("api/v1/[controller]")]
public class StoreController : ControllerBase { ... }
```

This enables future versions (`/api/v2/store`) without breaking existing clients.

Document in `RouteVersioning.md`.
