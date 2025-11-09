# Utilise Ubuntu 22.04 comme image de base
FROM ubuntu:22.04

# Éviter les questions interactives
ENV DEBIAN_FRONTEND=noninteractive

# Mise à jour et installation de paquets essentiels
RUN apt-get update && apt-get install -y \
    sudo \
    curl \
    wget \
    unzip \
    git \
    nano \
    qemu-kvm \
    libvirt-daemon-system \
    libvirt-clients \
    virt-manager \
    net-tools \
    iproute2 \
    openssh-client \
    && apt-get clean && \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# Créer un utilisateur "dev" avec accès sudo sans mot de passe
RUN useradd -m -s /bin/bash dev && \
    echo "dev ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# Installer Node.js (pour extensions VS Code et outils web)
RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
    apt-get install -y nodejs

# Installer Code Server
RUN curl -fsSL https://code-server.dev/install.sh | sh

# Configurer Code Server pour l'utilisateur "dev"
USER dev
WORKDIR /home/dev

# Créer le dossier de configuration de code-server
RUN mkdir -p ~/.config/code-server

# Config de base (sans auth, mais tu peux changer)
RUN echo 'bind-addr: 0.0.0.0:8080\nauth: none\ncert: false' > ~/.config/code-server/config.yaml

# Exposer le port
EXPOSE 8080

# Lancer code-server
CMD ["code-server"]
