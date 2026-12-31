CC = gcc
CFLAGS ?= -O2 -Wall

ifneq ($(OS),Windows_NT)
ifneq ($(findstring mingw,$(CC)),)
OS = Windows_NT
endif
endif

ifeq ($(OS),Windows_NT)
WINDRES = $(if $(findstring mingw,$(CC)),$(subst gcc,windres,$(CC)),windres)
all: isp.exe

isp.exe: lookup.c isp.rc
	$(WINDRES) isp.rc -O coff -o isp.res
	$(CC) $(CFLAGS) -s -static lookup.c isp.res -o isp.exe -lwinhttp -lws2_32
else
all: isp

isp: lookup.c
	$(CC) $(CFLAGS) -s lookup.c -o isp -lssl -lcrypto
endif

clean:
	rm -f isp isp.exe isp.res
