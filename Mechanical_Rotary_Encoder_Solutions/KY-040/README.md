# KY-040 rotary encoder - no interrupts

A Great Cow BASIC demonstration for the **KY-040** rotary encoder. The encoder is read by a function that is
polled from the main loop, so no interrupts are needed. The result is shown on an I2C character LCD (16x2,
PCF8574 backpack, address 0x4E).

| | |
|---|---|
| Source | `RotaryEncoderSample.gcb` |
| Simulator project | `RotaryEncoderSample.rpp` |
| Chip | PIC 16F1459, 16 MHz (`#config OSC = HS`) |
| Author | Ralf Pagel |
| Licence | GPL |
| Forum thread | [Use of the rotary encoder 'KY-040' - implemented via a function - no interrupts required](https://sourceforge.net/p/gcbasic/discussion/629990/thread/c719f85360/) |

## Connections

| Signal | Pin | Notes |
|---|---|---|
| Encoder A (CLK) | RC3 | input |
| Encoder B (DT) | RC4 | input |
| Encoder SW (push button) | RC5 | input |
| LCD SDA | RB4 | hardware I2C data |
| LCD SCL | RB6 | hardware I2C clock |

The common terminal (C) of the encoder and its push button can go to **either VSS or VDD**. The resting position is
read once at start-up and the software adapts to it. Add pull-ups or pull-downs to match the way C is connected.

## What the LCD shows

1. At start-up the author and date are shown for 2 seconds: `Ralf Pagel` / `Dec 26`.
2. Line 1 then keeps the title `KY-040 test`.
3. Line 2 shows the score. Clockwise adds 1, counter-clockwise subtracts 1, and the value wraps between 0 and 99.
4. While the switch is held, line 2 shows `Pushed`.
5. When the switch is released, line 2 shows `Released` for 1 second and then goes back to the score.

## Running it in the simulator

Open `RotaryEncoderSample.rpp` in the Real PIC Simulator (Visual tab). The project holds the I2C LCD and the
rotary encoder part, wired to the pins above.

The first picture shows the display after start-up: the title on line 1 and the score on line 2.
The encoder part has **CCW**, **SW** and **CW** buttons. The mouse wheel over the part also turns it.

![Title and score](Screenshot%202026-12-18%20151341.png)

The second picture shows the 2 second start-up screen with the author and date.

![Author and date](Screenshot%202026-12-18%20151454.png)

## Notes

- Call `KY040_ENCODER()` at least four times faster than the encoder's click rate. It returns 0 for no click, 1 for
  clockwise and 255 (-1) for counter-clockwise. It also sets the bit variables `turned` and `pushed`.
- Define `ENCODER_REVERSED` to reverse the direction of rotation. This helps when a PCB already exists and the value
  counts the wrong way. Swapping the A and B connections does the same.
- The KY-040 has half as many detents per Gray code cycle as the ALPS EC11, so the two types need different software.
  This program does **not** work with encoders that lock into a high or low state at their outputs, as some ALPS
  encoders do. To check the type, connect two LEDs to the outputs and turn the encoder slowly.
- The encoder is not read during the 1 second "Released" display, so turns in that second are lost.

## Credits

The idea follows Joe Rocci's post of 8 June 2014. The starting point was `Encoder.h` by Thomas Henry (alias Anonymous):
<https://sourceforge.net/p/gcbasic/discussion/629990/thread/0dc31884/>