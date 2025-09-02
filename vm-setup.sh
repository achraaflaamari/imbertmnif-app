#!/bin/bash
# Script pour VM Ubuntu 20.04

# Mise à jour système
sudo apt update && sudo apt upgrade -y

# Installation dépendances
sudo apt install -y git zip unzip openjdk-8-jdk python3.9 python3.9-pip python3.9-venv
sudo apt install -y autoconf libtool pkg-config zlib1g-dev libncurses5-dev libncursesw5-dev
sudo apt install -y libtinfo5 cmake libffi-dev libssl-dev build-essential

# Configuration Java
export JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
echo 'export JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64' >> ~/.bashrc

# Installation buildozer
python3.9 -m pip install --user buildozer cython

# Génération APK
cd /path/to/project
buildozer android debug
