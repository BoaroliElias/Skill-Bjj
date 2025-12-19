# 👀 Como Visualizar o App - Guia Rápido

## 📋 Opções de Visualização

### Opção 1: Flutter Web (Mais Rápido) ⚡

Se você tem Flutter instalado, pode visualizar no navegador:

```bash
cd bjj_app
flutter run -d chrome
```

**Vantagens:**
- ✅ Rápido de executar
- ✅ Não precisa de emulador
- ✅ Visualização imediata

**Limitações:**
- ⚠️ Algumas funcionalidades podem não funcionar (SQLite, etc)
- ⚠️ Layout pode variar do mobile

---

### Opção 2: Emulador Android 📱

1. **Abrir Android Studio**
2. **Criar/Iniciar Emulador:**
   - Tools → Device Manager
   - Criar novo dispositivo ou iniciar existente
3. **Executar o app:**
   ```bash
   cd bjj_app
   flutter run
   ```

**Vantagens:**
- ✅ Experiência real de mobile
- ✅ Todas as funcionalidades funcionam
- ✅ Melhor para testes completos

---

### Opção 3: Dispositivo Físico 📲

1. **Habilitar modo desenvolvedor no Android:**
   - Configurações → Sobre o telefone → Toque 7x em "Número da versão"
2. **Habilitar depuração USB:**
   - Configurações → Opções do desenvolvedor → Depuração USB
3. **Conectar via USB**
4. **Executar:**
   ```bash
   cd bjj_app
   flutter devices  # Ver dispositivos
   flutter run -d <device-id>
   ```

---

### Opção 4: Screenshots/Mockups 📸

Se não conseguir executar agora, você pode:

1. **Ver o documento visual:** `docs/UI_PREVIEW.md`
2. **Usar ferramentas de design:**
   - Figma
   - Adobe XD
   - Flutter Widget Inspector (quando executar)

---

## 🎨 Visualização das Telas Principais

### 1. Tela de Login
- Layout limpo e centralizado
- Ícone de Jiu-Jitsu no topo
- Campos de email e senha
- Botão de entrar e link para registro

### 2. Lista de Treinos
- AppBar com busca integrada
- Filtros expansíveis
- Cards de treinos com informações principais
- FAB para adicionar treino

### 3. Formulário de Treino
- Seleção de data e hora
- Campos de tipo e duração
- Adição de técnicas (chips)
- Campo de anotações

### 4. Detalhes do Treino
- Informações completas
- Todas as técnicas visíveis
- Anotações completas
- Botão de editar

---

## 🚀 Pré-requisitos para Executar

### Flutter SDK
```bash
# Verificar instalação
flutter --version

# Se não tiver, instalar:
# https://docs.flutter.dev/get-started/install
```

### Dependências do Projeto
```bash
cd bjj_app
flutter pub get
```

### Android Studio (para emulador)
- Instalar Android Studio
- Instalar Android SDK
- Configurar emulador

---

## 📱 Telas para Visualizar

Execute o app e navegue por:

1. ✅ **Login** → Tela inicial
2. ✅ **Registro** → Criar conta
3. ✅ **Lista de Treinos** → Após login
4. ✅ **Criar Treino** → Botão +
5. ✅ **Detalhes** → Toque em um treino
6. ✅ **Editar** → Botão de editar nos detalhes
7. ✅ **Filtros** → Botão de filtro na lista
8. ✅ **Busca** → Campo de busca na AppBar

---

## 🎯 Funcionalidades para Testar Visualmente

### Interações Visuais:
- [ ] Pull to refresh na lista
- [ ] Scroll infinito
- [ ] Animações de transição
- [ ] Loading states
- [ ] Empty states
- [ ] Error states
- [ ] Filtros expansíveis
- [ ] Busca em tempo real

### Indicadores:
- [ ] Badge "Pendente" nos cards
- [ ] Banner de sincronização
- [ ] SnackBars de sucesso/erro
- [ ] Loading indicators

---

## 💡 Dicas

1. **Primeira execução pode ser lenta** - Flutter compila na primeira vez
2. **Hot Reload** - Use `r` no terminal para recarregar após mudanças
3. **Hot Restart** - Use `R` para reiniciar completamente
4. **Widget Inspector** - Use `i` para inspecionar widgets

---

## 📸 Gerar Screenshots

Se quiser capturar screenshots:

```bash
# No emulador/dispositivo
flutter run

# Em outro terminal, após o app iniciar:
flutter screenshot
```

Ou use a ferramenta de screenshot do emulador/dispositivo.

---

**Nota**: Se encontrar problemas ao executar, verifique:
- Flutter está no PATH
- Dependências instaladas (`flutter pub get`)
- Emulador/dispositivo conectado
- Backend rodando (para funcionalidades completas)

