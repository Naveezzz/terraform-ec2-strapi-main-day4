#!/bin/bash
apt update -y
apt install -y nodejs npm git

# Install Strapi
npx create-strapi-app@latest strapi-app --quickstart --no-run

cd strapi-app
npm run develop -- --host 0.0.0.0
