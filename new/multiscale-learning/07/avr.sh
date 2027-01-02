#!/bin/sh
set -eu
avr-gcc -mmcu=atmega1284p -DF_CPU=1000000UL -std=gnu11 -Wall -Wextra -Werror -Os -o seven.elf seven.c
avr-size seven.elf
avr-objcopy -O ihex -R .eeprom seven.elf seven.hex
avr-objdump -d seven.elf > seven.lst
sed -i 's/\r$//' seven.hex
