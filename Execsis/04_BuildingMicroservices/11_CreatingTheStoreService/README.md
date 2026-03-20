# 11 — Creating the StoreService

## What's Expected

Implement business logic for product listing, filtering, and inter-service communication.

### Task 1: StoreService Logic
Implement product operations with a stock-check rule.

```csharp
public async Task<PurchaseResult> PurchaseAsync(int productId, int quantity)
{
    var product = await _repo.GetByIdAsync(productId);
    if (product == null) return PurchaseResult.NotFound;
    if (product.Stock < quantity) return PurchaseResult.InsufficientStock;

    product.Stock -= quantity;
    await _repo.UpdateAsync(product);
    return PurchaseResult.Success;
}
```

**Expected Output (unit test):**
```
Purchase 2x Wand of Sparks (stock=10) → Success, Stock=8
Purchase 20x Wand of Sparks (stock=8) → InsufficientStock
Purchase unknown product → NotFound
```

Implement in `StoreService.cs`.

### Task 2: HttpClient Communication
Call the User service to validate ownership.

```csharp
public class UserServiceClient
{
    private readonly HttpClient _httpClient;

    public async Task<bool> ValidateUserAsync(int userId)
    {
        var response = await _httpClient.GetAsync($"/api/account/{userId}");
        return response.IsSuccessStatusCode;
    }
}
```

Document in `HttpClientCommunication.md`.
