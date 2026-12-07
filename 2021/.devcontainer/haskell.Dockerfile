# syntax=docker/dockerfile:1.0.0-experimental
FROM debian:buster

LABEL maintainer="Gareth Rogers"

RUN apt-get update && \
  apt-get install --yes \
    curl \
    git \
    less \
    tree \
    vim \
    wget \
    ghc ghc-prof ghc-doc

RUN curl -sSL https://get.haskellstack.org/ | sh
