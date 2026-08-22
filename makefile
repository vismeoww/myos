all: build/loader.o build/kernel.elf
	mv build/kernel.elf iso/boot/kernel.elf
	grub-mkrescue -o build/myos.iso iso

run: all
	qemu-system-i386 -cdrom build/myos.iso -monitor stdio

clean:
	rm -rf build/*

build/loader.o: loader.s
	mkdir -p build
	nasm -f elf32 loader.s -o build/loader.o

build/kernel.elf: link.ld build/loader.o
	mkdir -p build
	ld -T link.ld -melf_i386 build/loader.o -o build/kernel.elf
