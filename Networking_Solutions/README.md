# Networking Solutions

TCP/IP networking for GCBASIC: web servers, MQTT with Home Assistant, SNTP time, DHCP, DNS and syslog on PIC (and AVR)
microcontrollers, with the network chip chosen by board.

| Folder | What it is |
|---|---|
| `Ethernet_Solutions` | Wired: the Microchip ENC28J60 (and the Ethernet built into the PIC18F67J60 / 97J60), the WIZnet W5200 / W5500 / W5100, the RTL8019AS. Programs, boards, web pages, a six-step tutorial |
| `WIFI_Solutions` | Wi-Fi: an ESP8266 (D1 mini) running Espressif's ESP-AT, driven over a UART by a PIC18F27Q43: `ESP_STACK` (the full web site, MQTT, SNTP, DNS, syslog) and `tutorial` (six steps to a web server of your own, as `Ethernet_Solutions\Tutorial`) |
| `libraries` | The libraries all the programs use. The shared network layer is `NET_<name>.h`; the chip drivers and stacks keep their chip's prefix. See its README |

The programs find the libraries with `#option IncludePath "..\..\libraries;..\hardware\<board>"`, so keep the three folders
side by side as they are.

The same web site (`/`, `/c`, `/s`, `/v`, `/t0` to `/t7`), MQTT, SNTP, DNS and syslog run on every board; only the chip's
driver and its stack file differ.
