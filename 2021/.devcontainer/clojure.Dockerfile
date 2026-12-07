# syntax=docker/dockerfile:1.0.0-experimental
FROM eclipse-temurin:11

LABEL maintainer="Gareth Rogers"

RUN apt-get update && \
  apt-get install --yes \
    curl \
    elvish \
    git \
    less \
    rlwrap \
    tree \
    vim \
    wget \
    zsh

RUN curl -O https://download.clojure.org/install/linux-install-1.10.3.1040.sh && \
  chmod +x linux-install-1.10.3.1040.sh && \
  ./linux-install-1.10.3.1040.sh
