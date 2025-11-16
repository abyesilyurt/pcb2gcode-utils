FROM debian:bookworm AS builder
 
RUN apt-get update && \
    apt-get install -y \
    curl \
    build-essential \
    automake \
    autoconf \
    autoconf-archive \
    libtool \
    libboost-program-options-dev \
    libgtkmm-2.4-dev \
    gerbv \
    git \
    librsvg2-dev \
    libgtkmm-2.4-dev


# https://github.com/gerbv/gerbv
RUN curl -L https://github.com/gerbv/gerbv/archive/refs/tags/v2.10.0.tar.gz -o gerbv-2.10.0.tar.gz && \
    tar -xzf gerbv-2.10.0.tar.gz && \
    rm gerbv-2.10.0.tar.gz && \
    cd gerbv-2.10.0 && \
    autoreconf -fvi && \
    ./configure --disable-update-desktop-database && \
    make -j && \
    make install

RUN git clone https://github.com/pcb2gcode/pcb2gcode.git && \
    cd pcb2gcode && \
    autoreconf -fvi && \
    ./configure && \
    make -j && \
    make install

WORKDIR /work
ENTRYPOINT ["/usr/local/bin/pcb2gcode"]

# usage:
#
#   docker run --rm -v "$PWD":/work -w /work pcb2gcode
