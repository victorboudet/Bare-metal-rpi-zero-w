AS = arm-none-eabi-as
LD = arm-none-eabi-ld

SRC_ASM = start.s
OBJ_ASM = start.o

TARGET = sd_card/kernel.img

LDFLAGS = -Ttext 0x8000

all: $(TARGET)

$(OBJ_ASM): $(SRC_ASM)
	$(AS) $< -o $@

$(TARGET): $(OBJ_ASM)
	$(LD) $(LDFLAGS) $^ -o $@

clean:
	$(RM) $(OBJ_ASM)

fclean: clean
	$(RM) $(TARGET)

re: fclean all
