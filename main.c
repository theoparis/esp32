#include "driver/gpio.h"
#include "esp_rom_sys.h" // Required for hardware-level delays

#define BLINK_GPIO 2  // Change this to your board's LED pin

void app_main(void)
{
    // Configure the GPIO pin
    gpio_reset_pin(BLINK_GPIO);
    gpio_set_direction(BLINK_GPIO, GPIO_MODE_OUTPUT);

    while (1) {
        // Turn the LED ON
        gpio_set_level(BLINK_GPIO, 1);
        // Busy-wait delay for 500,000 microseconds (500ms)
        esp_rom_delay_us(500000);

        // Turn the LED OFF
        gpio_set_level(BLINK_GPIO, 0);
        esp_rom_delay_us(500000);
    }
}

void _exit(int status) {
    while (1) {}
}
