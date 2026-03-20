# 19 — Serialization

## What's Expected

Convert C# objects to portable formats (JSON and XML) and back again.

### Task 1: JSON Serialization
Serialize and deserialize using `System.Text.Json`.

```csharp
var person = new Person("Alice", 30);
string json = JsonSerializer.Serialize(person, new JsonSerializerOptions { WriteIndented = true });
Console.WriteLine(json);

var deserialized = JsonSerializer.Deserialize<Person>(json);
Console.WriteLine($"Deserialized: {deserialized.Name}, {deserialized.Age}");
```

**Expected Output:**
```json
{
  "Name": "Alice",
  "Age": 30
}
```
```
Deserialized: Alice, 30
```

Implement in `JsonSerialization.cs`.

### Task 2: XML Serialization
Serialize the same object to XML and compare. Handle optional fields for versioning.

**Expected Output:**
```xml
<?xml version="1.0"?>
<Person>
  <Name>Alice</Name>
  <Age>30</Age>
</Person>
```

Compare the verbosity and readability of JSON vs XML. Implement in `XmlSerialization.cs`.
