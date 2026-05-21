# -------- BASE ----------
FROM debian:12-slim

# -------- TOOLS ----------
RUN apt-get update -y && \
    apt-get install -y git build-essential curl ffmpeg ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# -------- WHISPER.CPP (transcriptor sin pagar) ----------
RUN git clone https://github.com/ggerganov/whisper.cpp.git /opt/whisper && \
    make -C /opt/whisper -j 2

# Descargamos un modelo pequeño, caben 74 MB
RUN curl -L -o /opt/whisper/models/ggml-base.bin \
    https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-base.bin

# -------- N8N ----------
RUN npm install -g n8n

# -------- VARIABLES POR DEFECTO ----------
ENV N8N_BASIC_AUTH_ACTIVE=true \
    N8N_BASIC_AUTH_USER=admin \
    N8N_BASIC_AUTH_PASSWORD=superpass \
    N8N_PORT=5678 \
    N8N_HOST=0.0.0.0

EXPOSE 5678
CMD ["n8n", "start"]
