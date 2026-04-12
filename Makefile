CC = xtensa-esp32-none-elf-gcc
OBJCOPY = xtensa-esp32-none-elf-objcopy

TARGET = main
SRCS = main.c \
	esp-idf/components/esp_rom/linux/esp_rom_sys.c \
	esp-idf/components/esp_driver_gpio/src/gpio.c
OBJS = $(SRCS:.c=.o)

INCLUDES = \
			-Iesp-idf/components/freertos/config/include/freertos \
			-Iesp-idf/components/freertos/config/xtensa/include \
			-Iesp-idf/components/xtensa/include \
			-Iesp-idf/components/xtensa/esp32/include \
			-Iesp-idf/components/freertos/FreeRTOS-Kernel/portable/xtensa/include/freertos \
			-Iesp-idf/components/esp_system/include \
			-Iesp-idf/components/freertos/FreeRTOS-Kernel/include \
            -Iesp-idf/components/esp_driver_gpio/include \
            -Iesp-idf/components/esp_libc/platform_include \
            -Iesp-idf/components/esp_common/include \
            -Iesp-idf/components/soc/esp32/include \
            -Iesp-idf/components/esp_hw_support/include \
            -Iesp-idf/components/esp_hal_gpio/include \
            -Iesp-idf/components/soc/esp32/register \
            -Iesp-idf/components/heap/include \
            -Iesp-idf/components/esp_hal_gpio/esp32/include \
            -Iesp-idf/components/esp_hw_support/etm/include \
            -Iesp-idf/components/hal/include \
            -Iesp-idf/components/soc/include \
            -Iesp-idf/components/log/include \
            -Iesp-idf/components/hal/platform_port/include \
            -Iesp-idf/components/esp_rom/include

CFLAGS = -DCONFIG_FREERTOS_NUMBER_OF_CORES=2 \
	-DCONFIG_IDF_TARGET=esp32 \
	-DCONFIG_LOG_MAXIMUM_LEVEL=0 \
	-Wall -O3 -mlongcalls -I. $(INCLUDES) -I$(HOME)/esp32/include
LDFLAGS = -nostdlib -O3 $(HOME)/esp32/lib/libc.a -Tlinker.ld

# 4. Rules
all: $(TARGET).bin

$(TARGET).elf: $(SRCS)
	$(CC) $(CFLAGS) $(SRCS) -o $@ $(LDFLAGS)

$(TARGET).bin: $(TARGET).elf
	$(OBJCOPY) -O binary $< $@

clean:
	rm -f $(OBJS) $(TARGET).elf $(TARGET).bin

.PHONY: all clean
