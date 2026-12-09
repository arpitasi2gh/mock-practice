# FROM nginx:alpine
# COPY index.html /usr/share/nginx/html/index.html
# EXPOSE 80





FROM node:20-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
EXPOSE 5000
CMD ["node", "server.js"]