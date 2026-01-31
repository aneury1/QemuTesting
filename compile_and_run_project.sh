#!/usr/bin/bash
# After building your project with idf.py build
cd ~/Documents/QemuTesting/esp/hello_world

# Run in QEMU
qemu-system-xtensa \
    -nographic \
    -machine esp32 \
    -drive file=build/flash_image.bin,if=mtd,format=raw \
    -serial mon:stdio

# Build and run
idf.py build
idf.py qemu monitor

# Or just run QEMU
idf.py qemu


# With GDB debugging support
qemu-system-xtensa \
    -nographic \
    -machine esp32 \
    -drive file=build/flash_image.bin,if=mtd,format=raw \
    -serial mon:stdio \
    -gdb tcp::3333 \
    -s -S

# In another terminal, connect with GDB:
xtensa-esp32-elf-gdb build/hello_world.elf
#(gdb) target remote :1234
#(gdb) continue

#### troubleshoot?
# qemu-system-xtensa --version
# qemu-system-xtensa -machine help | grep esp32
