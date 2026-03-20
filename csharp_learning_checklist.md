# C# & .NET Learning Checklist

---

## C# Fundamentals

- [ ] Introduction to C#
   - Task 1: Research the history and use cases of C#; write a 5-sentence summary of why C# is used in modern development.
   - Task 2: Install Visual Studio / VS Code and verify your environment is set up correctly.

- [ ] .NET Standard
   - Task 1: Explain the difference between .NET Standard, .NET Framework, and .NET Core in your own words.
   - Task 2: Create a .NET Standard class library project and reference it from a console app.

- [ ] Tooling
   - Task 1: Practice 5 common `dotnet` CLI commands (`new`, `build`, `run`, `test`, `publish`) and note what each does.
   - Task 2: Configure a `.editorconfig` file and enable code analysis warnings in your project.

- [ ] Your first C# program
   - Task 1: Write a "Hello, World!" console app, then extend it to ask for the user's name and greet them.
   - Task 2: Identify and label each part of the program (namespace, class, method, statement).

- [ ] Language Basics Part 1
   - Task 1: Declare variables using `int`, `string`, `bool`, and `double`; print each to the console.
   - Task 2: Write a program that uses `if/else`, a `for` loop, and a `while` loop together.

- [ ] Types
   - Task 1: Create examples of value types vs. reference types and demonstrate the difference in behaviour when copying.
   - Task 2: Practice implicit (`var`) and explicit typing; explain when each is appropriate.

- [ ] Classes and Structs
   - Task 1: Build a `Person` class with properties, a constructor, and a method; instantiate it and call the method.
   - Task 2: Create the same model as a `struct` and test the difference in copy behaviour versus a class.

- [ ] Object Orientation
   - Task 1: Implement inheritance with a `Vehicle` base class and `Car`/`Truck` subclasses that override a virtual method.
   - Task 2: Demonstrate encapsulation, abstraction, and polymorphism each with a small, focused code example.

- [ ] Complex Types
   - Task 1: Use `List<T>`, `Dictionary<TKey, TValue>`, and arrays; perform add, remove, and lookup operations on each.
   - Task 2: Write a method that accepts an `IEnumerable<T>` parameter to show abstraction over collection types.

- [ ] Language Basics Part 2
   - Task 1: Practice `switch` expressions, pattern matching, and ternary operators with a small decision-making program.
   - Task 2: Use `string` interpolation, verbatim strings, and `StringBuilder`; benchmark the difference for large concatenations.

- [ ] Events
   - Task 1: Create a class that declares and raises a custom `event`; subscribe to it from another class.
   - Task 2: Build a simple publisher/subscriber example using `EventHandler<TEventArgs>`.

- [ ] Generics
   - Task 1: Write a generic `Stack<T>` class with `Push`, `Pop`, and `Peek` methods.
   - Task 2: Add a generic constraint (e.g., `where T : IComparable<T>`) and write a generic `Max<T>` method.

- [ ] Iterators and Linq
   - Task 1: Use `yield return` to create a custom iterator for a Fibonacci sequence.
   - Task 2: Write 5 LINQ queries (filter, project, sort, group, aggregate) against a list of objects.

- [ ] Attributes
   - Task 1: Create a custom `[Author]` attribute and apply it to a class; read it back at runtime using reflection.
   - Task 2: Use built-in attributes (`[Obsolete]`, `[Serializable]`, `[Required]`) and explain each one's effect.

- [ ] Lambdas
   - Task 1: Rewrite three `foreach` loops as lambda expressions using `Where`, `Select`, and `ForEach`.
   - Task 2: Assign a lambda to `Func<T, TResult>` and `Action<T>` delegates and invoke them.

- [ ] Reflection
   - Task 1: Use `Type.GetType()` to inspect a class's properties, methods, and attributes at runtime.
   - Task 2: Dynamically invoke a method by name using `MethodInfo.Invoke`.

- [ ] Error Handling
   - Task 1: Write code that deliberately throws `ArgumentNullException` and `InvalidOperationException`; catch each specifically.
   - Task 2: Create a custom exception class and use a `finally` block to demonstrate guaranteed cleanup.

- [ ] Retrieving and Modifying Data
   - Task 1: Connect to a SQLite database using `System.Data.SQLite` and run a parameterised `SELECT` query.
   - Task 2: Perform INSERT, UPDATE, and DELETE operations and wrap them in a transaction.

- [ ] Serialization
   - Task 1: Serialize and deserialize a C# object to/from JSON using `System.Text.Json`.
   - Task 2: Serialize the same object to XML and compare the output; handle versioning with optional fields.

- [ ] Threading and Asynchronous Tasks
   - Task 1: Write an `async`/`await` method that calls a simulated slow API and handles `CancellationToken`.
   - Task 2: Use `Task.WhenAll` to run three async operations in parallel and collect their results.

- [ ] Assemblies
   - Task 1: Create two projects — a class library and a console app — and add a project reference between them.
   - Task 2: Inspect an assembly's metadata using `Assembly.GetExecutingAssembly()` and print its version.

- [ ] File System
   - Task 1: Write a program that reads all `.txt` files in a directory, counts lines, and writes a summary file.
   - Task 2: Practice `FileStream`, `StreamReader`, and `Path` utilities; handle `FileNotFoundException` gracefully.

- [ ] The Object Lifecycle and Memory Management
   - Task 1: Implement `IDisposable` on a class that holds an unmanaged resource and use it inside a `using` statement.
   - Task 2: Explain when the finalizer (`~ClassName`) runs and why it should rarely be used; write a short code demo.

- [ ] Introduction to Testing
   - Task 1: Write unit tests for a simple calculator class using xUnit or NUnit, covering happy paths and edge cases.
   - Task 2: Practice the Arrange-Act-Assert pattern and use `Assert.Throws` to verify exception behaviour.

---

## Introduction to .NET Core

- [ ] Introduction to .NET Core
   - Task 1: Describe the key differences between .NET Core and .NET Framework; list 3 reasons to choose .NET Core for a new project.
   - Task 2: Scaffold a new ASP.NET Core Web API project using the CLI and explore the generated file structure.

- [ ] NuGet
   - Task 1: Add a NuGet package (e.g., `Newtonsoft.Json`) via CLI and Package Manager; pin it to a specific version.
   - Task 2: Create and pack your own simple NuGet package locally, then install it into another project.

- [ ] Entity Framework Core
   - Task 1: Set up EF Core with SQLite, define a `DbContext` and two entity classes, and run your first migration.
   - Task 2: Perform CRUD operations using both LINQ queries and raw SQL via `FromSqlRaw`.

- [ ] The MVC Pattern
   - Task 1: Draw (or annotate) a diagram showing the request flow through Model → Controller → View in ASP.NET Core MVC.
   - Task 2: Build a minimal MVC feature (e.g., a product list) that exercises all three components.

- [ ] Controllers
   - Task 1: Create an API controller with GET, POST, PUT, and DELETE endpoints using `[HttpGet]`, `[HttpPost]`, etc.
   - Task 2: Use `[FromRoute]`, `[FromQuery]`, and `[FromBody]` to bind parameters from different parts of a request.

- [ ] Views
   - Task 1: Build a Razor view that uses a strongly-typed model, a layout page, and a partial view.
   - Task 2: Use tag helpers (`asp-for`, `asp-action`, `asp-controller`) to render a form and display validation errors.

- [ ] Models
   - Task 1: Add Data Annotation attributes (`[Required]`, `[StringLength]`, `[Range]`) to a model and validate it server-side.
   - Task 2: Create a ViewModel that combines data from two domain models and use it in a view.

- [ ] ASP.NET Core Web API
   - Task 1: Build a RESTful API for a resource (e.g., "Books") following REST conventions for status codes and routes.
   - Task 2: Add model validation and return `400 Bad Request` with `ValidationProblemDetails` on invalid input.

- [ ] Help pages with Swagger
   - Task 1: Integrate `Swashbuckle.AspNetCore` into your Web API and verify all endpoints appear in the Swagger UI.
   - Task 2: Annotate endpoints with XML comments and `[ProducesResponseType]` so Swagger shows accurate response schemas.

- [ ] Unit tests for ASP.NET Core Web APIs
   - Task 1: Write unit tests for a controller using `Moq` to mock service dependencies.
   - Task 2: Write an integration test using `WebApplicationFactory<T>` that spins up the full pipeline in-memory.

---

## Advanced C# Concepts

- [ ] Performance in C#
   - Task 1: Use `Span<T>` and `Memory<T>` to process a large array without heap allocations; measure memory savings.
   - Task 2: Identify and fix a boxing/unboxing hotspot in sample code and document the performance gain.

- [ ] Benchmarking and Metrics
   - Task 1: Add `BenchmarkDotNet` to a project and benchmark two competing implementations of the same method.
   - Task 2: Interpret a BenchmarkDotNet report — identify mean time, standard deviation, and memory allocations.

- [ ] The Garbage Collector
   - Task 1: Explain the three GC generations; write a demo that forces Gen 0, Gen 1, and Gen 2 collections.
   - Task 2: Use `GC.Collect()` sparingly in a test to observe object promotion across generations.

- [ ] Asynchronous Programming
   - Task 1: Refactor a synchronous I/O-bound method to `async`/`await` and verify no thread is blocked during the wait.
   - Task 2: Implement a `SemaphoreSlim`-based throttle to limit concurrent async operations to a maximum of 5.

- [ ] Profiling and Tools
   - Task 1: Profile a sample app using dotMemory or Visual Studio Diagnostics Tools; identify the top memory consumers.
   - Task 2: Use `dotnet-trace` to capture a CPU trace and locate the hottest call stack in PerfView or SpeedScope.

- [ ] Optimising an Existing Application
   - Task 1: Take a slow sample application, profile it, identify the top bottleneck, apply a fix, and measure the improvement.
   - Task 2: Add response caching or output caching to an ASP.NET Core endpoint and verify latency reduction with a load test.

---

## Building Microservices in ASP.NET Core

- [ ] Introduction
   - Task 1: Write a one-page comparison of monolithic vs. microservice architectures; list 3 trade-offs of each.
   - Task 2: Sketch a high-level diagram of the WizardEmporium system showing its services and communication paths.

- [ ] Getting Started
   - Task 1: Scaffold the initial solution structure with separate projects for each microservice and a shared contracts library.
   - Task 2: Verify each service can be built and run independently on different ports.

- [ ] Designing the Service Layers
   - Task 1: Define the Repository, Service, and Controller layers for one microservice and document each layer's responsibility.
   - Task 2: Create the interface contracts (e.g., `IAccountRepo`, `IAccountService`) before implementing them.

- [ ] Creating the application
   - Task 1: Set up `Program.cs` with dependency injection registration, middleware pipeline, and environment-specific configuration.
   - Task 2: Add health check endpoints (`/health`) to each service using `Microsoft.Extensions.Diagnostics.HealthChecks`.

- [ ] Configuring WizardEmporium.User
   - Task 1: Configure `appsettings.json` and environment variables for the User service (connection strings, JWT settings).
   - Task 2: Add `IOptions<T>` strongly-typed configuration binding and validate options at startup.

- [ ] Building the AccountRepo
   - Task 1: Implement `IAccountRepo` using EF Core with create, read, update, and delete methods for user accounts.
   - Task 2: Write unit tests for `AccountRepo` using an in-memory EF Core database.

- [ ] Building the AccountService
   - Task 1: Implement business logic in `AccountService` (e.g., password hashing, duplicate-email check) and unit test each rule.
   - Task 2: Ensure `AccountService` depends only on `IAccountRepo` (interface), not the concrete class.

- [ ] AccountController Setup
   - Task 1: Build `AccountController` with register and login endpoints; return `201 Created` or `400 Bad Request` appropriately.
   - Task 2: Secure endpoints with JWT bearer authentication and test with a valid and an expired token.

- [ ] Configure DI for WizardEmporium.User
   - Task 1: Register all repositories and services in the DI container using appropriate lifetimes (`Scoped`, `Transient`, `Singleton`).
   - Task 2: Verify DI is wired correctly by writing an integration test that resolves `IAccountService` from the container.

- [ ] Building WizardEmporium.Store
   - Task 1: Repeat the layered architecture for the Store service; scaffold `StoreRepo`, `StoreService`, and `StoreController`.
   - Task 2: Add EF Core migrations for the Store database and seed it with sample product data.

- [ ] Creating the StoreService
   - Task 1: Implement product listing, filtering, and stock-check logic in `StoreService`; unit test the stock-check rule.
   - Task 2: Use `HttpClient` (or a message broker) to call the User service for ownership validation.

- [ ] Creating the StoreController
   - Task 1: Expose GET (list/detail) and POST (purchase) endpoints; return appropriate HTTP status codes for each scenario.
   - Task 2: Add route-based versioning (`/api/v1/store`) to the controller.

- [ ] Building the final microservice
   - Task 1: Scaffold the Delivery microservice following the same layered pattern; define its domain model.
   - Task 2: Ensure the Delivery service subscribes to a Store purchase event (via a message queue or direct HTTP call).

- [ ] Creating the DeliveryController
   - Task 1: Build endpoints to create a delivery record and query delivery status by order ID.
   - Task 2: Return `404 Not Found` with a problem details body when an order ID does not exist.

- [ ] Building the API Gateway
   - Task 1: Set up an Ocelot (or YARP) API Gateway that routes requests to each downstream microservice.
   - Task 2: Configure rate limiting and authentication at the gateway level so individual services don't each need to handle it.

- [ ] Dockerize the Microservices
   - Task 1: Write a `Dockerfile` for each service using a multi-stage build (SDK image → runtime image).
   - Task 2: Create a `docker-compose.yml` that starts all services and the API gateway together; verify end-to-end with `curl`.
