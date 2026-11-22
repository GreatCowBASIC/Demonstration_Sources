# Networking libraries

The libraries for the network programs in `Ethernet_Solutions` (ENC28J60, WIZnet, RTL8019) and `WIFI_Solutions` (ESP8266).
A program names this folder in `#option IncludePath`, for example
`#option IncludePath "..\..\libraries;..\hardware\18F47Q43"` (from `Ethernet_Solutions\ENC28J60_STACK`) or
`#option IncludePath "..\..\libraries;..\hardware\18F27Q43_ESP"` (from `WIFI_Solutions\ESP_STACK`).

## The naming rule (22/11/2026)

| Prefix | Meaning | Used by |
|---|---|---|
| `NET_` | The network layer: the same file on every board. Its calls never name a chip | every board |
| `ENC28J60_`, `ENC_` | The ENC28J60 chip (and the Ethernet built into the PIC18F67J60 / 97J60 family) | ENC28J60 boards only |
| `WIZ_`, `W51_` | The WIZnet W5200 / W5500 (`WIZ_`) and W5100 (`W51_`) | WIZnet boards |
| `ESP_` | The ESP8266 on ESP-AT, over a UART | the ESP board |
| `RTL8019_` | The RTL8019AS on the original PICDEM.net | that board |

Before 22/11/2026 the shared libraries were called `ENC28J60_<name>.h` and their calls `ENC_...`, which suggested they were
for the ENC28J60 only. A chip's driver and its stack file are the only places that know the chip.

## The `NET_` libraries (shared)

| Library | What |
|---|---|
| `NET_ARP.h` | ARP reply, request, cache, gratuitous announcement, conflict detection; the device's address in `Net_IP1-4` |
| `NET_IPv4.h` | receive checks, routing, header building, `NetChecksum` |
| `NET_ICMP.h` | ping reply and ping client |
| `NET_UDP.h` | UDP receive checks, echo, `UDP_Send` |
| `NET_DHCP.h` | DHCP client |
| `NET_DNS.h` | DNS resolver, `DNS_Resolve` |
| `NET_SNTP.h` | SNTP client |
| `NET_Syslog.h` | syslog client (the tag is the board's `DHCP_HOSTNAME`) |
| `NET_TCP.h` | TCP: server connections, a client connection, streams |
| `NET_HTTP.h` | HTTP server: pages through program functions, live values, action links, JSON |
| `NET_MQTT.h` | MQTT 3.1.1 client, Home Assistant discovery |
| `NET_Console.h` | the console: serial port or a TCP terminal |
| `NET_SerialUdp.h` | serial to UDP bridge |

On the WIZnet and ESP boards the chip does ARP, IPv4, ICMP, TCP and UDP itself. Their stack file (`WIZ_Stack.h`,
`ESP_Stack.h`) then provides the same TCP and UDP calls on the chip's sockets or links, so `NET_HTTP.h`, `NET_MQTT.h`,
`NET_Console.h`, `NET_DHCP.h` (WIZnet), `NET_SNTP.h`, `NET_DNS.h`, `NET_Syslog.h` and `NET_SerialUdp.h` are used unchanged.

## The chip drivers and stacks

| File | What |
|---|---|
| `ENC28J60_Driver.h` | the ENC28J60 over SPI: start-up checks, receive, transmit, status, statistics |
| `ENC28J60_J60Driver.h` | the same calls for the Ethernet built into the PIC18F67J60 / 97J60 family |
| `ENC28J60_Stack.h` | the stack for the ENC28J60 boards: the one include of a program; includes the `NET_` libraries by switch (`STACK_ICMP`, `STACK_UDP`, `STACK_HTTP` ...) |
| `WIZ_Driver.h` | the WIZnet W5200 / W5500: SPI frames, sockets, copying between `EthFrame` and the socket buffers |
| `WIZ_Stack.h` | the stack for the WIZnet boards (TCP and UDP shims on the sockets, socket watchdog) |
| `W5100_Driver.h` | the W5100 on the Arduino Uno shield |
| `ESP_Driver.h` | the ESP8266 on ESP-AT: UART2, receive ring, AT commands, links |
| `ESP_Stack.h` | the stack for the ESP board (TCP and UDP shims on the ESP's links) |
| `RTL8019_Driver.h` | the RTL8019AS (NE2000) of the original PICDEM.net |
| `SerialRxBuffer.h` | the interrupt receive ring for the console UART |

## What a stack provides to the `NET_` libraries

Every stack file (and the ENC28J60 drivers) defines these names, so the shared libraries and the programs call the same
thing on every board:

| Name | What |
|---|---|
| `NET_Service` | do the pending work: handle received frames, links and sockets. The program calls it as often as it can |
| `NET_Transmit` | send the frame or datagram built in `EthFrame` |
| `NET_RxLen` | length of the frame just received (the ENC28J60 drivers; used by `NET_ARP.h` and `NET_IPv4.h`) |
| `NET_LinkUp` | 1 while the network link is up |
| `NET_LinkIsUp` | read the link now, return 1 when it is up |
| `NET_ShowStatus` | print the chip's status on the console (key `d`) |

## Renamed on 22/11/2026

| Was | Now |
|---|---|
| `ENC28J60_ARP.h` `_Console.h` `_DHCP.h` `_DNS.h` `_HTTP.h` `_ICMP.h` `_IPv4.h` `_MQTT.h` `_SerialUdp.h` `_SNTP.h` `_Syslog.h` `_TCP.h` `_UDP.h` | `NET_ARP.h` `NET_Console.h` `NET_DHCP.h` `NET_DNS.h` `NET_HTTP.h` `NET_ICMP.h` `NET_IPv4.h` `NET_MQTT.h` `NET_SerialUdp.h` `NET_SNTP.h` `NET_Syslog.h` `NET_TCP.h` `NET_UDP.h` |
| `ENC_Service` | `NET_Service` |
| `ENC_Transmit` | `NET_Transmit` |
| `ENC_RxLen` | `NET_RxLen` |
| `ENC_LinkUp` | `NET_LinkUp` |
| `ENC_LinkIsUp` | `NET_LinkIsUp` |
| `ShowENCStatus` | `NET_ShowStatus` |

Everything else called `ENC_...` (the registers, `ENC_Init`, `ENC_SPI_SPEED`, `ENC_RxFilter` ...) is the ENC28J60 chip's
own and did not change. A program written for the old names needs these replacements and the new include path.
Behaviour did not change; the programs were compiled before and after (0 errors, 0 warnings, RAM identical).

## Each library's header

Every file starts with a header: what it does, what the program must define, `@date` and the list of changes.
Keep that list up to date and set `@date` when a library changes.
