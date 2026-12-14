FROM node:20-alpine
WORKDIR /app
RUN apk add --no-cache curl wget bash tzdata
COPY package*.json ./
RUN npm install
COPY . .
EXPOSE 3000 443
CMD ["node", "server.ts"]