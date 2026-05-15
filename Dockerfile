# STAGE 1 : Build
FROM node:12.7-alpine AS build
WORKDIR /usr/src/app
COPY package.json package-lock.json ./
RUN npm install
COPY . .
RUN npm run build

# STAGE 2 : Run avec nginx
FROM nginx:1.17.1-alpine
# Copie de la configuration nginx personnalisée (facultative)
COPY nginx.conf /etc/nginx/nginx.conf
# Copie du résultat du build depuis le stage précédent
COPY --from=build /usr/src/app/dist/aston-villa-app /usr/share/nginx/html
