# 01 — Introduction

## What's Expected

Understand the trade-offs between monolithic and microservice architectures before building anything.

### Task 1: Monolith vs Microservices
Write a one-page comparison covering:

| Aspect | Monolith | Microservices |
|--------|----------|---------------|
| Deployment | Single unit | Independent per service |
| Scaling | Scale entire app | Scale individual services |
| Complexity | Low initial | High (networking, data consistency) |
| Team structure | One team | Multiple autonomous teams |
| Data management | Shared database | Database per service |

List **3 trade-offs** of each approach. Save in `MonolithVsMicroservices.md`.

### Task 2: System Diagram
Sketch the WizardEmporium system diagram showing:

```
                    ┌─────────────┐
                    │ API Gateway │
                    └──────┬──────┘
              ┌────────────┼────────────┐
              ▼            ▼            ▼
        ┌──────────┐ ┌──────────┐ ┌──────────┐
        │   User   │ │   Store  │ │ Delivery │
        │ Service  │ │  Service │ │  Service │
        └────┬─────┘ └────┬─────┘ └────┬─────┘
             │             │             │
        ┌────┴────┐  ┌────┴────┐  ┌────┴────┐
        │ User DB │  │ Store DB│  │Delivery │
        └─────────┘  └─────────┘  │   DB    │
                                  └─────────┘
```

Save your diagram in `SystemDiagram.md`.
