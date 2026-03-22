FROM mcr.microsoft.com/devcontainers/base:ubuntu

ARG INSTALL_TERRAFORM=true

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       ca-certificates \
       curl \
       wget \
       git \
       bash-completion \
       build-essential \
       unzip \
       jq \
       ripgrep \
       less \
       procps \
       python3 \
       python3-pip \
       python3-venv \
       nodejs \
       npm \
       gnupg \
       software-properties-common \
    && rm -rf /var/lib/apt/lists/*

RUN if [ "${INSTALL_TERRAFORM}" = "true" ]; then \
      wget -O- https://apt.releases.hashicorp.com/gpg \
        | gpg --dearmor \
        | tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null \
      && echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(. /etc/os-release && echo ${VERSION_CODENAME}) main" \
        | tee /etc/apt/sources.list.d/hashicorp.list \
      && apt-get update \
      && apt-get install -y --no-install-recommends -o Acquire::Retries=5 terraform \
      && rm -rf /var/lib/apt/lists/*; \
    fi
