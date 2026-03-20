# 07 — Models

## What's Expected

Define data models with validation attributes and create ViewModels to shape data for views.

### Task 1: Data Annotations
Add validation to a model and test server-side validation.

```csharp
public class Product
{
    [Required(ErrorMessage = "Name is required")]
    [StringLength(100, MinimumLength = 2)]
    public string Name { get; set; }

    [Range(0.01, 10000, ErrorMessage = "Price must be between 0.01 and 10,000")]
    public decimal Price { get; set; }
}
```

**Expected Validation Result (invalid input):**
```json
{
  "errors": {
    "Name": ["Name is required"],
    "Price": ["Price must be between 0.01 and 10,000"]
  }
}
```

Implement in `DataAnnotations.cs`.

### Task 2: ViewModel Demo
Create a ViewModel that combines data from two domain models.

```csharp
public class OrderSummaryViewModel
{
    public string CustomerName { get; set; }    // from Customer model
    public List<string> ProductNames { get; set; } // from Product model
    public decimal TotalPrice { get; set; }     // computed
}
```

**Expected Output (in view):**
```
Order for: Alice
Items: Widget, Gadget
Total: R75.00
```

Implement in `ViewModelDemo.cs`.
