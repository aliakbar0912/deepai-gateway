
FROM node:24-bookworm-slim

WORKDIR /app

ENV NODE_ENV=production
ENV HOST=0.0.0.0
ENV PORT=8787
ENV DATABASE=/app/data/deepai.db
ENV PRICING_CACHE=/app/data/pricing.json
ENV TRUST_PROXY=1

COPY package.json ./

RUN npm install --omit=dev

COPY . .

RUN mkdir -p /app/data && chown -R node:node /app

USER node

EXPOSE 8787

CMD ["npm", "start"]
