FROM oven/bun:1-alpine

RUN apk add --no-cache ffmpeg

WORKDIR /app

COPY package.json ./
COPY bun.lock ./
COPY src ./

RUN bun install

ENV BUN_FEATURE_FLAG_NO_ORPHANS=1 

CMD ["bun", "."]
