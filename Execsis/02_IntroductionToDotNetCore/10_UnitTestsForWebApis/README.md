# 10 — Unit Tests for ASP.NET Core Web APIs

## What's Expected

Test your API controllers with mock dependencies and full integration tests.

### Task 1: Controller Unit Tests with Moq
Mock service dependencies and test the controller in isolation.

```csharp
[Fact]
public void GetById_ExistingId_ReturnsOkWithBook()
{
    // Arrange
    var mockService = new Mock<IBookService>();
    mockService.Setup(s => s.GetById(1))
        .Returns(new Book { Id = 1, Title = "Test Book" });

    var controller = new BooksController(mockService.Object);

    // Act
    var result = controller.GetById(1) as OkObjectResult;

    // Assert
    Assert.NotNull(result);
    Assert.Equal(200, result.StatusCode);
    Assert.Equal("Test Book", ((Book)result.Value).Title);
}
```

**Expected Output (dotnet test):**
```
Passed!  - Failed: 0, Passed: 4, Skipped: 0
```

Implement in `ControllerUnitTests.cs`.

### Task 2: Integration Tests
Test the full HTTP pipeline in-memory.

```csharp
public class BooksApiTests : IClassFixture<WebApplicationFactory<Program>>
{
    private readonly HttpClient _client;

    public BooksApiTests(WebApplicationFactory<Program> factory)
        => _client = factory.CreateClient();

    [Fact]
    public async Task GetBooks_ReturnsSuccessAndList()
    {
        var response = await _client.GetAsync("/api/books");
        response.EnsureSuccessStatusCode();

        var books = await response.Content.ReadFromJsonAsync<List<Book>>();
        Assert.NotEmpty(books);
    }
}
```

**Expected Output (dotnet test):**
```
Passed!  - Failed: 0, Passed: 3, Skipped: 0
```

Implement in `IntegrationTests.cs`.
