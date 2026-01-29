FROM debian:stable

RUN apt-get update && apt-get install -y \
    build-essential \
    gcc \
    make \
    iputils-ping \
    tcpdump \
    curl \
    git \
    zsh \
    && rm -rf /var/lib/apt/list/*

# Default powerline10k theme, no plugins installed
RUN sh -c "$(wget -O- https://github.com/deluan/zsh-in-docker/releases/download/v1.2.1/zsh-in-docker.sh)"

WORKDIR /app

CMD ["tail", "-f", "/dev/null"]