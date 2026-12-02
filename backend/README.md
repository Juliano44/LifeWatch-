# Backend — Dashboard de Saúde (TCC)

API REST em **Node.js + Express 5 + MariaDB**, responsável pela
autenticação de usuários e pelo armazenamento dos dados pessoais de
saúde exibidos no frontend (Vite + React).

## 1. Instalar dependências

```bash
npm install
```

## 2. Configurar o banco de dados

Este projeto usa o mesmo MariaDB que você já tem configurado
(`localhost:3307`, usuário `senai`).

1. Copie o arquivo de exemplo de variáveis de ambiente:

   ```bash
   cp .env.example .env
   ```

2. Abra o `.env` e ajuste `DB_PASSWORD` se o seu usuário `senai` tiver
   senha, e troque `JWT_SECRET` por um valor aleatório qualquer.

3. Crie o banco e as tabelas automaticamente:

   ```bash
   npm run db:migrate
   ```

   Isso executa `database/schema.sql` no MariaDB e cria o banco
   `dashboard_saude` com todas as tabelas.

## 3. Rodar o servidor

```bash
npm run dev
```

O servidor sobe em `http://localhost:3001`. Você pode conferir:

- `GET http://localhost:3001/api/health-check` — teste rápido de que a API está no ar
- `http://localhost:3001/api/docs` — documentação interativa (Swagger)

## 4. Como encaixar isso no seu trabalho (junto com o frontend)

O jeito mais simples é manter os dois projetos como **pastas irmãs**,
cada um rodando seu próprio servidor:

```
meu-tcc/
├── saude-dashboard/            <- frontend (Vite + React)
└── dashboard-saude-backend/    <- este backend
```

Rode os dois ao mesmo tempo, em dois terminais separados:

```bash
# Terminal 1
cd saude-dashboard
npm run dev          # http://localhost:5173

# Terminal 2
cd dashboard-saude-backend
npm run dev           # http://localhost:3001
```

O backend já vem com CORS liberado para `http://localhost:5173`
(a porta padrão do Vite), então as chamadas do frontend para a API
funcionam sem configuração extra.

### Conectando o frontend à API

No frontend, hoje os dados vêm de `src/data/healthData.js` (dados
fictícios fixos). Para passar a usar a API real, o caminho mais
direto é:

1. Criar um arquivo `src/services/api.js` no frontend com uma função
   que chama o backend, por exemplo:

   ```js
   const API_URL = 'http://localhost:3001/api';

   export async function login(email, password) {
     const res = await fetch(`${API_URL}/auth/login`, {
       method: 'POST',
       headers: { 'Content-Type': 'application/json' },
       body: JSON.stringify({ email, password }),
     });
     if (!res.ok) throw new Error('Falha no login');
     return res.json(); // { user, token }
   }

   export async function getSummary(token) {
     const res = await fetch(`${API_URL}/health/summary`, {
       headers: { Authorization: `Bearer ${token}` },
     });
     return res.json();
   }
   ```

2. Guardar o `token` retornado no login (por exemplo em uma variável
   de estado do React — `useState`/`useContext` — já que artifacts e
   apps neste ambiente não podem usar `localStorage`; no seu projeto
   real, rodando fora daqui, `localStorage` funciona normalmente).

3. Trocar, dentro dos componentes (`ActivityCard`, `SleepCard` etc.),
   a importação direta de `healthData.js` por uma chamada a
   `getSummary(token)` e usar o resultado no lugar dos dados
   fictícios.

Isso pode ser feito aos poucos: o frontend continua funcionando com
os dados fictícios normalmente enquanto você não fizer essa troca —
então dá pra integrar card por card, sem quebrar o que já está
pronto.

## 5. Endpoints disponíveis

| Método | Rota                     | Descrição                                   | Autenticação |
|--------|---------------------------|----------------------------------------------|:---:|
| POST   | `/api/auth/register`      | Cria um novo usuário                         | não |
| POST   | `/api/auth/login`         | Login, retorna `{ user, token }`             | não |
| GET    | `/api/auth/me`            | Dados do usuário logado                      | sim |
| GET    | `/api/profile`            | Perfil do usuário                            | sim |
| PUT    | `/api/profile`            | Atualiza nome/avatar                         | sim |
| GET    | `/api/health/summary`     | Resumo completo (todos os cards)             | sim |
| GET    | `/api/health/trends`      | Histórico para a seção Tendências            | sim |
| GET/POST | `/api/health/activity`  | Dados de Atividade                           | sim |
| GET/POST | `/api/health/cycle`     | Acompanhamento de Ciclo                      | sim |
| GET/POST | `/api/health/audio`     | Níveis dos Fones de Ouvido                   | sim |
| GET/POST | `/api/health/heart-rate`| Batimentos em Repouso                        | sim |
| GET/POST | `/api/health/sleep`     | Sono                                         | sim |
| GET/POST | `/api/health/emotional` | Estado Emocional                             | sim |

Rotas autenticadas exigem o header:
`Authorization: Bearer <token>` (o token vem do login/registro).

## 6. Estrutura do projeto

```
dashboard-saude-backend/
├── database/
│   ├── schema.sql        # Definição de todas as tabelas
│   └── migrate.js        # Script que roda o schema.sql
├── src/
│   ├── config/
│   │   ├── database.js   # Pool de conexão MariaDB
│   │   └── swagger.js    # Configuração da documentação da API
│   ├── controllers/      # Lógica de cada rota
│   ├── middleware/
│   │   ├── authMiddleware.js  # Protege rotas com JWT
│   │   └── errorHandler.js    # Tratamento central de erros
│   ├── models/            # Queries SQL (mysql2)
│   ├── routes/             # Definição das rotas Express
│   ├── utils/
│   │   ├── jwt.js         # Geração/verificação de token
│   │   └── password.js    # Hash de senha (bcrypt)
│   ├── app.js              # Configuração do Express
│   └── server.js           # Ponto de entrada
├── .env.example
└── package.json
```

## 7. Segurança

- Senhas nunca são salvas em texto puro — são hasheadas com **bcrypt**
  (12 rounds) antes de ir para o banco.
- Autenticação via **JWT**: o token expira em 7 dias por padrão
  (configurável em `JWT_EXPIRES_IN`).
- Todas as rotas de dados de saúde exigem token válido — cada usuário
  só acessa os próprios dados (o `user_id` vem do token, nunca do
  corpo da requisição).
- Lembre-se de trocar o `JWT_SECRET` do `.env` antes de apresentar ou
  publicar o projeto — nunca use o valor de exemplo em produção.
