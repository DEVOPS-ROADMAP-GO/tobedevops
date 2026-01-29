# Etape de build
FROM node:18 AS builder
WORKDIR /app
COPY package.json .
RUN npm install
COPY app.js .
RUN echo "Build terminé !"

# Etape de production
FROM node:18-alpine
WORKDIR /app
COPY --from=builder /app/app.js .
COPY --from=builder /app/node_modules ./node_modules
CMD ["node", "app.js"]

EXPOSE 3001
