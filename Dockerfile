FROM ubuntu:24.04

ARG DEBIAN_FRONTEND=noninteractive
ENV TZ=Etc/UTC

ARG USERNAME=developer
ARG USERUID=1000
ARG USERGID=1000

RUN \
    #add current user \
    userdel -r ubuntu && \
    groupadd -f --gid $USERGID $USERNAME && \
    useradd --uid $USERUID --gid $USERGID -m --shell /bin/bash $USERNAME && \
    #install software \
    apt-get update && apt-get -y install \
    #common \
    curl \
    wget \
    git \
    #c + c++ \
    build-essential \
    cmake && \
    #golang \
    apt-get install -y software-properties-common && \
    add-apt-repository -y ppa:longsleep/golang-backports && \
    apt-get update && \
    apt-get install -y golang-go && \
    #node + npm \
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.5/install.sh | bash && \
    \. "$HOME/.nvm/nvm.sh" && \
    nvm install 24 && \
    ln -s /usr/bin/versions/node/v24.18.0/bin/node /bin/node && \
    ln -s /usr/bin/versions/node/v24.18.0/bin/npm /bin/npm

USER $USERNAME