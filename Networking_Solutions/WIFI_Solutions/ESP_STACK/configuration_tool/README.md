# ESP configuration tool

Tools for the ESP8266 (D1 mini, ESP-AT v2.3.0.0) of the ESP_STACK board (PIC18F27Q43, `..\..\hardware\18F27Q43_ESP`).

| File | What it is |
|---|---|
| `ESP_AT_ConfigTool_18F27Q43.gcb` | The PIC passes every byte between the console (UART1, 115200) and the ESP (UART2), so AT commands can be typed straight to the ESP: check it, and set its Wi-Fi network |
| `ESP_DIAG.cmd` (`esp_diag.ps1`) | Finds out why the ESP does not answer, over the D1 mini's own USB; nothing is written: the chip and its MAC, each firmware file against the ESP's flash (verify-flash), and the start-up text after a reset |
| `FLASH_ESP_AT.cmd` (`flash_esp_at.ps1`) | Puts the ESP-AT firmware back into the ESP over the D1 mini's own USB: finds esptool, the firmware and the ESP, erases the flash, writes the firmware and checks each file |
| `ESP-WROOM-02-AT-V2.3.0.0\` | Espressif's ESP-AT v2.3.0.0 firmware for the ESP-WROOM-02 (ESP8266, 2 MB), with its `download.config` (the files and their addresses) |
| `tools\esptool\` | Espressif's standalone `esptool.exe` (github.com/espressif/esptool/releases, `esptool-v5.6.0-windows-amd64.zip`). The script uses only this one, and stops without it |

## The ESP's pins

ESP-AT for the ESP-WROOM-02 moves the AT port off the pins marked TX and RX on the D1 mini (`factory_param.bin`: UART0,
115200, TX GPIO15, RX GPIO13).

| D1 mini pin | GPIO | Use |
|---|---|---|
| D8 | GPIO15 | AT TX, the ESP's replies: to the PIC's RC7. 2.2k to G (it must be low at the ESP's reset) |
| D7 | GPIO13 | AT RX, the commands: from the PIC's RC6 |
| RST | - | from the PIC's RB4 (driven low to reset, otherwise released) |
| TX / RX | GPIO1 / GPIO3 | the D1 mini's USB: the boot ROM's text (74880 bps) and flashing. Not connected to the PIC |
| D4 | GPIO2 | the start-up log of the bootloader and the AT firmware (115200, LF line ends) |

## When the ESP does not answer

1. Plug in the D1 mini by its own USB, close any terminal on its port, and run `ESP_DIAG.cmd` (or `ESP_DIAG COM33`).
   Files that differ: put the firmware back (below). On this port only the boot ROM's lines, up to `csum`, are normal.
2. A 3.3 V USB-TTL adapter, GND to G, at 115200, RX on D4, then RESET: the firmware runs if the log ends with
   `Loaded app from partition at offset 0x10000`, `module_name:WROOM-02` and `2.3.0`.
3. The adapter's RX on D8 and TX on D7 (the PIC's wires off), CR+LF line ends: `ready` after a reset, `AT` gives `OK`.
   Then the ESP is fine, and the fault is in the wires to the PIC or in the PIC's UART2.

## Putting the firmware back

1. **Remove the TX and RX wires from the ESP:** D7 (GPIO13, the ESP's RX, from the PIC's RC6) and D8 (GPIO15, the ESP's
   TX, to the PIC's RC7). Leave the 2.2k from D8 to G. Put the wires back when the flash is done.
   The ESP's RST must be free. The PIC's RB4 is wired to it: if RB4 holds it high the USB port cannot reset the ESP into
   its bootloader, and esptool reports "No serial data received". `ESP_AT_ConfigTool_18F27Q43.gcb` (23/11/2026 or
   later) only drives RST low and releases it otherwise, so with it running nothing more is needed. With any other
   program on the PIC, take the RST wire off or hold the PIC in reset (MCLR low, or the PICkit holding it).
2. Plug in the D1 mini by its own USB, and close any terminal on its port.
3. Double-click `FLASH_ESP_AT.cmd` (or `FLASH_ESP_AT COM20` for one port; `FLASH_ESP_AT check` writes nothing).
   It asks before the erase: the erase also clears the stored Wi-Fi network and any speed set with `AT+UART_DEF`.
4. Release the PIC if it was held, and program `ESP_AT_ConfigTool_18F27Q43.gcb`. On the console at 115200: `ready`, then `AT` gives `OK` and
   `AT+GMR` gives AT version 2.3.0.0.
5. Join the network: `AT+CWMODE=1`, then `AT+CWJAP="ssid","password"` (kept by the ESP). ESP-AT v2.3.0.0 has no
   `AT+CWJAP_CUR` (it answers `ERROR`); with `WIFI_SSID` in `..\..\hardware\18F27Q43_ESP\wificredentials.h`, the programs
   join at each start without storing.

## Speeds

- The ESP's boot ROM prints its start-up lines at 74880 bps. The PIC's UART2 runs at 115200, so after each reset a
  short burst of unreadable bytes shows on the console before `ready`.
- The AT port (D7 / D8) is at 115200 after a reset. `ESP_18F27Q43_8266-11.gcb` raises it with `AT+UART_CUR` (not
  stored). `AT+UART_DEF` stores a speed: the ESP then starts at it, and this tool (115200) shows only unreadable bytes.
  Putting the firmware back clears it.
