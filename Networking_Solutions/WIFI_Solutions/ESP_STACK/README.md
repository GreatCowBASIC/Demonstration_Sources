# ESP_18F27Q43_8266-11 - the web site, MQTT and UDP services on a PIC18F27Q43 with an ESP8266 (Wi-Fi)

The 022 WIZnet program on a 28-pin PIC18F27Q43 with a D1 mini (ESP8266, Espressif's stock **ESP-AT v2.3.0.0**) in place of
the WIZnet chip. The ESP does Wi-Fi, DHCP, ARP, IPv4, ICMP, TCP and UDP. The PIC sends AT commands and moves data between
`EthFrame` and the ESP's links. `ESP_Stack.h` gives the shared `NET_` application libraries (`NET_HTTP.h`,
`_MQTT.h`, `_Console.h`, `_SNTP.h`, `_DNS.h`, `_Syslog.h`) the TCP and UDP calls they use. Those libraries are the same
files the ENC28J60 and WIZnet programs use (`..\..\libraries`, see its README): the ESP needed no change to any of them.

Name on the network: **PICandESPWebserver-11** (DHCP host name, router DNS `PICandESPWebserver-11.fritz.box`, MQTT client
ID, topics and Home Assistant device).

## Files

| Path | What |
|---|---|
| `ESP_18F27Q43_8266-11.gcb` | the program (switches, addresses, pages, the functions the stack calls) |
| `..\..\libraries\ESP_Driver.h` | UART2, receive ring, AT command layer, line parser, links, UDP and ping helpers, status |
| `..\..\libraries\ESP_Stack.h` | the stack: `Stack_Init`, `Stack_StartAddress`, `Stack_Tick`, `NET_Service`, the TCP and UDP shims |
| `..\hardware\18F27Q43_ESP\hardwareconfig.h` | chip, configuration, PPS, device names (`ESP_HOSTNAME`, and `DHCP_HOSTNAME` for the syslog tag), includes the driver |
| `..\hardware\18F27Q43_ESP\wificredentials.h` | the Wi-Fi network to join: `WIFI_SSID` and `WIFI_PASSWORD`, or nothing (the network stored in the ESP) |
| `..\hardware\18F27Q43_ESP\mqttcredentials.h` | the MQTT login for Home Assistant: `MQTT_USER` and `MQTT_PASSWORD` (both required; keep your values out of the repository, see its header) |
| `..\hardware\18F27Q43_ESP\HADiscovery.json` | Home Assistant discovery (AN0, AN1, switches RA2-RA7) |
| `PageHome.htm` `PageConfig.htm` `PageSolution.htm` `PageValues.h` | the web pages (from 022, text changed for this board) |
| `configuration_tool\` | `ESP_AT_ConfigTool_18F27Q43.gcb` (console and ESP pass-through: type AT commands), `FLASH_ESP_AT.cmd` (put the ESP-AT firmware back), `ESP_DIAG.cmd` (find out why the ESP does not answer); see its README |
| `ESP_STACK_Wiring.html` | the wiring: PC, USB-TTL adapter, PIC and D1 mini, pin by pin, the speeds and what runs over each link (open in a browser) |
| `ESP_TCPIP_Layers.html` | the TCP/IP layers and where this solution sits: what the PIC does, what the ESP does, the AT-command link (open in a browser) |

## Hardware

| Signal | PIC pin | To |
|---|---|---|
| Console UART (PC, 115200 8N1, CR+LF) TX / RX | RC0 (and RC5) / RC1 | the PC's USB-TTL adapter (CP210x or alternative, 3.3 V logic): its RX / its TX, and GND |
| ESP reset | RB4 | RST (low resets) |
| ESP UART TX | RC6 | D7 (GPIO13, the ESP's AT RX) |
| ESP UART RX | RC7 | D8 (GPIO15, the ESP's AT TX), 2.2k to G |
| Ground | VSS | G |
| Analog inputs | RA0, RA1 (AN0, AN1) | the dashboard's two ADC bars. These two pins are only ever analog: never set, driven or read as digital pins; the PORTA card on the dashboard shows RA2-RA7 only |
| Outputs `/t2`-`/t7`, MQTT `led/2`-`led/7` | RA2-RA7 | |

- The full wiring, with the speeds and what runs over each link: `ESP_STACK_Wiring.html`.
- **D8 needs a 2.2k pull-down to ground** (it must be low when the ESP starts). Leave D1 (GPIO5) unconnected.
- **Never connect the D1 mini's TX/RX pins (as marked on the D1 mini PCB) to the PIC USART:** these TX/RX are
  associated with the USB interface (the boot ROM's text at 74880, and flashing). For normal operation the AT command
  interface is on D7/D8 only (ESP-AT for the WROOM-02: `factory_param.bin` TX GPIO15, RX GPIO13). The start-up log of
  the bootloader and the AT firmware is on D4 (GPIO2).
- **RST:** while RB4 holds RST high (the stack's driver does), the D1 mini's RESET button and esptool's USB reset do not
  work. To flash the ESP, take the RST wire off, hold the PIC in reset, or run `ESP_AT_ConfigTool_18F27Q43.gcb`, which
  only drives RST low.
- 3.3 V part. The ESP takes its own supply (Wi-Fi peaks about 0.5 A).
- **The ESP's UART** is chosen in the board file: `ESP_UART 2` (UART2, here). The driver switches that UART on itself (it does not rely on the compiler's serial init, which a program with no console does not get), and is conditional on `ESP_UART`: 1 or 2. A chip with one UART uses `ESP_UART 1` and has no serial console (`STACK_CONSOLE 0`; the build says so otherwise).
- **Internal UART numbers** are the other way round to the wiring: `NET_Console.h` and `SerialRxBuffer.h` use UART1,
  so PPS routes UART1 to the console pins (RC0/RC1) and UART2 to the ESP (RC6/RC7).

## Configuration

- Switches in the program: `STACK_ICMP 1` (the ESP answers ping), `STACK_PING 1` (ping client by `AT+PING`), `STACK_UDP 1`,
  `STACK_SYSLOG 1`, `STACK_SNTP 1`, `STACK_DNS 1`, `STACK_TCP 1`, `STACK_HTTP 1`, `STACK_MQTT 1`, `STACK_STATS 1`,
  `STACK_CONSOLE 1`. **Must be 0** (the script stops the build): `STACK_DHCP` (the ESP does DHCP, shown as "DHCP (by the
  ESP)" and ON on `/c`), `STACK_UDP_ECHO`, `STACK_SERIAL_UDP`, and `STACK_CONSOLE 2` (the ESP has one server port).
- `ESP_BAUD` (before the board file): the ESP's UART speed after start-up: 115200, 460800 or 921600. **460800** is used.
  The ESP starts at 115200 and `AT+UART_CUR` changes it (not stored: a reset brings it back). If the ESP does not answer at
  the new speed it is reset and stays at 115200 (`d` says so).
- Wi-Fi: the ESP keeps the network it was given. (Join test 22/11/2026: `AT+CWJAP` stores the network even when the join
  fails, which left the ESP without its network; the driver now sends `AT+SYSSTORE=0`, `AT+CWJAP`, `AT+SYSSTORE=1` - ESP-AT v2.3.0.0 has no `AT+CWJAP_CUR` - three tries, `" , \` escaped.) To have the program join one, define `WIFI_SSID` and `WIFI_PASSWORD`
  in `..\hardware\18F27Q43_ESP\wificredentials.h`, which this program and the tutorial steps include (sent to the ESP, never
  printed or logged). It is committed with both lines commented out: keep your values out of the repository (see its header).
- `ETH_BUFFER_SIZE 1100`: a reply goes out in pieces of up to 1024 bytes after 54 bytes of headers (`AT+CIPSEND` takes 2048).

## How the ESP's links are used

| Link | Use |
|---|---|
| 0 and 1 | web server (`CIPSERVERMAXCONN=2`), TCP connection 0 to the libraries, served one at a time |
| 3 | UDP, mode 2 (destination per datagram), opened on the local port of the datagram sent: SNTP, syslog, DNS |
| 4 | MQTT client, TCP connection 1 |

TCP data is received in passive mode (`CIPRECVMODE=1`, `+IPD,link,length` then `AT+CIPRECVDATA`); `CIPDINFO=1` gives the
peer's address, which the DNS library checks. `AT+SLEEP=0` (no modem sleep) is sent at start-up.

## Console (the USB-TTL adapter's COM port, 115200 8N1)

`?` help, `d` ESP status (version, address, signal, links, the ESP's own `AT+CIPSTATUS`, UART2 speed, modem sleep, reset pin
seen, UART errors), `h` address, `p` statistics, `i` / `e` ping the router / an address, `l` syslog test, `t` / `y` show /
update the time, `n` look up the three DNS names.

## Results (21/11/2026, on the rig)

| Check | Result |
|---|---|
| Build | 27238 words (41.6%), 3313 bytes RAM (40.4%), 0 errors, 0 warnings |
| Start-up | ESP reset by the pin ("ready" seen), set up, address from DHCP, SNTP, MQTT ready |
| Ping the board | 3-5 ms (modem sleep off; was about 49 ms with sleep on) |
| DNS name on the router | `PICandESPWebserver-11.fritz.box` |
| SNTP (time.nist.gov by DNS), DNS, ping client, syslog to the NAS | working |
| Pages at 115200 | `/` 754 ms, `/c` 765, `/s` 785, `/v` 187 (40 requests each, 0 failed) |
| Pages at **460800** | **`/` 364 ms, `/c` 457, `/s` 466, `/v` 89** (40 each, 0 failed) |
| Pages at 921600 | `/` 533 ms, `/c` 422, `/s` 649, `/v` 88 (0 failed): no better than 460800 |
| Back-to-back requests (Invoke-WebRequest 40, curl 30) | 0 failed |
| UART2 errors | overrun 0, framing 0, ring drops 0 |

## Lessons

- A client that has the whole reply closes and connects again at once, and the ESP gives the new connection the **same link
  number**. A late `AT+CIPCLOSE` for the old reply then closed the new connection (the request stalled until the client
  timed out: 15 to 30% of back-to-back requests). The stack now handles the ESP's events first and closes only when the link
  is still the connection the reply was for (`ESP_CloseOurs`); `ESP_Close` tries up to three times, because the ESP refuses
  the close while it is still sending.
- `AT+CIPMUX=1` fails while a server is running. Without the reset pin working the ESP was not reset, so the set-up closes
  the server and the links first.
- Modem sleep adds 10 to 180 ms to every answer: `AT+SLEEP=0`.
- The AT command is `ERROR` while the ESP is busy; every command waits for the previous one to end.

## Known limits

- The TCP terminal (telnet), UDP echo and the serial-to-UDP bridge are not possible with ESP-AT.
- The ESP gives the peer address of a web request only on `CIPDINFO`; the pages do not use it.
- The MQTT message buffer is 100 bytes: the longer device name leaves the CONNECT packet at 94 bytes.
- Not yet tested: Wi-Fi access point off and on (rejoin), the ESP's supply off during a run (power cuts have restarted the
  whole rig and it came back by itself), 50-of-50 dashboards in two browsers at once.
