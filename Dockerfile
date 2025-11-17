# ---------- Stage 1: build ----------
FROM node:18-alpine AS build
WORKDIR /app

# copy package manifests and install dependencies
COPY package*.json ./
RUN npm ci --silent

# copy source and build
COPY . .
RUN npm run build

# ---------- Stage 2: serve with nginx ----------
FROM nginx:alpine
# Remove default nginx html
RUN rm -rf /usr/share/nginx/html/*
# Copy built files from build stage
# If your build output folder is `dist` change /app/build -> /app/dist
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]

