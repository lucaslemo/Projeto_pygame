FROM python:3.11-slim AS base

# Bibliotecas de sistema necessarias para o SDL2 (pygame) desenhar em uma janela X11
RUN apt-get update && apt-get install -y --no-install-recommends \
        libsdl2-2.0-0 \
        libsdl2-image-2.0-0 \
        libsdl2-ttf-2.0-0 \
        libsdl2-mixer-2.0-0 \
        libfreetype6 \
        libpng16-16 \
        libjpeg62-turbo \
        libx11-6 \
        libxext6 \
        libxrandr2 \
        libxcursor1 \
        libxi6 \
        libxss1 \
        libxxf86vm1 \
        fontconfig \
        fonts-dejavu-core \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir pygame==2.6.1

WORKDIR /app
COPY . /app

# O jogo carrega os assets por caminho relativo ("assets/..."),
# entao o WORKDIR precisa ser /app na execucao.
CMD ["python", "-u", "main.py"]


# ---------------------------------------------------------------------------
# Estagio alternativo: display virtual + noVNC, para jogar pelo navegador
# em http://localhost:8080/vnc.html sem depender do X11 do host.
# ---------------------------------------------------------------------------
FROM base AS vnc

RUN apt-get update && apt-get install -y --no-install-recommends \
        xvfb \
        x11vnc \
        novnc \
        websockify \
    && rm -rf /var/lib/apt/lists/*

COPY docker/start-vnc.sh /usr/local/bin/start-vnc.sh
RUN chmod +x /usr/local/bin/start-vnc.sh

ENV DISPLAY=:99
# O jogo nao tem audio; evita avisos de ALSA por falta de placa de som
ENV SDL_AUDIODRIVER=dummy
EXPOSE 8080
CMD ["/usr/local/bin/start-vnc.sh"]
