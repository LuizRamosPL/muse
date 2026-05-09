FROM node:22-bookworm

RUN apt update && apt install -y \
    ffmpeg \
    yt-dlp \
    python3 \
    curl \
    jq \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g yarn

WORKDIR /home/container

COPY . /home/container

CMD ["bash"]
