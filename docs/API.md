# 📡 Documentação da API - BJJ Training App

## Base URL

**Desenvolvimento**: `http://localhost:5000/api`  
**Produção**: `https://api.seudominio.com/api`

## Autenticação

Todas as requisições (exceto login/registro) requerem autenticação via JWT:

```
Authorization: Bearer {token}
```

## Endpoints

### Autenticação

#### POST /auth/register

Registrar novo usuário

**Request:**
```json
{
  "nome": "João Silva",
  "email": "joao@email.com",
  "senha": "senha123"
}
```

**Response:**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "usuario": {
    "id": 1,
    "nome": "João Silva",
    "email": "joao@email.com"
  }
}
```

#### POST /auth/login

Fazer login

**Request:**
```json
{
  "email": "joao@email.com",
  "senha": "senha123"
}
```

**Response:** (mesmo formato do register)

---

### Treinos

#### GET /treinos

Listar treinos do usuário (paginado)

**Query Parameters:**
- `page` (int, default: 1)
- `pageSize` (int, default: 20)
- `dataInicio` (date, optional)
- `dataFim` (date, optional)

**Response:**
```json
{
  "dados": [
    {
      "id": 1,
      "data": "2025-01-15T19:00:00Z",
      "duracaoMinutos": 90,
      "tipo": "Treino Livre",
      "tecnicas": ["Armbar", "Kimura"],
      "anotacoes": "Ótimo treino hoje"
    }
  ],
  "total": 50,
  "pagina": 1,
  "totalPaginas": 3
}
```

#### GET /treinos/{id}

Obter detalhes de um treino

#### POST /treinos

Criar novo treino

**Request:**
```json
{
  "data": "2025-01-15T19:00:00Z",
  "duracaoMinutos": 90,
  "tipo": "Treino Livre",
  "tecnicas": ["Armbar", "Kimura"],
  "anotacoes": "Ótimo treino hoje"
}
```

#### PUT /treinos/{id}

Atualizar treino

#### DELETE /treinos/{id}

Excluir treino

---

## Códigos de Status

- `200` - Sucesso
- `201` - Criado com sucesso
- `400` - Requisição inválida
- `401` - Não autenticado
- `404` - Não encontrado
- `500` - Erro interno do servidor

---

**Nota**: Documentação completa disponível via Swagger quando a API estiver rodando.

