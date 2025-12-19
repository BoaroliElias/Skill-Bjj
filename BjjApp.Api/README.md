# BJJ App API - .NET 8

API REST para o aplicativo de acompanhamento de treinos de Jiu-Jitsu.

## Estrutura

```
BjjApp.Api/
├── Controllers/      # Controllers da API
├── Services/         # Lógica de negócio
├── Repositories/     # Acesso a dados
├── Models/           # Entidades do banco
├── DTOs/             # Data Transfer Objects
├── Data/             # DbContext e configurações
└── Helpers/          # Utilitários (JWT, etc)
```

## Configuração

1. Instalar PostgreSQL
2. Atualizar `appsettings.json` com a connection string do banco
3. Configurar a chave JWT em `appsettings.json`

## Executar

```bash
cd BjjApp.Api
dotnet restore
dotnet ef migrations add InitialCreate
dotnet ef database update
dotnet run
```

API estará disponível em: `https://localhost:5001` ou `http://localhost:5000`

Swagger: `https://localhost:5001/swagger`

