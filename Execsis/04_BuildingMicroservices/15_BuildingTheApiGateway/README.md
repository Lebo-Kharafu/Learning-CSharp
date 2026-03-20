# 15 — Building the API Gateway

## What's Expected

Set up a single entry point that routes requests to the correct downstream microservice.

### Task 1: Ocelot or YARP Setup
Choose a gateway technology and configure routing rules.

**Ocelot example (`ocelot.json`):**
```json
{
  "Routes": [
    {
      "DownstreamPathTemplate": "/api/{everything}",
      "DownstreamScheme": "https",
      "DownstreamHostAndPorts": [{ "Host": "localhost", "Port": 5001 }],
      "UpstreamPathTemplate": "/user/{everything}",
      "UpstreamHttpMethod": ["GET", "POST", "PUT", "DELETE"]
    },
    {
      "DownstreamPathTemplate": "/api/{everything}",
      "DownstreamScheme": "https",
      "DownstreamHostAndPorts": [{ "Host": "localhost", "Port": 5002 }],
      "UpstreamPathTemplate": "/store/{everything}",
      "UpstreamHttpMethod": ["GET", "POST"]
    }
  ]
}
```

**Expected Routing:**
```
GET https://gateway:5000/user/account/1  → User service (5001)
GET https://gateway:5000/store/products  → Store service (5002)
GET https://gateway:5000/delivery/ORD-001 → Delivery service (5003)
```

Document in `OcelotOrYarpSetup.md`.

### Task 2: Rate Limiting and Auth at Gateway
Centralise cross-cutting concerns at the gateway level.

```json
{
  "RateLimitOptions": {
    "ClientWhitelist": [],
    "EnableRateLimiting": true,
    "Period": "1m",
    "Limit": 100
  }
}
```

**Expected Behaviour:**
```
101st request within 1 minute → 429 Too Many Requests
Request without JWT → 401 Unauthorized (gateway rejects before reaching service)
```

Document in `RateLimitingAndAuth.md`.
