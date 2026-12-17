FROM node:22-bookworm-slim
ENV PUPPETEER_SKIP_DOWNLOAD=true CHROMIUM_PATH=/usr/bin/chromium SESSION_PATH=/data/session
RUN apt-get update && apt-get install -y --no-install-recommends chromium ca-certificates fonts-liberation && rm -rf /var/lib/apt/lists/* && mkdir -p /app /data/session && chown -R node:node /app /data
WORKDIR /app
COPY --chown=node:node package.json ./
USER node
RUN npm install --omit=dev
COPY --chown=node:node index.cjs ./
CMD ["node","index.cjs"]
