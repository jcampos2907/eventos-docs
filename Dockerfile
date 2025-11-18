# FROM nginx:alpine

# RUN apk add --update --no-cache nodejs npm
# WORKDIR /app
# COPY package*.json ./
# RUN npm install
# COPY . .
# RUN npm run build
# COPY /app/build /usr/share/nginx/html
# EXPOSE 80



# Stage 1: Build Stage (Node.js)
FROM node:alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Stage 2: Production Stage (NGINX)
FROM nginx:alpine
COPY --from=build /app/build /usr/share/nginx/html
EXPOSE 80
