project('esp-idf', 'c')

inc = include_directories(
    '.',
    'components/freertos/config/include/freertos',
    'components/freertos/config/xtensa/include',
    'components/xtensa/include',
    'components/xtensa/esp32/include',
    'components/freertos/FreeRTOS-Kernel/portable/xtensa/include/freertos',
    'components/esp_system/include',
    'components/freertos/FreeRTOS-Kernel/include',
    'components/esp_driver_gpio/include',
    'components/esp_libc/platform_include',
    'components/esp_common/include',
    'components/soc/esp32/include',
    'components/esp_hw_support/include',
    'components/esp_hal_gpio/include',
    'components/soc/esp32/register',
    'components/heap/include',
    'components/esp_hal_gpio/esp32/include',
    'components/esp_hw_support/etm/include',
    'components/hal/include',
    'components/soc/include',
    'components/log/include',
    'components/hal/platform_port/include',
    'components/esp_rom/include',
    'components/esp_rom/esp32/include',
)

sources = files(
    'components/esp_rom/linux/esp_rom_sys.c',
    'components/esp_driver_gpio/src/gpio.c',
    'esp_ipc_stubs.c',
    'components/soc/esp32/gpio_periph.c',
    'components/esp_hal_gpio/gpio_hal.c',
)

esp_idf_dep = declare_dependency(
    include_directories: inc,
    sources: sources,
    compile_args: [
        '-std=gnu11',
        '-include', 'esp_ipc_stubs.h', 
        '-DCONFIG_FREERTOS_NUMBER_OF_CORES=2',
        '-DCONFIG_IDF_TARGET=esp32',
        '-DCONFIG_IDF_TARGET_ESP32=1',
        '-DCONFIG_LOG_MAXIMUM_LEVEL=0',
        '-DCONFIG_LOG_DEFAULT_LEVEL=0',
        '-DCONFIG_FREERTOS_MAX_TASK_NAME_LEN=16',
        '-DCONFIG_FREERTOS_TASK_NOTIFICATION_ARRAY_ENTRIES=1',
        '-D_GNU_SOURCE',
        '-DESP_LOG_VERSION=1',
        '-DESP_LOG_LEVEL(configs, tag, format, ...)=',
        '-DCONFIG_ESP_ROM_HAS_HAL_IPC=0',
    ]
)
