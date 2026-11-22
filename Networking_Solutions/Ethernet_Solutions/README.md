# Ethernet Solutions

TCP/IP networking for GCBASIC: web servers, MQTT, SNTP time, DHCP, DNS and syslog, on three kinds of Ethernet
controller:

- the Microchip **ENC28J60** (SPI), or the Ethernet controller built into the PIC18F67J60 / PIC18F97J60;
- a **WIZnet** W5200 / W5500 (SPI; the WIZnet device does ARP, IP, ping, TCP and UDP itself), or a W5100;
- the **RTL8019AS** (NE2000, 8-bit bus) on the original Microchip PICDEM.net.

## The folder

| Folder | What it is |
|---|---|
| `ENC28J60_STACK` | The full stack: web site (dashboard, configuration and solution pages, live values), MQTT with Home Assistant discovery, SNTP, DHCP, syslog. One program per board - see its README |
| `WIZNET_STACK` | The same feature set on a WIZnet W5200 or W5500 (PIC18F47Q43), and a small web server with SD card file access on a W5100 shield (ATmega328P) |
| `RTL8019_STACK` | A minimal web server on the original PICDEM.net (PIC16F877 and RTL8019AS) |
| `Tutorial` | Six steps to a web server of your own, on the Olimex PIC-WEB (PIC18F67J60): the server answers, one page, read a value, set a value, a large page, several pages. The same six steps over Wi-Fi: `..\WIFI_Solutions\tutorial` |
| `..\libraries` | In `Networking_Solutions\libraries`, shared with `WIFI_Solutions`: the chip drivers and stacks, and the `NET_` libraries (ARP, IPv4, ICMP, UDP, TCP, HTTP, MQTT, DHCP, DNS, SNTP, syslog, console, serial to UDP) used by every board - see its README |
| `hardware` | One folder per board, each with its `hardwareconfig.h` (the microcontroller, pins and Ethernet controller) and, where MQTT is used, its Home Assistant discovery message |
| `images` | The Ethernet adapter wiring images (see Ethernet Adapters below) |

## The programs and their boards

| Program | Microcontroller | Ethernet |
|---|---|---|
| `ENC28J60_STACK\ENC28J60_16F18877.gcb` (and `_Debug`) | PIC16F18877 | ENC28J60 module |
| `ENC28J60_STACK\ENC28J60_18F47Q43.gcb` | PIC18F47Q43 | ENC28J60 module |
| `ENC28J60_STACK\ENC28J60_PICWEB.gcb`, `_PICWEB_41.gcb` | PIC18F67J60 (Olimex PIC-WEB), 25 or 41.667 MHz | built in |
| `ENC28J60_STACK\ENC28J60_PDN2_J1.gcb`, `_J1_41.gcb` | PIC18F97J60 (PICDEM.net 2), port J1 | built in |
| `ENC28J60_STACK\ENC28J60_PDN2_J2.gcb`, `_J2_41.gcb` | PIC18F97J60 (PICDEM.net 2), port J2 | ENC28J60 on the board |
| `WIZNET_STACK\WIZNET_18F47Q43_W5200-8.gcb` | PIC18F47Q43 | WIZnet W5200 |
| `WIZNET_STACK\WIZNET_18F47Q43_W5500-9.gcb` | PIC18F47Q43 | WIZnet W5500 |
| `WIZNET_STACK\WIZNET_MEGA328P_W5100-10.gcb` | ATmega328P (Arduino Uno) | W5100 shield, with its SD card |
| `RTL8019_STACK\RTL8019_PICDEMNET.gcb` | PIC16F877 (PICDEM.net) | RTL8019AS |
| `Tutorial\010_TUT_Step1_ServerOK.gcb` to `060_TUT_Step6_MorePages.gcb` | PIC18F67J60 (Olimex PIC-WEB) | built in |

## Libraries

Every program finds its libraries and its board file with `#option IncludePath`, for
example `#option IncludePath "..\..\libraries;..\hardware\18F47Q43"`: the libraries are in `Networking_Solutions\libraries`, two folders up, and the board file is in this folder set. Keep the folders where they are. The
programs also use the libraries that come with GCBASIC, such as `millis.h`. The one exception is
`WIZNET_STACK\WIZNET_MEGA328P_W5100-10.gcb`: it also searches `C:\GCstudio\gcbasic\AdditionalLibraries`, for the SD card
libraries `sd_card.h`, `sd_card_avr.h` and `sd_fat.h`.

## Before you compile

- **Addresses:** each program sets its own IP address, gateway, MAC address and server addresses (time server,
  MQTT broker, syslog server) near the top. Change them to suit your network before you program a board.
- **Web pages:** each page is an `.htm` file. In each program folder the pages, and the `/v` reply
  (`PageValues.h`, or `Step6Values.h` in `Tutorial`), are in its `webpages` folder, included as `#include "webpages\PageHome.htm"`.
  GCBASIC converts each page to a `.GCB` file of the same name, in the same folder, when the program is compiled,
  so change the `.htm` file, not the `.GCB` file.
- **Build number:** `GCBVersionNumber.cnt` holds a build number and time that change each time a program is
  compiled. The solution page (`/s`) shows them.

Each program folder has a README.md with its settings, its pages and how to test it.

## Serial console

The ENC28J60 and WIZnet programs have a serial console at **115200 8N1** (`STACK_CONSOLE 1`; with `STACK_CONSOLE 2`
the same console is a telnet session on port 23). Each key is one command; Enter is ignored, any other key answers
`? for help`. A key whose module is switched off (`STACK_...` 0) is not in the build.

| Key | What it does | Needs | ENC28J60 programs | WIZnet W5200 / W5500 |
|---|---|---|---|---|
| `?` | Help: the list of keys | | yes | yes |
| `h` | Show the address: IP, mask, gateway, the lease's seconds left (or `fixed`), DNS server | | yes | yes |
| `d` | Controller status. ENC28J60: EREVID, MAC (MAADR), ESTAT, EIR, ECON1, EPKTCNT, ERXFCON, the receive pointers, PHSTAT2 and the link. WIZnet: chip and version, MAC, IP, mask, gateway, link, the 8 socket states, and on the 18F47Q43 the SPI error flags (`SPI flags 0x.. RXRE TXWE RXOIF TXUIF  errors n`) | | yes | yes |
| `p` | Statistics of each module in the build. ENC28J60: controller, ARP, IP, ICMP, UDP, syslog, SNTP, DHCP, DNS, TCP, HTTP. WIZnet: HTTP, DHCP, SNTP, DNS, syslog, then the `d` status. The SNTP line: requests, replies, bad, timeouts, no route, stratum, and `rejected` where `SNTP_MAX_STEP_S` is set | `STACK_STATS` | yes | yes |
| `r` | Resolve the router's MAC address (ARP) | | yes | - |
| `a` | Resolve the address typed next: type it after `IP: ` and press Enter | | yes | - |
| `g` | Gratuitous ARP: announce our address | | yes | - |
| `c` | Show the ARP cache | | yes | - |
| `x` | Clear the ARP cache | | yes | - |
| `f` | Receive filter: all frames / normal | | yes | - |
| `i` | Ping the router | `STACK_PING` | yes | yes |
| `e` | Ping the address typed next (after `IP: `, then Enter) | `STACK_PING` | yes | yes |
| `l` | Send a syslog test message, `Console msg n` | `STACK_SYSLOG` | yes | yes |
| `t` | Show the time (UTC) | `STACK_SNTP` | yes | yes |
| `y` | Update the time now | `STACK_SNTP` | yes | yes |
| `w` | Renew the DHCP lease, or get one; then show the address | `STACK_DHCP` | yes | yes |
| `n` | Look up `DNS_NAME1`-`DNS_NAME3`. `failed <n>`: 1 no DNS server, 2 bad name, 3 no answer, 4 name not found, 5 server error | `STACK_DNS` | yes | yes |
| `u` | Serial to UDP counters: sent, received (and rejected, unreachable with a fixed peer) | `STACK_SERIAL_UDP` | yes | yes |

The programs and their console:

| Program | Console |
|---|---|
| `ENC28J60_16F18877.gcb` | none (headless, `STACK_CONSOLE 0`) |
| `ENC28J60_16F18877_Debug.gcb` | `?`, `d` (also the SPI state), `h`, `c`, `t`, `y`; it also prints Link up / down, each time update and `up <minutes> min` every minute |
| `ENC28J60_18F47Q43.gcb`, `ENC28J60_PICWEB*.gcb`, `ENC28J60_PDN2_*.gcb` | every key of the ENC28J60 column (serial to UDP is off: no `u`) |
| `WIZNET_18F47Q43_W5200-8.gcb`, `WIZNET_18F47Q43_W5500-9.gcb` | every key of the WIZnet column (serial to UDP is off: no `u`) |
| `WIZNET_MEGA328P_W5100-10.gcb` | no keys; at **9600 8N1** it prints the firmware name and build, `W5100 ok` or `W5100 not answering`, the SD card (`SD card n MB, FATnn` or `No SD card`), the address, each `Time set hh:mm` and `W5100 reset found - set up again (n)` |
| `RTL8019_PICDEMNET.gcb` | none (the LCD shows the address and the values) |

Lines the stack prints by itself: `Link up` / `Link down`, `MQTT ready` / `MQTT lost`, `RX behind - receive reset (n)`
(ENC28J60), `WIZnet chip reset found - set up again (n)`, `Lease mask / gateway not usable - the fixed ones used`
(WIZnet), and on a time update `SNTP <server>` followed by the time, `no answer` or `answer rejected (n)`.

## Syslog

With `STACK_SYSLOG 1` the programs send syslog messages over UDP to port 514 of `SYSLOG_IP1`-`SYSLOG_IP4`, priority
134 (facility local0, severity informational), tagged with the board's host name (`DHCP_HOSTNAME`):
`<134>wiz5200-8: Time set 09:57:45`.

| Message | When | Programs |
|---|---|---|
| `Start <program> build <n> <dd/mm/yyyy hh:mm>, reset <cause>, <DHCP or fixed>, MAC <mac>, link <s> s (or no link), web 80, MQTT <broker>` | Once after start-up. Reset cause: power-on, brown-out, stack, watchdog, software, MCLR, other. The web and MQTT parts only when switched in | ENC28J60, WIZnet |
| `Time set hh:mm:ss` | Each time the time is set from the time server (start-up, then every `SNTP_INTERVAL_S`, 900 s) | all with SNTP and syslog |
| `Time answer rejected, n so far` | A time answer more than `SNTP_MAX_STEP_S` from the running time was not used; asked again in 60 s | `WIZNET_18F47Q43_W5200-8.gcb` (its board sets `SNTP_MAX_STEP_S 10`) |
| `Console msg n` | The console key `l` | ENC28J60, WIZnet |
| `Ethernet controller reset found and set up again, n so far` | The ENC28J60 was found reset and set up again; sent once the link is back | ENC28J60 programs |
| `WIZnet chip reset found and set up again, n so far` | The W5200 / W5500 was found reset (MAC or IP address gone, two checks in a row) and set up again; sent once the link is back. Plugging a PICkit into the board can cause this | WIZnet W5200 / W5500 |
| `SPI error flags 0x.. <RXRE TXWE RXOIF TXUIF>, n so far` | The 18F47Q43's SPI1 module set an error flag during a WIZnet read or write; at most once a second | WIZnet W5200 / W5500 |
| `Start WIZNET_MEGA328P_W5100-10 build <n> <dd/mm/yyyy hh:mm>, fixed, MAC 00:1E:C0:00:00:0A, web 80, SD FATnn` (or `no SD card`) | Once after start-up; tag `wiz5100-10` | `WIZNET_MEGA328P_W5100-10.gcb` |
| `W5100 reset found and set up again, n so far` | The W5100 was found reset and set up again | `WIZNET_MEGA328P_W5100-10.gcb` |

`ENC28J60_16F18877.gcb` (and its Debug build) and `RTL8019_PICDEMNET.gcb` send no syslog messages as these are not configured.

## Ethernet Adapters

The WIZnet adapters and how each board connects them. The images are in `images`: each module pin, and the
microcontroller port it goes to. Colours: 0V0 black, 3V3 (5V0 on the Uno) red, SPI green, PWDN / reset / interrupt
blue, not connected grey.

### W5200 module - `WIZNET_18F47Q43_W5200-8.gcb`

PIC18F47Q43 at 3V3, SPI1 Master 4 MHz: CS RA5, RESET RB4, SCK RB1, MOSI from SDO RB3, MISO to SDI RB0. The module's
interrupt output is not connected; PWDN is tied to 0V0.

![W5200 module and the PIC18F47Q43 ports](images/WIZ5200.png)

### W5500 module (WIZ850io) - `WIZNET_18F47Q43_W5500-9.gcb`

PIC18F47Q43 at 3V3, SPI1 Master 4 MHz: the same ports as the W5200 board. The module's interrupt output is not
connected; the W5500 module has no PWDN (that pin is NC).

![W5500 module and the PIC18F47Q43 ports](images/WIZ5500.png)

### W5100 Ethernet shield - `WIZNET_MEGA328P_W5100-10.gcb`

Arduino Uno (ATmega328P at 5V0) and the Arduino Ethernet shield with its microSD card, hardware SPI Master 4 MHz:
W5100 CS PB2, SD card CS PD4, MOSI PB3, MISO PB4, SCK PB5.

![Arduino Uno and Ethernet shield ports](images/W5100_UNO.png)