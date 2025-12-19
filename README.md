# BJJ Training App - Diário de Treinos de Jiu-Jitsu

Aplicativo mobile para acompanhamento de treinos de Jiu-Jitsu Brasileiro, desenvolvido para ajudar praticantes a organizar seus treinos, acompanhar técnicas e evoluir a cada login.

## 📱 Sobre o Projeto

Este aplicativo permite que praticantes de Jiu-Jitsu registrem seus treinos, técnicas aprendidas, anotações e acompanhem seu progresso ao longo do tempo. O objetivo é transformar memórias passageiras em uma base de conhecimento permanente e pesquisável e a cada login o praticante pode ver o progresso dele e acompanhar seu progresso de forma gradual e constante.

## 🛠️ Stack Tecnológica

### Frontend Mobile
- **Flutter** (Dart) - Framework multiplataforma
- **Provider** - Gerenciamento de estado
- **Dio** - Cliente HTTP para APIs
- **sqflite** - Banco de dados local (SQLite)
- **shared_preferences** - Armazenamento simples
- **intl** - Formatação de datas

### Backend API
- **.NET 8** - Framework backend
- **ASP.NET Core Web API** - REST API
- **Entity Framework Core** - ORM
- **JWT Bearer** - Autenticação
- **Swagger/OpenAPI** - Documentação da API

### Banco de Dados
- **PostgreSQL** - Banco de dados principal
- **SQLite** - Banco local no app (offline)

## 📁 Estrutura do Projeto

```
Skill-Bjj/
├── BjjApp.Api/          # Backend .NET 8
│   ├── Controllers/
│   ├── Services/
│   ├── Repositories/
│   ├── Models/
│   ├── DTOs/
│   └── Data/
├── bjj_app/             # Frontend Flutter
│   ├── lib/
│   │   ├── models/
│   │   ├── services/
│   │   ├── providers/
│   │   ├── screens/
│   │   ├── widgets/
│   │   └── utils/
│   └── pubspec.yaml
└── docs/                # Documentação adicional
```

## 🚀 Como Executar

### Pré-requisitos

#### Para Flutter (Android)
- Flutter SDK 3.16+
- Android Studio
- Android SDK (API 33+)
- Emulador Android ou dispositivo físico

#### Para Backend
- .NET 8 SDK
- PostgreSQL 14+
- Visual Studio 2022 ou VS Code

### Executando o Backend

```bash
cd BjjApp.Api
dotnet restore
dotnet ef migrations add InitialCreate
dotnet ef database update
dotnet run
```

API estará disponível em: `https://localhost:5001` ou `http://localhost:5000`

Swagger: `https://localhost:5001/swagger`

### Executando o App Flutter

```bash
cd bjj_app
flutter pub get
flutter run
```

## 📊 Arquitetura

### Padrão Offline-First

O app foi projetado para funcionar offline primeiro:

1. **Dados locais**: SQLite armazena todos os dados no dispositivo
2. **Sincronização**: API sincroniza em background quando online
3. **Resolução de conflitos**: Última modificação vence
4. **Experiência fluida**: App sempre responsivo, não espera rede

## 🔐 Segurança

- Autenticação JWT com tokens seguros
- Senhas hasheadas com BCrypt
- HTTPS obrigatório em produção
- Validação de dados no backend
- Sanitização de inputs

## 📝 Licença

Este projeto é privado e de uso pessoal.

## 👤 Autor

Desenvolvido para uso pessoal no acompanhamento de treinos de Jiu-Jitsu.

---

**Última atualização**: Janeiro 2025
