FROM node:20-bookworm-slim AS base
WORKDIR /app
ENV NEXT_TELEMETRY_DISABLED=1
RUN apt-get update \
  && apt-get install -y --no-install-recommends ca-certificates openssl \
  && rm -rf /var/lib/apt/lists/*
RUN corepack enable && corepack prepare pnpm@9.15.9 --activate

FROM base AS dependencies
COPY package.json pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile --ignore-scripts

FROM base AS builder
COPY --from=dependencies /app/node_modules ./node_modules
COPY . .
ENV DATABASE_URL="postgresql://barbersync:build-only@127.0.0.1:5432/barbersync?schema=public"
ENV BETTER_AUTH_SECRET="build-only-secret-not-for-runtime"
ENV BETTER_AUTH_URL="https://barbersync.kadudev.com"
ENV NEXT_PUBLIC_APP_URL="https://barbersync.kadudev.com"
ENV NEXT_PUBLIC_GOOGLE_AUTH_ENABLED="false"
RUN pnpm exec prisma generate
RUN pnpm build

FROM base AS runner
ENV NODE_ENV=production PORT=3000 HOSTNAME=0.0.0.0
COPY --from=builder --chown=node:node /app ./
USER node
EXPOSE 3000
CMD ["sh", "-c", "./node_modules/.bin/prisma db push --skip-generate && ./node_modules/.bin/tsx prisma/seed.ts && ./node_modules/.bin/next start -H 0.0.0.0"]
