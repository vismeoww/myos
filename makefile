CC = gcc
CFLAGS = -m32 -Wall -Wextra -nostdlib -fno-builtin -nostdinc -fno-stack-protector -c

LD = ld
LDFLAGS = -melf_i386

AS = nasm
ASFLAGS = -f elf32

BUILD_DIR = build

# Automatically find all source files
C_SOURCES = $(wildcard *.c)
S_SOURCES = $(wildcard *.s)

# Convert source file names to corresponding object files in the build directory
C_OBJECTS = $(patsubst %.c, $(BUILD_DIR)/%.o, $(C_SOURCES))
S_OBJECTS = $(patsubst %.s, $(BUILD_DIR)/%.o, $(S_SOURCES))
OBJECTS = $(C_OBJECTS) $(S_OBJECTS)

all: $(BUILD_DIR) $(OBJECTS) build/kernel.elf
	mv build/kernel.elf iso/boot/kernel.elf
	grub-mkrescue -o build/myos.iso iso

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

run: all
	qemu-system-i386 -cdrom build/myos.iso -monitor stdio

clean:
	rm -rf build/*

$(BUILD_DIR)/%.o: %.c
	$(CC) $(CFLAGS) $< -o $@

$(BUILD_DIR)/%.o: %.s
	$(AS) $(ASFLAGS) $< -o $@

build/kernel.elf: link.ld $(OBJECTS) 
	mkdir -p build
	ld -T link.ld -melf_i386 $(OBJECTS) -o build/kernel.elf
