CC ?= cc
CFLAGS ?= -std=c11 -O2 -Wall -Wextra -Wpedantic
TARGET = transport_management_system
SRC = transport_management_system.c

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $@ $(SRC) -lm

run: $(TARGET)
	./$(TARGET)

test: $(TARGET)
	sh tests/smoke_test.sh ./$(TARGET)

clean:
	rm -f $(TARGET)

.PHONY: run test clean
