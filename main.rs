#![no_std]
#![no_main]

use core::panic::PanicInfo;

// Register addresses for ESP32 GPIO
// Reference: ESP32 Technical Reference Manual
const GPIO_OUT_W1TS_REG: *mut u32 = 0x3FF44008 as *mut u32; // Write 1 to set
const GPIO_OUT_W1TC_REG: *mut u32 = 0x3FF4400C as *mut u32; // Write 1 to clear
const GPIO_ENABLE_REG: *mut u32 = 0x3FF44020 as *mut u32; // Enable output

// The bit mask for GPIO 2
const GPIO_BIT_2: u32 = 1 << 2;

#[no_mangle]
pub extern "C" fn main() -> ! {
    unsafe {
        // 1. Enable GPIO 2 as an output
        // We write to the Enable register to tell the silicon Pin 2 is an output
        core::ptr::write_volatile(
            GPIO_ENABLE_REG,
            core::ptr::read_volatile(GPIO_ENABLE_REG) | GPIO_BIT_2,
        );

        loop {
            // 2. Set GPIO 2 HIGH
            core::ptr::write_volatile(GPIO_OUT_W1TS_REG, GPIO_BIT_2);
            busy_wait(1_000_000);

            // 3. Set GPIO 2 LOW
            core::ptr::write_volatile(GPIO_OUT_W1TC_REG, GPIO_BIT_2);
            busy_wait(1_000_000);
        }
    }
}

/// A simple busy-wait loop since we don't have a timer/clock crate
fn busy_wait(cycles: i32) {
    for _ in 0..cycles {
        // Prevent the compiler from optimizing this loop away
        unsafe { core::arch::asm!("nop") };
    }
}

#[panic_handler]
fn panic(_info: &PanicInfo) -> ! {
    loop {}
}
