# 11 — Events

## What's Expected

Learn the observer pattern in C# using events — a class raises an event, and other classes subscribe to it.

### Task 1: Custom Event Demo
Create a class that declares and raises a custom event.

```csharp
var alarm = new AlarmClock();
alarm.AlarmRang += (sender, time) =>
    Console.WriteLine($"Wake up! Alarm rang at {time}");

alarm.Ring();
```

**Expected Output:**
```
Wake up! Alarm rang at 06:30:00
```

Implement in `CustomEventDemo.cs`.

### Task 2: Publisher/Subscriber
Build a more complete pub/sub example using `EventHandler<TEventArgs>`.

```csharp
var store = new OnlineStore();
var emailService = new EmailNotifier();
var smsService = new SmsNotifier();

store.OrderPlaced += emailService.OnOrderPlaced;
store.OrderPlaced += smsService.OnOrderPlaced;

store.PlaceOrder("Laptop", 2);
```

**Expected Output:**
```
[Email] Order received: 2x Laptop
[SMS] Order received: 2x Laptop
```

Implement in `PublisherSubscriber.cs`.
