# 02 — Getting Started

## What's Expected

Set up the multi-project solution structure and verify each service runs independently.

### Task 1: Solution Structure
Create separate projects for each microservice plus a shared library.

```bash
dotnet new sln -n WizardEmporium
dotnet new webapi -n WizardEmporium.User
dotnet new webapi -n WizardEmporium.Store
dotnet new webapi -n WizardEmporium.Delivery
dotnet new classlib -n WizardEmporium.Contracts

dotnet sln add WizardEmporium.User
dotnet sln add WizardEmporium.Store
dotnet sln add WizardEmporium.Delivery
dotnet sln add WizardEmporium.Contracts
```

Document your setup in `SolutionStructure.md`.

### Task 2: Independent Service Run
Configure each service on a different port and verify they all run.

```json
// User service — appsettings.json
{ "Urls": "https://localhost:5001" }

// Store service
{ "Urls": "https://localhost:5002" }

// Delivery service
{ "Urls": "https://localhost:5003" }
```

**Expected Verification:**
```bash
curl https://localhost:5001/health → 200 OK
curl https://localhost:5002/health → 200 OK
curl https://localhost:5003/health → 200 OK
```

Document in `IndependentServiceRun.md`.
