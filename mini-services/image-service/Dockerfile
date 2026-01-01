
FROM oven/bun:1
WORKDIR /app

COPY package.json bun.lock ./
RUN bun install --frozen-lockfile

COPY . .

# Create directory for images
RUN mkdir -p generated-images

EXPOSE 3002
CMD ["bun", "run", "start"]
