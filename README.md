# Esdras — NAVLIG

Sistema de cadastro de clientes com persistência em banco de dados (Turso/libSQL)
via Netlify Functions.

## 1. Criar o banco no Turso

```bash
turso db create esdras
turso db shell esdras < schema.sql
turso db tokens create esdras
```

Guarde a URL do banco (`turso db show esdras --url`) e o token gerado.

## 2. Configurar variáveis de ambiente no Netlify

No painel do site → Site settings → Environment variables, adicione:

| Variável             | Valor                                  |
|-----------------------|-----------------------------------------|
| `TURSO_DATABASE_URL`  | URL do banco Turso (libsql://...)       |
| `TURSO_AUTH_TOKEN`    | Token de autenticação do Turso          |
| `ADMIN_EMAIL`         | E-mail do administrador (opcional)      |
| `ADMIN_SENHA`         | Senha do administrador (opcional)       |

Se `ADMIN_EMAIL`/`ADMIN_SENHA` não forem definidas, o sistema usa o padrão
`admin@navlig.com` / `admin123hadassa` definido em
`netlify/functions/login.js` — recomendado sempre sobrescrever em produção.

## 3. Deploy

1. Suba este projeto para um repositório no GitHub.
2. No Netlify: **New site from Git** → selecione o repositório.
3. O `netlify.toml` já configura build (`npm run build`) e as functions
   (`netlify/functions`) automaticamente.

## 4. Estrutura de persistência

- `netlify/functions/clients.js` — CRUD de clientes (GET, POST, PUT, DELETE)
- `netlify/functions/operators.js` — CRUD de operadores
- `netlify/functions/login.js` — valida login (admin ou operador aprovado)
- `netlify/functions/_db.js` — conexão compartilhada com o Turso

Todos os dados (clientes e operadores) agora ficam salvos no banco — não se
perdem mais ao recarregar a página ou fazer logout.

## 5. Segurança

As senhas dos operadores agora são salvas com hash (bcrypt, 10 rounds) via
`netlify/functions/operators.js`, tanto na criação quanto na alteração de
senha pelo administrador. O login (`netlify/functions/login.js`) compara a
senha digitada com o hash usando `bcrypt.compare`, e a API nunca retorna o
hash da senha (nem a palavra-chave) nas respostas — só e-mail e status.

A palavra-chave de segurança continua salva em texto puro, por ser apenas
uma pergunta de verificação e não a senha principal de acesso.
