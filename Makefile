CC = gcc
CFLAGS ?= -O2 -Wall

ifeq ($(OS),Windows_NT)
all: isp.exe

isp.exe: lookup.c isp.rc
	windres isp.rc -O coff -o isp.res
	$(CC) $(CFLAGS) -s -static lookup.c isp.res -o isp.exe -lwinhttp -lws2_32
else
all: isp

isp: lookup.c
	$(CC) $(CFLAGS) -s lookup.c -o isp -lssl -lcrypto
endif

clean:
	rm -f isp isp.exe isp.res
