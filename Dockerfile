#Build for local development
FROM --platform=linux/amd64 node:24-alpine AS development
WORKDIR /usr/src
COPY --chown=node:node package*.json ./
RUN npm ci
COPY --chown=node:node . .
USER node




#Build for local production
FROM --platform=linux/amd64 node:24-alpine AS build
WORKDIR /usr/src
COPY --chown=node:node package*.json ./
RUN npm ci
COPY --chown=node:node . .
RUN npm run build
ENV NODE_ENV=production
RUN npm ci --omit=dev && npm cache clean --force
USER node

# production
FROM --platform=linux/amd64 node:24-alpine AS production
COPY --chown=node:node --from=build /usr/src/dist ./dist
COPY --chown=node:node --from=build /usr/src/node_modules ./node_modules

CMD ["node", "dist/index.js"]