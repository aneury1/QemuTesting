# Source ESP-IDF environment
. ~/Documents/QemuTesting/esp/esp-idf/export.sh

# Copy example project
cd ~/Documents/QemuTesting/esp
cp -r $IDF_PATH/examples/get-started/hello_world .
cd hello_world

# Configure for ESP32
idf.py set-target esp32

# Build the project
idf.py build