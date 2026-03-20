# 16 — Dockerize the Microservices

## What's Expected

Containerise all services and orchestrate them with Docker Compose for local development.

### Task 1: Dockerfile
Write a multi-stage Dockerfile for each service.

```dockerfile
# Build stage
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY ["WizardEmporium.User/WizardEmporium.User.csproj", "WizardEmporium.User/"]
RUN dotnet restore "WizardEmporium.User/WizardEmporium.User.csproj"
COPY . .
RUN dotnet publish "WizardEmporium.User" -c Release -o /app/publish

# Runtime stage
FROM mcr.microsoft.com/dotnet/aspnet:8.0
WORKDIR /app
COPY --from=build /app/publish .
EXPOSE 80
ENTRYPOINT ["dotnet", "WizardEmporium.User.dll"]
```

**Benefits:** Smaller image (no SDK), faster deploys, reproducible builds.

Document in `Dockerfile.md`.

### Task 2: Docker Compose
Orchestrate all services together.

```yaml
version: '3.8'
services:
  gateway:
    build: ./WizardEmporium.Gateway
    ports: ["5000:80"]
    depends_on: [user, store, delivery]

  user:
    build: ./WizardEmporium.User
    ports: ["5001:80"]

  store:
    build: ./WizardEmporium.Store
    ports: ["5002:80"]

  delivery:
    build: ./WizardEmporium.Delivery
    ports: ["5003:80"]
```

**Expected Verification:**
```bash
docker-compose up -d
curl http://localhost:5000/user/account/health   → 200 OK
curl http://localhost:5000/store/products         → 200 OK + [products]
curl http://localhost:5000/delivery/health        → 200 OK
```

Document in `DockerCompose.md`.
