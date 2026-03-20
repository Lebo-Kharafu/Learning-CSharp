# 14 — Creating the DeliveryController

## What's Expected

Build endpoints for delivery record management with proper error responses.

### Task 1: DeliveryController
Create endpoints to create and query delivery records.

| Method | Route | Description |
|--------|-------|-------------|
| POST | `/api/delivery` | Create a delivery record |
| GET | `/api/delivery/{orderId}` | Query delivery status |

**Expected Responses:**
```
POST /api/delivery { orderId: "ORD-001", productId: 1, address: "123 Main St" }
→ 201 Created + { "deliveryId": 1, "status": "Pending" }

GET /api/delivery/ORD-001
→ 200 OK + { "orderId": "ORD-001", "status": "Shipped", "estimatedArrival": "..." }
```

Implement in `DeliveryController.cs`.

### Task 2: Problem Details
Return RFC 7807 problem details for missing orders.

```
GET /api/delivery/NONEXISTENT
→ 404 Not Found
{
  "type": "https://tools.ietf.org/html/rfc7231#section-6.5.4",
  "title": "Not Found",
  "status": 404,
  "detail": "No delivery found for order ID: NONEXISTENT"
}
```

Document in `ProblemDetails.md`.
