CC ?= gcc
CFLAGS ?= -O2 -Wall -Wextra
LDFLAGS ?=
TARGET = snn_test
SRCS = snn_test.c
HDRS = snn_driver.h

.PHONY: all clean install

all: $(TARGET)

$(TARGET): $(SRCS) $(HDRS)
	$(CC) $(CFLAGS) -o $@ $(SRCS) $(LDFLAGS)

install: $(TARGET)
	install -m 755 $(TARGET) /usr/local/bin/

clean:
	rm -f $(TARGET) *.o

# Cross-compile for KV260 (aarch64)
# Set CROSS_COMPILE to your Petalinux toolchain path
CROSS_COMPILE ?= aarch64-linux-gnu-
CFLAGS_arm64 = -O2 -Wall -Wextra -static

all-arm64:
	$(CROSS_COMPILE)gcc $(CFLAGS_arm64) -o $(TARGET) $(SRCS)

clean-arm64:
	rm -f $(TARGET)
