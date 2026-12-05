ASM      = nasm
ASMFLAGS = -f elf64 -g -F dwarf
CC       = gcc
LDFLAGS  = -no-pie -z noexecstack

TARGET = battleships
OBJS   = main.o show.o

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(LDFLAGS) -o $@ $^

%.o: %.asm
	$(ASM) $(ASMFLAGS) -o $@ $<

run: $(TARGET)
	@trap '$(MAKE) --no-print-directory clean' EXIT; trap 'exit 130' INT TERM; ./$(TARGET)

clean:
	rm -f $(OBJS) $(TARGET)

.PHONY: all run clean
