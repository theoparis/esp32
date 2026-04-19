project('esp32-project', 'c',
  version: '0.1',
  default_options: [
    'c_std=gnu11',
    'buildtype=minsize',
    'b_staticpic=false',
  ]
)

add_project_arguments('-mlongcalls', language: 'c')

# Use esp-idf as a subproject
esp_idf_sub = subproject('esp-idf')
esp_idf_dep = esp_idf_sub.get_variable('esp_idf_dep')

# Linker script
linker_script = meson.current_source_dir() / 'linker.ld'

elf = executable('main.elf',
  ['main.c'],
  dependencies: [esp_idf_dep],
  c_args: [
    '-DCONFIG_FREERTOS_NUMBER_OF_CORES=2',
    '-DCONFIG_IDF_TARGET=esp32',
    '-DCONFIG_LOG_MAXIMUM_LEVEL=0',
  ],
  link_args: [
    '-nostdlib',
    '-T' + linker_script,
    '-lgcc',
    # Symbol stubs to satisfy the linker in this minimal environment
    '-Wl,--defsym=stdout=0',
    '-Wl,--defsym=esp_rom_printf=0',
    '-Wl,--defsym=nanosleep=0',
    '-Wl,--defsym=call_start_cpu0=app_main',
    '-Wl,--defsym=GPIO=0x3ff44000',
    '-Wl,--defsym=RTCIO=0x3ff48400',
    '-Wl,--defsym=GPIO_PIN_MUX_REG=0x3ff44000',
    '-Wl,--defsym=GPIO_PIN_MUX_REG_OFFSET=0',
    '-Wl,--defsym=GPIO_HOLD_MASK=0',
    '-Wl,--defsym=__heap_start=0x3ffb0000',
    '-Wl,--defsym=__heap_end=0x3ffbc000',
    # Stub out more functions
    '-Wl,--defsym=esp_intr_alloc=0',
    '-Wl,--defsym=xPortEnterCriticalTimeout=0',
    '-Wl,--defsym=vPortExitCritical=0',
    '-Wl,--defsym=rtc_gpio_is_valid_gpio=0',
    '-Wl,--defsym=rtc_gpio_pullup_en=0',
    '-Wl,--defsym=rtc_gpio_pullup_dis=0',
    '-Wl,--defsym=rtc_gpio_pulldown_en=0',
    '-Wl,--defsym=rtc_gpio_pulldown_dis=0',
    '-Wl,--defsym=gpio_hal_intr_enable_on_core=0',
    '-Wl,--defsym=gpio_hal_intr_disable=0',
    '-Wl,--defsym=esp_gpio_is_reserved=0',
    '-Wl,--defsym=esp_gpio_reserve=0',
    '-Wl,--defsym=rtc_gpio_deinit=0',
    '-Wl,--defsym=esp_gpio_revoke=0',
    '-Wl,--defsym=esp_intr_get_cpu=0',
    '-Wl,--defsym=esp_intr_free=0',
    '-Wl,--defsym=heap_caps_calloc=0',
    '-Wl,--defsym=rtc_gpio_wakeup_enable=0',
    '-Wl,--defsym=rtc_gpio_wakeup_disable=0',
    '-Wl,--defsym=rtc_gpio_set_drive_capability=0',
    '-Wl,--defsym=rtc_gpio_get_drive_capability=0',
    '-Wl,--defsym=rtc_gpio_hold_en=0',
    '-Wl,--defsym=rtc_gpio_hold_dis=0',
    '-Wl,--defsym=periph_rcc_enter=0',
    '-Wl,--defsym=periph_rcc_exit=0',
    '-Wl,--defsym=gpio_hal_iomux_in=0',
    '-Wl,--defsym=gpio_hal_iomux_out=0',
    '-Wl,--defsym=gpio_hal_matrix_in=0',
    '-Wl,--defsym=gpio_hal_matrix_out=0',
    '-Wl,--defsym=rtc_io_num_map=0',
    '-Wl,--defsym=rtc_io_number_get=0',
    '-Wl,--defsym=rtc_io_desc=0',
  ],
  install: true
)

# Post-processing to create binary
objcopy = find_program('xtensa-esp32-none-elf-objcopy')
custom_target('main.bin',
  input: elf,
  output: 'main.bin',
  command: [objcopy, '-O', 'binary', '@INPUT@', '@OUTPUT@'],
  build_by_default: true
)
