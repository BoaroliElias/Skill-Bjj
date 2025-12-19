# 🎨 Preview das Telas - BJJ Training App

## 📱 Telas Implementadas

### 1. Tela de Login (`login_screen.dart`)

**Características:**
- Layout centralizado e limpo
- Ícone de Jiu-Jitsu no topo
- Título "BJJ Training App"
- Campos de entrada:
  - Email (com validação)
  - Senha (com opção de mostrar/ocultar)
- Botão "Entrar" (com loading state)
- Link para registro: "Não tem conta? Registre-se"

**Visual:**
```
┌─────────────────────────┐
│                         │
│    🥋 (Ícone)           │
│                         │
│  BJJ Training App       │
│                         │
│  ┌─────────────────┐   │
│  │ 📧 Email        │   │
│  └─────────────────┘   │
│                         │
│  ┌─────────────────┐   │
│  │ 🔒 Senha    👁️  │   │
│  └─────────────────┘   │
│                         │
│  ┌─────────────────┐   │
│  │    Entrar        │   │
│  └─────────────────┘   │
│                         │
│  Não tem conta?         │
│  Registre-se            │
└─────────────────────────┘
```

---

### 2. Tela de Registro (`register_screen.dart`)

**Características:**
- Similar ao login, mas com campos adicionais:
  - Nome
  - Email
  - Senha
  - Confirmar Senha
- Validação de formulário
- Botão "Registrar"

**Visual:**
```
┌─────────────────────────┐
│  ← Registro             │
│                         │
│  ┌─────────────────┐   │
│  │ 👤 Nome         │   │
│  └─────────────────┘   │
│                         │
│  ┌─────────────────┐   │
│  │ 📧 Email        │   │
│  └─────────────────┘   │
│                         │
│  ┌─────────────────┐   │
│  │ 🔒 Senha    👁️  │   │
│  └─────────────────┘   │
│                         │
│  ┌─────────────────┐   │
│  │ 🔒 Confirmar    │   │
│  └─────────────────┘   │
│                         │
│  ┌─────────────────┐   │
│  │   Registrar      │   │
│  └─────────────────┘   │
└─────────────────────────┘
```

---

### 3. Tela Principal - Lista de Treinos (`treinos_list_screen.dart`)

**Características:**
- AppBar com:
  - Título "Meus Treinos"
  - Botão de filtros (ícone de filtro)
  - Botão de sincronização (ícone de sync)
  - Botão de atualizar (ícone de refresh)
- Campo de busca integrado na AppBar
- Banner de sincronização pendente (quando aplicável)
- Painel de filtros expansível:
  - Filtro por data (início e fim)
  - Filtro por tipo (chips selecionáveis)
- Lista de cards de treinos com:
  - Scroll infinito
  - Pull to refresh
  - Loading states
- Empty state quando não há treinos
- FAB (Floating Action Button) para adicionar treino

**Visual:**
```
┌─────────────────────────┐
│ Meus Treinos  🔍 🔄 ⚙️  │
│ ┌─────────────────────┐ │
│ │ 🔍 Buscar treinos...│ │
│ └─────────────────────┘ │
├─────────────────────────┤
│ [Banner: Pendentes]     │ (se houver)
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │ Filtros      [Limpar]│ │
│ │ ┌──────┐ até ┌──────┐│ │
│ │ │Data │     │Data  ││ │
│ │ └──────┘     └──────┘│ │
│ │ [Tipo1] [Tipo2] ...  │ │
│ └─────────────────────┘ │
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │ 15/01/2025 19:00    │ │
│ │ ⏱️ 90 min 🥋 Livre  │ │
│ │ [Armbar] [Kimura]   │ │
│ │ Ótimo treino hoje   │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ 14/01/2025 20:00    │ │
│ │ ⏱️ 60 min 🥋 Técnica│ │
│ │ [Guard] [Pass]      │ │
│ └─────────────────────┘ │
│                         │
│        ... (scroll)      │
│                         │
│                    [+]  │ (FAB)
└─────────────────────────┘
```

---

### 4. Card de Treino (`treino_card.dart`)

**Características:**
- Card com bordas arredondadas
- Informações principais:
  - Data e hora do treino
  - Duração em minutos
  - Tipo de treino
  - Técnicas praticadas (chips, máximo 3 visíveis)
  - Anotações (truncadas)
- Badge "Pendente" se não sincronizado
- Botão de excluir no canto superior direito
- Tap para ver detalhes

**Visual:**
```
┌─────────────────────────────┐
│ 15/01/2025 19:00    [🗑️]   │
│ [Pendente]                  │
│                             │
│ ⏱️ 90 min  🥋 Treino Livre  │
│                             │
│ [Armbar] [Kimura] [Guard]   │
│ +2 mais                     │
│                             │
│ Ótimo treino hoje, foco...  │
└─────────────────────────────┘
```

---

### 5. Tela de Detalhes do Treino (`treino_detail_screen.dart`)

**Características:**
- AppBar com botão de editar
- Cards informativos:
  - Data e hora
  - Tipo de treino
  - Técnicas praticadas (todas visíveis)
  - Anotações completas
- Banner de sincronização pendente (se aplicável)

**Visual:**
```
┌─────────────────────────┐
│ Detalhes do Treino  ✏️  │
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │ 📅 15/01/2025       │ │
│ │ ⏱️ 19:00 - 90 min   │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ 🥋 Tipo de Treino   │ │
│ │ Treino Livre        │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ 📋 Técnicas         │ │
│ │ [Armbar] [Kimura]   │ │
│ │ [Guard] [Pass]      │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ 📝 Anotações         │ │
│ │ Ótimo treino hoje,   │ │
│ │ foco em guard...    │ │
│ └─────────────────────┘ │
└─────────────────────────┘
```

---

### 6. Tela de Criar/Editar Treino (`treino_form_screen.dart`)

**Características:**
- Formulário completo com validação
- Seção de Data e Hora:
  - Botão para selecionar data
  - Botão para selecionar hora
- Campo de Tipo de Treino (obrigatório)
- Campo de Duração em minutos (obrigatório)
- Seção de Técnicas:
  - Campo de texto para adicionar
  - Chips das técnicas adicionadas
  - Botão para remover cada técnica
- Campo de Anotações (opcional, multi-linha)
- Botão "Salvar Treino"

**Visual:**
```
┌─────────────────────────┐
│ Novo Treino            │
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │ Data e Hora         │ │
│ │ [📅 15/01/2025]     │ │
│ │ [⏰ 19:00]          │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ 🥋 Tipo de Treino * │ │
│ │ [Treino Livre    ]  │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ ⏱️ Duração (min) *  │ │
│ │ [90              ]  │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ Técnicas Praticadas │ │
│ │ [Armbar] [Kimura] ✕ │ │
│ │ [Guard] ✕           │ │
│ │ [Adicionar...] [+]  │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │ 📝 Anotações         │ │
│ │ [                ]  │ │
│ │ [                ]  │ │
│ └─────────────────────┘ │
│                         │
│ ┌─────────────────────┐ │
│ │   Salvar Treino      │ │
│ └─────────────────────┘ │
└─────────────────────────┘
```

---

### 7. Home Screen com Drawer (`home_screen.dart`)

**Características:**
- Drawer lateral com:
  - Header com ícone e informações do usuário
  - Menu "Meus Treinos"
  - Menu "Estatísticas" (placeholder)
  - Divisor
  - Botão "Sair"
- Conteúdo principal: Lista de Treinos

**Visual:**
```
┌─────────────────────────┐
│ ☰ Meus Treinos      🔍  │
├─────────────────────────┤
│                         │
│ (Conteúdo da lista)     │
│                         │
│                    [+]  │
└─────────────────────────┘

Drawer (quando aberto):
┌─────────────────────────┐
│ 🥋                     │
│ João Silva             │
│ joao@email.com          │
├─────────────────────────┤
│ 🏠 Meus Treinos        │
│ 📊 Estatísticas        │
├─────────────────────────┤
│ 🚪 Sair                │
└─────────────────────────┘
```

---

## 🎨 Tema e Cores

**Paleta de Cores:**
- **Primary (Azul Escuro)**: `#1E3A5F` - AppBar, botões principais
- **Secondary (Azul Médio)**: `#4A90E2` - Acentos, chips selecionados
- **Accent (Laranja)**: `#FF6B35` - FAB, destaques
- **Background**: `#F5F7FA` - Fundo da tela
- **Surface**: `#FFFFFF` - Cards, inputs
- **Error**: `#E74C3C` - Erros
- **Success**: `#27AE60` - Sucessos
- **Warning**: `#F39C12` - Avisos

**Estilo:**
- Material Design 3
- Cards com elevação e bordas arredondadas (12px)
- Inputs com bordas arredondadas (8px)
- Chips arredondados (20px)
- Sombras suaves

---

## 📊 Estados Visuais

### Loading State
- CircularProgressIndicator centralizado
- Skeleton loading nos cards (futuro)

### Empty State
- Ícone grande (80px)
- Mensagem descritiva
- Instruções para o usuário

### Error State
- Ícone de erro (64px)
- Mensagem de erro
- Botão "Tentar Novamente"

### Success State
- SnackBar verde no bottom
- Mensagem de sucesso

---

## 🔄 Indicadores de Sincronização

1. **Banner Laranja** (topo da lista):
   - "Há treinos pendentes de sincronização"
   - Ícone de sync

2. **Badge "Pendente"** (no card):
   - Chip laranja no canto superior direito
   - Texto "Pendente"

3. **Banner na tela de detalhes**:
   - Aviso laranja se não sincronizado

---

## 📱 Responsividade

- Layout adaptável para diferentes tamanhos de tela
- Cards com largura máxima e centralização
- Textos truncados quando necessário
- Wrap para chips e filtros

---

## 🚀 Como Visualizar

### Opção 1: Executar no Emulador/Dispositivo
```bash
cd bjj_app
flutter run
```

### Opção 2: Flutter Web (Preview rápido)
```bash
cd bjj_app
flutter run -d chrome
```

### Opção 3: Screenshots
Execute o app e tire screenshots das telas principais.

---

**Última atualização**: Janeiro 2025

