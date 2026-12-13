# Touch Screen Calculator for the SSD1289 GLCD

A four function calculator on a 320 x 240 SSD1289 display with an ADS7843 touch controller, for the
ATmega2560 at 16 MHz (Arduino Mega 2560).

| File | Contents |
|------|----------|
| `GLCD_Touch_Simple_Demonstration_ATmega2560_SSD1289.gcb` | The original demonstration by DimiK, version 1.1 |
| `Updated_GLCD_Touch_Simple_Demonstration_ATmega2560_SSD1289.gcb` | Version 1.3, described here |

## Requirements

- The `glcd_ssd1289.h` library that supports `GLCD_DATAPORT_LOW` and `GLCD_DATAPORT_HIGH`. The note dated
  24/11/26 at the top of the library shows that you have it.
- The `glcd.h` and `ads7843.h` libraries supplied with GCBASIC.

Version 1.3 compiles and gives the same results with the earlier library, but it paints very slowly. See
[Speed](#speed).

## Connections

Display:

| Signal | Port | Arduino Mega |
|--------|------|--------------|
| RS | PORTD.7 | D38 |
| WR | PORTG.2 | D39 |
| CS | PORTG.1 | D40 |
| RST | PORTG.0 | D41 |
| DB0 to DB7 | PORTC.0 to PORTC.7 | D37 down to D30 |
| DB8 to DB15 | PORTA.0 to PORTA.7 | D22 up to D29 |

Touch controller:

| Signal | Port | Arduino Mega |
|--------|------|--------------|
| IRQ | PORTE.4 | D2 |
| DOUT | PORTE.5 | D3 |
| DIN | PORTG.5 | D4 |
| CS | PORTE.3 | D5 |
| CLK | PORTH.3 | D6 |
| BUSY (not used) | PORTH.4 | D7 |

## Using the calculator

- Keys: `0` to `9`, `+`, `-`, `*`, `/`, `=` and `C`. `C` clears everything.
- A key has a red outline while it is pressed. One press is one key, however long it is held.
- After an operator key, two red outlines stay until the next key, or for about two seconds.
- Results can be used in the next calculation: `2 + 3 = + 4 =` shows 9.
- A second operator replaces the first: `2 + + 2 =` shows 4, and `2 - - 2 =` shows 0.
- An operator works out the one already waiting, from left to right: `2 + 3 * 4 =` shows 20.
- Numbers have up to nine digits. They are whole numbers, so `7 / 2 =` shows 3. Results can be negative.
- `Error` is shown for a divide by zero, and for a result longer than nine digits.

## Changes from version 1.1

- The sixteen copies of the key code are now one set of key tables, one search and one key handler.
- Numbers are kept as Longs. Version 1.1 used `Val` and `Str`, which are 16 bit, so `300 * 300 =` showed 24464.
- `5 - 5 =` shows 0. Version 1.1 showed -0.
- Dividing by zero shows `Error`. Version 1.1 showed 0.
- The result of one calculation can start the next. Version 1.1 lost it.
- A touch is checked again after it is read, and the program waits for the release.
- Only the characters that can have changed are redrawn.
- The `.` key is removed, because it did nothing. The `0` key is wider.

## Speed

Measured by counting CPU cycles in a simulator, at 16 MHz:

| | Version 1.1 | Version 1.3, earlier library | Version 1.3, new library |
|---|---|---|---|
| Start up | 12.6 s | 16.6 s | 0.43 s |
| First key (clears the title) | 1.96 s | 1.44 s | 17 ms |
| Typing 1, 2, 3 | 1.96 s each | 66, 89, 111 ms | 7, 9, 12 ms |
| Program memory (words) | 11642 | 6838 | 6910 |

The start up of version 1.1 includes a one second wait.

`GLCD_DATAPORT_LOW` and `GLCD_DATAPORT_HIGH` write the data bus a port at a time. Use them only when DB0 to DB7
are bits 0 to 7 of one port, and DB8 to DB15 are bits 0 to 7 of another. Define both, or neither. Without them
the library writes the bus a pin at a time, and any pins can be used.

## Programming

- With a Mega 2560 bootloader, use the Arduino Mega 2560 programmer entry in GCBASIC, set to the board's serial port.
- With a USBasp: `avrdude -c usbasp -p m2560 -P usb -U flash:w:"<file>.hex":i`. This erases the chip, including
  the bootloader. If the chip does not answer, check the plug and add `-B 32kHz`.

## Changing the keypad

The keys are the five tables at the end of the program: `KeyCode`, `KeyLeft`, `KeyTop`, `KeyRight` and `KeyBottom`.
Each column is one key, in the same order in every table. Set `NUM_KEYS` to the number of columns.

A new key also needs a `Case` in `DoKey`. Any character without a `Case` is treated as a digit.

## Status

Compiled with GCBASIC build 1680. The calculations, the painting and the key marking were tested in a simulator of
the ATmega2560, the SSD1289 and the ADS7843. Version 1.3 has been programmed into, and verified in, an ATmega2560.
