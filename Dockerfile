# ---- Etapa de build: instala dependencias con herramientas completas ----
FROM node:22-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY src ./src

# ---- Etapa de ejecucion: solo runtime y artefactos necesarios ----
FROM node:22-alpine AS runtime
ENV NODE_ENV=production
# Quitar gestores de paquetes (npm, npx, yarn, corepack): no se usan en runtime y reducen la superficie de ataque
RUN rm -rf /usr/local/lib/node_modules /opt/yarn-* \
      /usr/local/bin/npm /usr/local/bin/npx /usr/local/bin/corepack \
      /usr/local/bin/yarn /usr/local/bin/yarnpkg
WORKDIR /app
COPY --from=build --chown=node:node /app ./
USER node
EXPOSE 3000
CMD ["node", "src/server.js"]
