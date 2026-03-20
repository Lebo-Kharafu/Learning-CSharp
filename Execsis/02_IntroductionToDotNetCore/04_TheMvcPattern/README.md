# 04 — The MVC Pattern

## What's Expected

Understand how ASP.NET Core MVC separates concerns into Model, View, and Controller.

### Task 1: MVC Diagram
Draw or annotate a diagram showing the request flow:

```
Browser Request
    ↓
[Routing] → Controller (handles logic)
                ↓
            Model (data/business rules)
                ↓
            View (Razor template)
                ↓
        HTML Response → Browser
```

Save your diagram/annotation in `MvcDiagram.md`.

### Task 2: Minimal MVC Feature
Build a simple product list that exercises all three MVC components:

- **Model:** `Product` class with `Name` and `Price` properties
- **Controller:** `ProductsController` with an `Index()` action that returns a list
- **View:** `Index.cshtml` Razor view that renders the products in an HTML table

**Expected Output (browser):**

| Name | Price |
|------|-------|
| Widget | R25.00 |
| Gadget | R50.00 |

Document in `MinimalMvcFeature.md`.
