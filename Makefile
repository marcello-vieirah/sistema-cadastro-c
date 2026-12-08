CC = gcc
CFLAGS = -std=c11 -Wall -Wextra -Iinclude

all: build/main.o
	$(CC) $(CFLAGS) build/main.o -o sistema

build/main.o: src/main.c
	mkdir -p build
	$(CC) $(CFLAGS) -c src/main.c -o build/main.o

run: all
	./sistema

clean:
	rm -rf build sistema