FROM node:20-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 python3-pip ffmpeg curl ca-certificates unzip \
    && pip3 install --no-cache-dir --break-system-packages yt-dlp \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .

RUN if [ -f matrix-music.zip ]; then unzip -o matrix-music.zip; fi \
    && npm install --omit=dev

ENV PORT=3000
EXPOSE 3000
CMD ["npm", "start"]
