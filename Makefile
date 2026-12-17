# Copyright 2023 Dumitrascu Filip Teodor

# compiler setup
CC=gcc
CFLAGS=-Wall -Wextra -Wshadow -std=c99

# define targets
TARGETS=image_editor

build:
	$(CC) $(CFLAGS) *.c -o $(TARGETS) -lm

clean:
	rm -f $(TARGETS)

.PHONY: clean