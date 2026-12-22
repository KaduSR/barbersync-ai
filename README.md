# BarberSync AI

Aplicação full-stack demonstrativa para descoberta de barbearias, consulta de horários e agendamento assistido por IA. Stack: Next.js 16, React 19, TypeScript, Prisma 7, PostgreSQL, Better Auth e Vercel AI SDK.

## Funcionalidades presentes

- Catálogo de barbearias e serviços.
- Consulta de disponibilidade por data.
- Assistente conversacional com ferramentas para pesquisar barbearias, consultar horários e iniciar agendamentos.
- Autenticação via Google quando OAuth estiver configurado.
- Integração de pagamento com Stripe, mediante credenciais e webhook.

O assistente utiliza o Google Gemini `gemini-3.8-flash` por meio do Vercel AI SDK e exige `GOOGLE_GENERATIVE_AI_API_KEY`. Sem essa chave, a rota do chat retorna HTTP 503 com uma mensagem de configuração. Login Google e checkout Stripe também dependem das credenciais descritas em `.env.example`.

## Desenvolvimento local

Requisitos: Node.js 22+, pnpm e PostgreSQL.

```bash
corepack enable
pnpm install --frozen-lockfile
cp .env.example .env
pnpm exec prisma db push
pnpm exec prisma db seed
pnpm dev
```

## Dados de demonstração

O seed cria barbearias, endereços e telefones fictícios apenas quando a tabela está vazia. Ele não é executado novamente sobre uma base que já contenha dados.

## Variáveis e serviços externos

- `DATABASE_URL`: conexão PostgreSQL.
- `BETTER_AUTH_SECRET` e `BETTER_AUTH_URL`: autenticação.
- `GOOGLE_CLIENT_ID` e `GOOGLE_CLIENT_SECRET`: login social Google.
- `GOOGLE_GENERATIVE_AI_API_KEY`: acesso ao Gemini para o chat e as ferramentas de agendamento com IA.
- `STRIPE_SECRET_KEY`, `STRIPE_WEBHOOK_SECRET` e `NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY`: cobrança/checkout.
- `NEXT_PUBLIC_APP_URL`: URL pública da aplicação.

Não comite segredos reais. Gere o segredo Better Auth com `openssl rand -base64 32`.

## Créditos e uso

Este projeto é um estudo adaptado a partir de material educacional da Fullstack Club Educação. Consulte os termos e permissões do material de origem antes de redistribuir ou usar comercialmente.
