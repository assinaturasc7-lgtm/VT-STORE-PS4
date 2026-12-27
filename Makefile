OO_PS4_TOOLCHAIN ?= $(shell echo $$OO_PS4_TOOLCHAIN)

CC = $(OO_PS4_TOOLCHAIN)/bin/prospero-clang

TARGET = VTSTORE
TITLE_ID = VTST00001

SRC = VT_STORE/main.cpp
OUT = build

CFLAGS = -O2 -Wall
LDFLAGS =

all: $(OUT)/$(TARGET).elf

$(OUT):
	mkdir -p $(OUT)

$(OUT)/$(TARGET).elf: $(SRC) | $(OUT)
	$(CC) $(CFLAGS) $(SRC) -o $@ $(LDFLAGS)

clean:
	rm -rf $(OUT)
