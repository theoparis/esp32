ENTRY(call_start_cpu0)

/* ESP32 Memory Map (example for internal SRAM) */
MEMORY
{
  /* IRAM for instructions (Code) */
  iram0_0_seg (RX) : ORIGIN = 0x40080000, LENGTH = 0x20000 
  
  /* DRAM for data (Variables) */
  dram0_0_seg (RW) : ORIGIN = 0x3FFB0000, LENGTH = 0x20000
}

SECTIONS
{
  .text :
  {
    *(.literal .literal.*) /* Keep literals BEFORE text to fix previous error */
    *(.text .text.*)
  } > iram0_0_seg

  .data :
  {
    *(.data .data.*)
    *(.rodata .rodata.*)
  } > dram0_0_seg
}
