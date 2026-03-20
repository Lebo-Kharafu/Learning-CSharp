# 18 — Retrieving and Modifying Data

## What's Expected

Work with a relational database from C# using ADO.NET — connect, query, and transact.

### Task 1: SQLite Select
Connect to a SQLite database and execute a parameterised query.

```csharp
using var connection = new SqliteConnection("Data Source=demo.db");
connection.Open();

var cmd = connection.CreateCommand();
cmd.CommandText = "SELECT Name, Age FROM People WHERE Age > @minAge";
cmd.Parameters.AddWithValue("@minAge", 18);

using var reader = cmd.ExecuteReader();
while (reader.Read())
    Console.WriteLine($"{reader.GetString(0)}, Age {reader.GetInt32(1)}");
```

**Expected Output:**
```
Alice, Age 25
Charlie, Age 30
```

Implement in `SqliteSelect.cs`.

### Task 2: CRUD with Transactions
Perform INSERT, UPDATE, DELETE inside a transaction — either all succeed or all roll back.

**Expected Output:**
```
Inserted: Eve (Age 22)
Updated: Eve's age to 23
Deleted: Bob
Transaction committed successfully.
Final data: Alice(25), Charlie(30), Eve(23)
```

Implement in `CrudWithTransactions.cs`.
