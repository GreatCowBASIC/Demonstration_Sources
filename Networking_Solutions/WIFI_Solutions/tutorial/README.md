# Tutorial - a web server of your own over Wi-Fi

Six steps to a web server on a PIC18F27Q43 with an ESP8266 (a D1 mini running Espressif's ESP-AT) for the Wi-Fi. They are
the steps of `..\..\Ethernet_Solutions\Tutorial` (the PIC-WEB with its built-in Ethernet), on the Wi-Fi board of
`..\ESP_STACK`: the same pages, the same seven web routines, the same markers in the code. Do the steps in order; each
program is the one before with a few lines added, marked `//!`. `// MANDATED` marks a line the program cannot do without.

| Step | Program | What it adds | Program words / RAM |
|---|---|---|---|
| 1 | `010_TUT_Step1_ServerOK.gcb` | No page: the library's built-in "OK" page answers every address. When you see OK, the board, the Wi-Fi and the web server all work | 7161 / 2197 |
| 2 | `020_TUT_Step2_OnePage.gcb` | Your own page (`Step2Page.htm`) and the seven routines that send it | 7175 / 2192 |
| 3 | `030_TUT_Step3_ReadValue.gcb` | A value in the page: the voltage on AN0 (`POT_GCB_BYTE`) | 7475 / 2201 |
| 4 | `040_TUT_Step4_SetValue.gcb` | A value to set: the Toggle link `/t0` switches the LED on RA2 | 7587 / 2202 |
| 5 | `050_TUT_Step5_BigPage.gcb` | A page longer than one table (two tables) | 8846 / 2202 |
| 6 | `060_TUT_Step6_MorePages.gcb` | Several pages: `/` (home, updating itself from `/v`), `/c` (settings: the address), `/v` (JSON) | 9487 / 2214 |

Built on 22/11/2026 with GCBASIC build 1678: 0 errors, 0 warnings. **Not yet run on the board** (see Testing).

## What you need

- The board of `..\ESP_STACK` (see its README for the wiring): the PIC18F27Q43, the D1 mini on UART2 (RC6 to D7, RC7 from D8, RB4 to
  RST, D8 with a 2.2k pull-down to ground), a USB-serial adapter on RC0 / RC1 only if you want the console (not used here).
- An LED with a resistor on RA2 (step 4 on) and, for steps 3 to 6, a voltage on RA0 (AN0), for example a potentiometer.
- A Wi-Fi network the ESP can join. Either store it in the ESP once with
  `..\ESP_STACK\configuration_tool\ESP_AT_ConfigTool_18F27Q43.gcb`: `AT+CWMODE=1`, then `AT+CWJAP="network","password"`
  (kept in the ESP; putting the ESP-AT firmware back with `FLASH_ESP_AT.cmd` erases it), or type it into
  `..\hardware\18F27Q43_ESP\wificredentials.h`: remove the `//` from its `WIFI_SSID` and `WIFI_PASSWORD` lines. Every
  step includes that file and then joins the network at every start, without storing it. The values are sent to the
  ESP and never printed. Keep them out of the repository (see the file's header).

## Folders

The programs find the libraries and the board file with `#option IncludePath "..\..\libraries;..\hardware\18F27Q43_ESP"`: keep
`tutorial`, `hardware` (in `WIFI_Solutions`) and `libraries` (in `Networking_Solutions`) where they are.

| Path | What |
|---|---|
| `*.gcb` | the six programs |
| `webpages\Step2Page.htm` ... `Step6Home.htm`, `Step6Config.htm` | the pages (readable). The converter makes the `.GCB` beside each at compile time; the converted files are kept here |
| `webpages\Step6Values.h` | the `/v` reply as a table of character codes (step 6) |
| `..\hardware\18F27Q43_ESP\hardwareconfig.h` | the board: chip, PPS, which UART the ESP is on (`ESP_UART 2`), the ESP's reset pin, `BOARD_POT` (AN0), `BOARD_LED` (RA2) |

## Build and find the board

Compile and program as for any GCBASIC program (F5 in GC Studio, or `GCBASIC.EXE <file> /NP /S:use.ini /F:N /DO`).
The first start takes a few seconds: the program resets the ESP, sets it up, and waits for the Wi-Fi (up to 30 s). Then
browse to the board's address. The router gave it one (DHCP): look for the device `PICandESPWebserver-11` in the router's
list, or browse to `http://PICandESPWebserver-11.fritz.box/` on a Fritz!Box network.

## What is different from the Ethernet tutorial

| Ethernet tutorial (PIC-WEB) | This tutorial (PIC and ESP) |
|---|---|
| `#Chip 18F67J60, 25` and `#Config FOSC = HS` in the program | The board file sets the chip (PIC18F27Q43, 64 MHz internal oscillator) |
| `ENC28J60_Stack.h`, `ENC_Init` | `ESP_Stack.h`, `ESP_Init` (resets the ESP, sets it up, checks it answers) |
| Fixed address `MY_IP`, `MY_MAC`, netmask, gateway | None: the ESP gets its address from the router's DHCP. `STACK_DHCP` stays 0 |
| `STACK_UDP_ECHO`, `STACK_SERIAL_UDP`, a telnet console | Must be 0: not possible with ESP-AT |
| (nothing) | `ESP_BAUD` (the PIC to ESP speed: 115200, 460800 or 921600) and `ETH_BUFFER_SIZE 1100` (the reply buffer). No `USART_BAUD_RATE`: that is the serial console's speed, needed only by a program with a console (`STACK_CONSOLE 1`) |
| LED on RB4, on when low; potentiometer AN8 | LED on RA2, on when high (the program makes it an output); voltage on AN0 |
| `NET_Service`, `Stack_Tick` once a second | The same |

The seven web routines (`HTTP_Route`, `HTTP_PageLength`, `HTTP_PageByte`, `HTTP_PageType`, `HTTP_UpdateValues`,
`HTTP_PageValue`, `HTTP_Action`) and the pages' rules are exactly those of the Ethernet tutorial.

## Testing

Compiled (all six, 0 errors, 0 warnings, RAM identical in repeat builds). The programs have not been flashed yet: check each
step on the board before relying on it, in this order:

1. Step 1: the page shows "OK" and "GCBASIC web server - no page defined".
2. Step 2: "Hello from my PIC and ESP"; any other address (`/x`) gives 404.
3. Step 3: the number follows the voltage on AN0 when you reload (F5).
4. Step 4: Toggle switches the LED on RA2 and the page shows ON / OFF.
5. Step 5: the last line of the page, "This is the last line of the page.", is visible (both tables were sent).
6. Step 6: the home page updates itself every 2 s; `/c` shows the address; `/v` shows `{"a":...,"d":...}`.
