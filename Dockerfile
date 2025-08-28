# 다른 이미지를 base로 사용 (optional)
FROM nvidia/cuda:12.0.0-cudnn8-devel-ubuntu22.04
ENV TZ Asia/Seoul

RUN apt-get update
RUN apt-get install -y wget vim curl lsof sudo tmux zip vim build-essential git libgl1-mesa-glx

# 타임존 설정
RUN DEBIAN_FRONTEND=noninteractive TZ=$TZ apt-get -y install tzdata
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

# sshd 설치
ARG DEBIAN_FRONTEND=noninteractive
RUN apt-get install -y openssh-server
RUN mkdir /var/run/sshd

############### 유저 추가, uid 옵션은 -u UID ###############
ARG USER="server"
ARG PASSWORD="pwd"
RUN useradd -u 499 -ms /bin/bash $USER
RUN usermod -aG sudo $USER
RUN echo "$USER:$PASSWORD" | chpasswd

USER $USER
RUN mkdir -p ~/miniforge
RUN wget -O ~/miniforge/miniforge.sh \
    "https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-$(uname)-$(uname -m).sh"
RUN bash ~/miniforge/miniforge.sh -b -u -p ~/miniforge
RUN ~/miniforge/bin/conda init bash

# tmp 폴더 제거
USER root
RUN rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*
