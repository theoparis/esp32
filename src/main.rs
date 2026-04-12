#![no_std]
#![no_main]

use esp_backtrace as _;
use esp_hal::{clock::ClockControl, peripherals::Peripherals, prelude::*, Delay, IO};

#[entry]
fn main() -> ! {
    let peripherals = Peripherals::take();
    let system = peripherals.SYSTEM.split();
    let clocks = ClockControl::boot_defaults(system.clock_control).freeze();
    let io = IO::new(peripherals.GPIO, peripherals.IO_MUX);

    // Change pin to your LED pin (e.g., GPIO 2)
    let mut led = io.pins.gpio2.into_push_pull_output();
    let mut delay = Delay::new(&clocks);

    loop {
        led.toggle();
        delay.delay_ms(500u32);
    }
}
