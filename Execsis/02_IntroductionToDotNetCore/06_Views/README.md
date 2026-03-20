# 06 — Views

## What's Expected

Build server-rendered UI with Razor views, layouts, and tag helpers.

### Task 1: Razor View Demo
Create a Razor view with:
- A **strongly-typed model** (`@model ProductViewModel`)
- A **layout page** (`_Layout.cshtml`)
- A **partial view** (`_ProductCard.cshtml`)

**Expected Rendering:**
```html
<!-- Layout wraps the content -->
<html>
  <body>
    <nav>My App</nav>
    <!-- Content from Index.cshtml -->
    <h1>Products</h1>
    <!-- Partial rendered for each product -->
    <div class="card">Widget — R25.00</div>
    <div class="card">Gadget — R50.00</div>
  </body>
</html>
```

Document in `RazorViewDemo.md`.

### Task 2: Tag Helpers
Use tag helpers to build a form with validation.

```html
<form asp-action="Create" asp-controller="Products" method="post">
    <label asp-for="Name"></label>
    <input asp-for="Name" />
    <span asp-validation-for="Name"></span>

    <button type="submit">Create</button>
</form>
```

**Expected Rendering (invalid submit):**
```
The Name field is required.
The Price must be between 0.01 and 10000.
```

Document in `TagHelpers.md`.
