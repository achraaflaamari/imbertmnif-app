FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

# Install system dependencies
RUN apt-get update && apt-get install -y \
    python3 python3-pip python3-venv \
    git zip unzip openjdk-8-jdk \
    autoconf libtool pkg-config \
    zlib1g-dev libncurses5-dev libncursesw5-dev \
    libtinfo5 cmake libffi-dev libssl-dev \
    build-essential ccache m4 libc6-dev \
    libgmp-dev zlib1g-dev libmpc-dev libmpfr-dev libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Set JAVA_HOME
ENV JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64

# Create working directory
WORKDIR /app

# Copy project files
COPY . .

# Install Python dependencies
RUN python3 -m pip install --upgrade pip
RUN python3 -m pip install buildozer cython

# Build APK
CMD ["buildozer", "android", "debug"]
