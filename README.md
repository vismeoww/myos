# NOTES
    Starting out OSDEV

## STEPS
- compile loader using `nasm -f elf32 loader.s`
- this will create `loader.o`
- linker script is written in `link.ld`
- create the executable using linker
    - `ld -T link.ld -melf_i386 loader.o -o kernel.elf`
### GRUB
- install the following 
- `sudo apt-get install grub-pc-bin xorriso genisoimage`
- `sudo apt-get install mtools`
- move the `kernel.elf` to `iso/boot/kernel.elf`
- make sure you don't have `kernel.elf` in the root directory
- make sure you have `iso/boot/grub/grub.cfg` with the following content
```
menuentry "myos" {
    multiboot /boot/kernel.elf
}
```
- create the iso
    - `grub-mkrescue -o myos.iso iso`
- run using qemu
    - `qemu-system-i386 -cdrom myos.iso`
    - or us `qemu-system-i386 -cdrom myos.iso -monitor stdio` for a console
    - and use `info registers` inside the console to see the registers
