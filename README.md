# AtlasBet Platform

High-scale betting & fintech platform: .NET 10, Kafka, CQRS/ES, Kubernetes, AWS.

## Quick start
```powershell
docker compose -f deploy/compose/docker-compose.yml --profile core up -d
dotnet build AtlasBet.slnx
dotnet test AtlasBet.slnx
```
See `docs/adr/` for architecture decisions.
