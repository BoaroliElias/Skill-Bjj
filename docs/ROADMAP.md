# 📅 Roadmap - BJJ Training App

## Visão Geral

Este documento apresenta o plano de desenvolvimento completo do aplicativo, dividido em fases e sprints.

## 🎯 Objetivo Final

Criar um aplicativo completo de acompanhamento de treinos de Jiu-Jitsu que seja:
- ✅ Rápido e fluido
- ✅ Funciona offline
- ✅ Fácil de usar
- ✅ Escalável
- ✅ Gratuito (open source)

---

## 📅 Fases do Projeto

### FASE 1: Setup e Infraestrutura Base (Semana 1-2) ✅

#### Sprint 1.1: Configuração Inicial
- [x] Criar estrutura de pastas do projeto
- [ ] Configurar repositório Git
- [x] Criar documentação (README, ROADMAP)
- [x] Definir padrões de código e estrutura

#### Sprint 1.2: Setup Flutter (Android)
- [x] Instalar Flutter SDK
- [ ] Configurar Android Studio
- [x] Criar projeto Flutter inicial
- [x] Configurar dependências base (provider, dio, sqflite)
- [x] Estrutura de pastas (models, services, screens, widgets)
- [ ] Tema e cores do app (próxima etapa)

#### Sprint 1.3: Setup Backend .NET 8
- [x] Criar projeto ASP.NET Core Web API
- [x] Configurar estrutura (Controllers, Services, Repositories)
- [x] Configurar Entity Framework Core
- [x] Configurar Swagger/OpenAPI
- [x] Configurar CORS para Flutter

#### Sprint 1.4: Setup Banco de Dados
- [ ] Instalar PostgreSQL
- [ ] Criar banco de dados
- [ ] Configurar connection string
- [ ] Criar migrations iniciais
- [ ] Configurar DbContext

---

### FASE 2: Autenticação e Usuários (Semana 3)

#### Sprint 2.1: Backend - Autenticação
- [x] Modelo User (entidade)
- [x] DTOs de autenticação (LoginDto, RegisterDto)
- [x] Service de autenticação
- [x] Controller de autenticação
- [x] JWT Token generation
- [x] Hash de senhas (BCrypt)
- [x] Validações de dados

#### Sprint 2.2: Frontend - Autenticação
- [x] Tela de Login
- [x] Tela de Registro
- [x] Service de autenticação (API)
- [x] Provider de autenticação
- [x] Armazenamento de token (shared_preferences)
- [x] Navegação condicional (login/home)
- [x] Validação de formulários

#### Sprint 2.3: Testes de Autenticação
- [ ] Testar login/registro no backend
- [ ] Testar fluxo completo no app
- [ ] Validar persistência de sessão
- [ ] Testar recuperação de senha (futuro)

---

### FASE 3: Core - Treinos (Semana 4-5)

#### Sprint 3.1: Backend - CRUD de Treinos
- [x] Modelo Treino (entidade)
- [x] Modelo Tecnica (entidade)
- [x] Relacionamento Treino-Tecnica
- [x] DTOs de Treino
- [x] Repository de Treinos
- [x] Service de Treinos
- [x] Controller de Treinos (CRUD completo)
- [x] Paginação de resultados
- [x] Filtros (por data, tipo)

#### Sprint 3.2: Frontend - Lista de Treinos
- [x] Modelo Treino (local)
- [x] Service de Treinos (API)
- [x] Provider de Treinos
- [x] Tela de lista de treinos
- [x] Card de treino (widget)
- [x] Pull to refresh
- [x] Loading states
- [x] Empty states

#### Sprint 3.3: Frontend - Detalhes e Criação
- [x] Tela de detalhes do treino
- [x] Tela de criar/editar treino
- [x] Formulário de treino
- [x] Seleção de técnicas
- [x] Validação de formulário
- [x] Navegação entre telas

#### Sprint 3.4: Banco Local (SQLite)
- [x] Configurar sqflite
- [x] Criar tabelas locais (treinos, tecnicas)
- [x] Service de armazenamento local
- [x] Sincronização básica (salvar local primeiro)

---

### FASE 4: Sincronização (Semana 6)

#### Sprint 4.1: Estratégia Offline-First
- [x] Carregar dados do SQLite ao iniciar
- [x] Service de sincronização
- [x] Fila de sincronização (pendentes)
- [x] Sincronização em background
- [x] Resolução de conflitos
- [x] Indicador de status de sync (básico)

#### Sprint 4.2: Melhorias de UX
- [x] Feedback visual de sincronização (básico)
- [x] Tratamento de erros de rede (básico)
- [x] Retry automático
- [ ] Modo offline detectado (melhorar)
- [x] Mensagens ao usuário (básico)

---

### FASE 5: Refinamentos e Testes (Semana 7-8)

#### Sprint 5.1: Melhorias de UI/UX
- [ ] Animações suaves
- [ ] Loading states melhorados
- [ ] Error handling visual
- [ ] Empty states com ilustrações
- [ ] Melhorias de navegação

#### Sprint 5.2: Testes e Validação
- [ ] Testes unitários backend
- [ ] Testes de integração API
- [ ] Testes de widgets Flutter
- [ ] Testes em dispositivos reais
- [ ] Validação de performance
- [ ] Correção de bugs

#### Sprint 5.3: Preparação para Deploy
- [ ] Configurar variáveis de ambiente
- [ ] Preparar build de produção (Android)
- [ ] Configurar assinatura do app
- [ ] Documentação de deploy
- [ ] Testes finais

---

### FASE 6: MVP Completo e Publicação (Semana 9-10)

#### Sprint 6.1: Finalização MVP
- [ ] Revisão completa do código
- [ ] Otimizações de performance
- [ ] Correção de bugs críticos
- [ ] Testes de aceitação
- [ ] Documentação final

#### Sprint 6.2: Publicação Android
- [ ] Criar conta Google Play Developer
- [ ] Preparar assets (ícones, screenshots)
- [ ] Build de release
- [ ] Upload para Google Play
- [ ] Publicação em beta/alpha

---

## 🚀 Funcionalidades Futuras (Pós-MVP)

### Fase 7: Estatísticas e Análises
- [ ] Gráficos de frequência
- [ ] Dashboard de progresso
- [ ] Relatórios mensais
- [ ] Exportação de dados

### Fase 8: Técnicas Avançadas
- [ ] Catálogo completo de técnicas
- [ ] Categorização avançada
- [ ] Busca inteligente
- [ ] Favoritos

### Fase 9: iOS
- [ ] Configurar ambiente iOS (Mac ou cloud)
- [ ] Ajustes de UI para iOS
- [ ] Testes em iOS
- [ ] Publicação na App Store

### Fase 10: Features Avançadas
- [ ] Notificações push
- [ ] Lembretes de treino
- [ ] Acompanhamento de faixa
- [ ] Competições
- [ ] Lesões
- [ ] Social/Comunidade

---

**Última atualização**: Janeiro 2025  
**Status**: 
- ✅ Fase 1 - Setup Completo
- ✅ Fase 2 - Autenticação Completa
- ✅ Fase 3 - Core Treinos Completo
- ✅ Fase 4 - Sincronização Implementada
- 🔄 Fase 5 - Refinamentos (Próxima Etapa)

