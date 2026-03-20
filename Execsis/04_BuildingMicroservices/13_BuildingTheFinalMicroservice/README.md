# 13 — Building the Final Microservice

## What's Expected

Scaffold the Delivery microservice following the established pattern.

### Task 1: Delivery Service Scaffold
Create the same layered structure:

```
WizardEmporium.Delivery/
├── Controllers/
│   └── DeliveryController.cs
├── Services/
│   ├── IDeliveryService.cs
│   └── DeliveryService.cs
├── Repositories/
│   ├── IDeliveryRepo.cs
│   └── DeliveryRepo.cs
├── Models/
│   ├── DeliveryRecord.cs
│   └── DeliveryStatus.cs (enum: Pending, Shipped, Delivered)
└── Program.cs
```

Document in `DeliveryServiceScaffold.md`.

### Task 2: Event Subscription
Subscribe to a Store purchase event to trigger deliveries.

**Option A — Direct HTTP:**
```csharp
// StoreService notifies Delivery after purchase
await _httpClient.PostAsJsonAsync(
    "https://localhost:5003/api/delivery",
    new { OrderId = orderId, ProductId = productId }
);
```

**Option B — Message Queue (advanced):**
```csharp
// Publish event
await _messageBus.PublishAsync(new PurchaseCompletedEvent(orderId));

// Delivery service subscribes
_messageBus.Subscribe<PurchaseCompletedEvent>(async evt =>
    await _deliveryService.CreateDeliveryAsync(evt.OrderId));
```

Document your chosen approach in `EventSubscription.md`.
