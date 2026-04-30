FROM node:20-bullseye

RUN apt-get update && apt-get install -y \
    chromium \
    xvfb \
    fonts-liberation \
    && rm -rf /var/lib/apt/lists/*

ENV CHROME_BIN=/usr/bin/chromium
ENV PORT=3000
ENV DISPLAY=:99

WORKDIR /app

COPY package*.json ./
RUN npm ci
  
COPY . .  

EXPOSE 3000
  
CMD ["sh", "-c", "Xvfb :99 -screen 0 1280x720x24 >/tmp/xvfb.log 2>&1 & node server.js"]
