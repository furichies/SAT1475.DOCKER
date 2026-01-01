
FROM oven/bun:1 AS base

# Install dependencies only when needed
FROM base AS deps
WORKDIR /app
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile

# Rebuild the source code only when needed
FROM base AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .

# Generate Prisma Client
RUN bunx prisma generate

# Build the application
ENV NEXT_TELEMETRY_DISABLED 1
RUN bun run build

# Production image, copy all the files and run next
FROM base AS runner
WORKDIR /app

ENV NODE_ENV production
ENV NEXT_TELEMETRY_DISABLED 1

# Copy public folder
COPY --from=builder /app/public ./public

# Copy standalone build
# The user's build script already copies .next/static and public into .next/standalone
# So we just need to copy the standalone folder contents to the working directory
COPY --from=builder --chown=bun:bun /app/.next/standalone ./

# Copy prisma directory for potential migrations
COPY --from=builder --chown=bun:bun /app/prisma ./prisma

USER bun

EXPOSE 3000

ENV PORT 3000
ENV HOSTNAME "0.0.0.0"

CMD ["bun", "server.js"]
