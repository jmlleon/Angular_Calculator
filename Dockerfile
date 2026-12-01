
### STAGE 1: Build ###
ARG NODE_VERSION=14.15.0
FROM node:${NODE_VERSION}-alpine AS build
#FROM node:24-alpine AS build
#FROM node:${NODE_VERSION}-alpine AS build
#FROM node:18-slim AS build
#FROM node:${NODE_VERSION} AS build
WORKDIR /usr/src/app

COPY package*.json ./
RUN npm install

COPY . .

RUN npm run ng build -- --configuration=production

### STAGE 2: Run ###
FROM nginx:latest
COPY nginx.conf /etc/nginx/nginx.conf
COPY --from=build /usr/src/app/dist/Angular_Calculator /usr/share/nginx/html