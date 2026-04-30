FROM node:20-bullseye

RUN apt-get update && apt-get install -y \
    chromium \
    xvfb \
    fonts-liberation \
    && rm -rf /var/lib/apt/lists/*

ENV CHROME_BIN=/usr/bin/chromium

WORKDIR /app

COPY package*.json ./
RUN npm ci
  
COPY . .

CMD ["xvfb-run", "-a", "npm", "run", "start"]
