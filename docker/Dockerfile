# syntax=docker.io/docker/dockerfile:1
FROM node:20-alpine AS base

# Deps
FROM base AS deps
WORKDIR /app

# Install dependencies
RUN apk add --no-cache libc6-compat # Check https://github.com/nodejs/docker-node/tree/b4117f9333da4138b03a546ec926ef50a31506c3#nodealpine to understand why libc6-compat might be needed.
COPY ./package.json package-lock.json* ./
RUN npm ci --frozen-lockfile

# Builder
FROM base AS builder
WORKDIR /app

# Copy dependencies
COPY --from=deps /app/node_modules ./node_modules
COPY ./ .

# Build the app
RUN npx next build

# Runner
FROM base AS runner
WORKDIR /app

# Create user
RUN addgroup --system --gid 1001 nodejs
RUN adduser --system --uid 1001 nextjs

# Copy files needed to run the app
COPY --from=builder /app/public ./public
COPY --from=builder --chown=nextjs:nodejs /app/.next/standalone ./
COPY --from=builder --chown=nextjs:nodejs /app/.next/static ./.next/static

# Set user
USER nextjs

# Run the app
ENV NODE_ENV=production
ENV PORT=3000
ENV HOSTNAME="0.0.0.0"
EXPOSE 3000
CMD ["node", "server.js"]
