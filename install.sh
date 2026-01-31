#!/usr/bin/bash

sudo apt-get update
sudo apt-get install -y git wget flex bison gperf python3 python3-pip \
    python3-venv cmake ninja-build ccache libffi-dev libssl-dev \
    dfu-util libusb-1.0-0 ninja-build pkg-config libglib2.0-dev \
    libpixman-1-dev libgcrypt20-dev zlib1g-dev


# Clone Espressif's QEMU fork
cd ~/Documents/QemuTesting
git clone https://github.com/espressif/qemu.git
cd qemu

# Checkout the ESP32 branch
git checkout esp-develop

# Configure QEMU for Xtensa (ESP32 architecture)
mkdir build
cd build
../configure --target-list=xtensa-softmmu \
    --enable-gcrypt \
    --enable-slirp \
    --disable-strip \
    --disable-user \
    --disable-capstone \
    --disable-vnc \
    --disable-sdl \
    --disable-gtk

# Build QEMU
make -j$(nproc)

# Optional: Install QEMU system-wide
sudo make install

./qemu-system-xtensa --version


# Create directory for ESP-IDF
mkdir -p ~/Documents/QemuTesting/esp
cd ~/Documents/QemuTesting/esp

# Clone ESP-IDF
git clone --recursive https://github.com/espressif/esp-idf.git
cd esp-idf

# Checkout stable version (or use master)
git checkout v5.3

# Install ESP-IDF
./install.sh esp32

# Set up environment variables (add to ~/.bashrc or ~/.zshrc)
. ~/Documents/QemuTesting/espesp-idf/export.sh


cd ~/Documents/QemuTesting/espesp-idf
./install.sh esp32
. ./export.sh