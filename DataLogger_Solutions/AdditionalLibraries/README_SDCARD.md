# SD card driver with chip shims (sd_card.h, sd_card_pic.h, sd_card_avr.h, sd_fat.h)

An SD card on the SPI, with the SD card methods (`FatInit()`, or `SDCInit()` and `FatMount()`, `FatOpen`, `FatAppendByte`,
`FatCommit()` ...). These are the same methods, codes and variables as `ch376_sd.h`
(`D:\LocalRepos\GCB\Dev_Drivers\SDCards\CH376EVT\GCBASICLibraries`), so one program runs on either. Only the include lines and the pins change.

| File | What it is |
|---|---|
| `AdditionalLibraries\sd_card.h` | the SD card block driver (start-up, capacity, 512-byte blocks), version 1.2: the starter kit's version 1.0 with its SPI moved into shims, for PIC and AVR |
| `AdditionalLibraries\sd_card_pic.h` | the PIC shim (version 1.0): an MSSP module (MSSP1 or MSSP2), the code of the kit's version 1.0. sd_card.h includes it on a PIC |
| `AdditionalLibraries\sd_card_avr.h` | the AVR shim: the AVR's SPI module through hwspi.h. sd_card.h includes it on an AVR |
| `AdditionalLibraries\sd_fat.h` | FAT16 / FAT32 files and folders on sd_card.h, version 1.2: the kit's version 1.0 with the ch376_sd.h API (`FatCreated()` a Function, Bits) |
| `GCBASICDemo\SD_Test_mega328p.gcb` | the 26 checks of the CH376 test, on an Arduino Uno |
| `GCBASICDemo\SD_DataLogger_mega328p.gcb` | ReadAD(AN1) to DATALOG.TXT every 5 s; recovers from the card pulled out |
| `GCBASICDemo\SD_RTCLogger_mega328p.gcb` | the time set from the serial console (`T2026-11-09 14:30:00`) into the shield's DS1307, then date, time and ReadAD(AN1) to RTCLOG.CSV every 5 s on the clock's seconds; the file's date in the folder is the clock's |
| `GCBASICDemo\SD_RTCLogger_ILI9341_mega328p.gcb` | the RTC logger with an 8-bit ILI9341 UNO shield: the clock every second, the chip temperature logged, lines written and lost. The time is kept by Timer1 and read from the DS1307 hourly, as A4 is both the display's RESET and SDA. A tap on the touch panel shows a menu: 1 Stop / Start logging, 2 Rotate screen (180 degrees), 3 Black screen |
| `AdditionalLibraries\touch_4wire.h` | a 4-wire resistive touch panel: `TouchPressed()`, `TouchEvent()` once for each press (debounced), `TouchTaps()` (single or double), `TouchRawX()` / `TouchRawY()` (where, raw). It borrows the display's pins for each reading and gives them back |
| `GCBASICDemo\Touch_Probe_mega328p.gcb` | finds the touch panel's plates among A0 .. A3 and D6 .. D9, then reports each press on the console with Z, X and Y (raw) |
| `GCBASICDemo\Touch_Calibrate_ILI9341_mega328p.gcb` | five crosses to tap: the raw X and Y at each, which raw reading is the screen's x and y, and the readings at the edges |

This folder is the one home of the four SD files (22/11/2026): the PIC18F Starter Kit 1's copies in its
`GCBASICLibraries` folder were removed (see that folder's `MERGE_SD_LIBRARIES.md`). Change them here only. The
`GCBASICDemo\...` programs above are now in `Demonstration_Sources.git\DataLogger_Solutions`.

A program finds this folder with `#option IncludePath`. From GCBASIC build 1679 use `%instdir%` (the compiler's own
folder), not a fixed path, so the program builds on any install:

```
#option IncludePath "%instdir%\AdditionalLibraries"                         ' the AVR programs
#option IncludePath "..\GCBASICLibraries;%instdir%\AdditionalLibraries"     ' the starter kit's programs
```

Status (2026-11-09, build 1673): on an Arduino Uno (ATmega328P, 16 MHz) with a Deek-Robot data logging shield
v1.0 and a 15 GB SDHC card (FAT32):
- `SD_Test_mega328p.gcb`: **26 of 26 checks**. It is 12,479 words of 16,384, with 1,736 bytes of the 2,048 RAM.
- `SD_DataLogger_mega328p.gcb`: logs every 5 s. With the card pulled out and put back, it went on logging with
  no reset (the lost samples are marked with a `Restarted` line).
- `SD_RTCLogger_mega328p.gcb`: a new DS1307 (not running) waits for the time; it was set from the PC, then logged
  every 5 s on the clock's seconds. After a reset, the clock kept its time and logging went on. The AVR needs
  `HI2CMode Master` before any I2C (the ds1307.h serial example does not call it, and finds no DS1307 without it).
- `SD_RTCLogger_ILI9341_mega328p.gcb`: logs every 5 s with the clock on the screen. The menu's three buttons
  worked, the screen turned round too; while stopped no lines were written, and logging went on when started.
- `Touch_Calibrate_ILI9341_mega328p.gcb` (landscape): screen y is raw X, 171 at y 20 and 827 at y 220; screen x
  is raw Y, 872 at x 20 and 164 at x 300 (the other way).
- `Touch_Probe_mega328p.gcb`: found the plates on A2 - D8 and A3 - D9 (about 30 of 1023, every other pair 900
  or more), the usual MCUFRIEND wiring. Pressed, Z reads 28 to 49.

## The shims

`sd_card.h` has the SD card protocol, the same on every chip. Three transport routines are the only code that
touches the SPI, and each calls the chip family's shim:

| sd_card.h | AVR shim (sd_card_avr.h) | PIC shim (sd_card_pic.h) | does |
|---|---|---|---|
| `SDCSpiStart` | `SDCAvrSpiStart` | `SDCPicSpiStart` | the SPI at `SDC_SPI_SLOW`, mode 0 (AVR: the pin directions too) |
| `SDCSpiFast` | `SDCAvrSpiFast` | `SDCPicSpiFast` | the SPI at `SDC_SPI_FAST` |
| `SDCSpi(byte)` | `SDCAvrSpi(byte)` | `SDCPicSpi(byte)` | one transfer (function) |

`SDC_SPI_SLOW` and `SDC_SPI_FAST` mean different things on each family, and sd_card.h's `#script` sets the
defaults for the chip in use:

| | AVR | PIC |
|---|---|---|
| Meaning | hwspi.h modes | SSPxCON1 values |
| Defaults | `MasterSlow` / `MasterFast` | 0x22 (Fosc / 64) / 0x20 (Fosc / 4) |

The shim routines have their own names, and the defaults are set in a `#script`, because of three compiler
behaviours (build 1678):
- **Duplicate Subs:** when a library has two Subs of the same name in `#ifdef` blocks that exclude each other,
  the compiler uses the first one even when its `#ifdef` is false.
- **Includes in false `#ifdef`s:** a file `#include`d inside a false `#ifdef` is still read (and its `#script` runs).
- **`#define` in a nested `#ifdef`:** a `#define` inside an `#ifdef` inside an `#IFNDEF` is applied even when the
  `#ifdef` is false.

So two shims with the same routine names would replace each other, and each shim's checks start with
`IF DEF(PIC)` / `IF DEF(AVR)`.

The AVR shim uses hwspi.h as it is (`SPIMode`, `HWSPITransfer`). Its SPI set-up is `SPIMode speed, 0`: mode 0,
which an SD card needs. On an AVR, `SPIMode` with one parameter sets CPHA 1 (mode 1).

## Using it (AVR)

```
#define SDC_SCK      PortB.5        ' ATmega328P D13
#define SDC_DO       PortB.3        ' D11, MOSI: to the card's DI
#define SDC_DI       PortB.4        ' D12, MISO: from the card's DO
#define SDC_CS       PortB.2        ' D10: chip select (the AVR's SS pin)
' #define SDC_SS     PortB.2        ' only when SDC_CS is another pin: SS must be an output in master mode
#define SDC_SPI_SLOW MasterSlow     ' start-up, 100 to 400 kHz: Fosc / 64 is 250 kHz at 16 MHz
#define SDC_SPI_FAST MasterFast     ' data: Fosc / 4, 4 MHz at 16 MHz (MasterUltraFast: Fosc / 2)
#include <sd_card.h>
#include <sd_fat.h>
```

Then, before using files (and again after a card has been pulled out and put back):

```
If FatInit() <> FAT_OK Then          ' SDCInit, then FatMount, in one call (sd_fat.h 1.2)
    If FatError = FAT_ERR_NO_DRIVE Then  ' no card, or it did not answer: SDCError, SDCR1 say more
    Else                                 ' a card, but no FAT16 / FAT32: FatError says why
    End If
End If
```

Afterwards `SDCCardType`, `SDCBlocks` (512-byte blocks) and `FatType` (16 / 32) describe the card. `SDCInit()` and
`FatMount()` can still be called on their own (the test program checks each).

Compile-time errors:
- `SDC_CS`, `SDC_SCK`, `SDC_DO` or `SDC_DI` not defined (AVR); `SDC_CS` not defined (PIC);
- a PIC with no MSSP module.

## Using it (PIC)

The program sets the SCK / SDO / SDI pin directions (and the PPS mapping on a PPS chip) before `SDCInit()`.
The PIC18F Starter Kit 1 (PIC18F46J50, the card on MSSP2):

```
#define SDC_CS       LATC.6
#define SDC_SPI_BUF  SSP2BUF         ' defaults: SSPBUF, SSPIF, SSPCON1, SSPSTAT (MSSP1)
#define SDC_SPI_IF   SSP2IF
#define SDC_SPI_CON1 SSP2CON1
#define SDC_SPI_STAT SSP2STAT
#include <sd_card.h>
#include <sd_fat.h>
```

## Changing to the CH376

Replace the pins and the two includes with the CH376 lines (`CH376_COMMS_METHOD`, `CH376_CS` ...,
`#include <ch376_sd.h>`). The rest of the program stays the same; compare `SD_Test_mega328p.gcb` with
`CH376_SPI_Test_18F27Q43.gcb`. The differences:
- **Error variables:** the card's last answer is `SDCR1` here, and `CH376Error` on the CH376.
- **Block access:** works here; the CH376 refuses it on an SD card in its own socket.
- **FAT12:** not supported here.

## The Uno

- **Programming:** use.ini's Arduino UNO programmer (avrdude, through the Uno's bootloader, on its USB serial
  port).
- **Bootloader space:** the bootloader on this Uno takes the top 2 KB of the flash, from 0x7800, so a program
  has 15,360 words, not 16,384. Every Uno demo has `#option ReserveHighProg OPTIBOOT` (1,024 words), so a
  program that is too large is a compile error. Without it, avrdude wrote over the bootloader and stopped at 97%.
  The compiler's `Program Memory:` count includes the 1,024 reserved words.
- **Resets:** opening the serial port resets the Uno, and the program starts again.
- **Baud rate:** the console is 9600. At 16 MHz the AVR's USART is 0.2 % out at 9600, against 2 % or more at
  57600 and 115200.
