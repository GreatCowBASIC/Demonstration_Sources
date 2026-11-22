//--------------------------------------------------------------------------------------------------------------------------------
// Hardware configuration - PIC18F27Q43 (28-pin) with a D1 mini (ESP8266, ESP-AT v2.3.0.0) for Wi-Fi
//
// The PIC's chip, configuration, PPS and console, with the ESP on UART2. The ESP does Wi-Fi, DHCP, ARP, IP, ICMP, TCP, UDP.
// Network addresses and test settings stay in the program.
//
// A program selects this board with   #option IncludePath "..\..\libraries;..\hardware\18F27Q43_ESP"
//                             and     #include <hardwareconfig.h>   (before the libraries)
//
// The program defines before including this file:
//   USART_BAUD_RATE        the console speed, e.g. 115200 (only with a serial console, STACK_CONSOLE 1)
//
// Board: PIC18F27Q43 (28-pin), 64 MHz internal oscillator, 3.3 V.
//   Console   UART1 on RC0 (TX, and RC5) and RC1 (RX): the PC's COM8, 115200. NET_Console.h and SerialRxBuffer.h use
//             UART1, so the console pins are routed to it by PPS (the pins are those of CH376_USART_DataLogger_18F27Q43.gcb)
//   ESP       UART2 on RC6 (TX, to D7 = GPIO13, the ESP's AT RX) and RC7 (RX, from D8 = GPIO15, the ESP's AT TX), 115200;
//             RB4 to the ESP's RST (low resets). D8 needs 2.2k to 0V0 (it must be low at the ESP's reset). D1 not connected
//   Analog    AN0 (RA0) and AN1 (RA1) are the dashboard's two values; RA2-RA7 are the outputs /t2-/t7 toggle
//
//@author    Evan R. Venn
//@licence   GPL
//@date      22/11/2026
//
// Changes:
//   21/11/2026  First version, from hardware\18F47Q43_WIZ\hardwareconfig.h
//   22/11/2026  ESP_UART 2: the UART the ESP is on (the driver is conditional on it)
//   22/11/2026  USART_BAUD_RATE is only required with a serial console (the check moved to ESP_Stack.h)
//   22/11/2026  DHCP_HOSTNAME (the syslog tag of the shared NET_Syslog.h); BOARD_POT, BOARD_LED and BOARD_LED_LAT for the
//               tutorial (names as in the PIC-WEB board file)
//--------------------------------------------------------------------------------------------------------------------------------

// ----- Chip

    #Chip 18F27Q43, 64
    #Config FEXTOSC = OFF               // no external oscillator
    #Config RSTOSC = HFINTOSC_64MHZ     // internal oscillator, 64 MHz
    #Config MCLRE = EXTMCLR             // MCLR pin is reset (programmer)
    #Config WDTE = OFF
    #Config LVP = OFF
    #Config BOREN = OFF
    #Config STVREN = ON
    #Config XINST = OFF
    #Config PPS1WAY = OFF               // PPS may be set more than once

    // No I2C1 baud rate check message from the compiler (I2C is not used on this board)
    #DEFINE MASKI2C1BAUDCHECKMESSAGE

// ----- Supply voltage

    #define SYSTEM_VDD_MV 3300

// ----- Serial ports

    // The serial console is UART1 (NET_Console.h and SerialRxBuffer.h use UART1): a program with a console (STACK_CONSOLE 1)
    // defines USART_BAUD_RATE, its speed, before this file; ESP_Stack.h stops the build if it does not. A program without a
    // console needs nothing here
    #define USART_BLOCKING

    // The ESP is on UART2 of this chip (ESP_UART 2), at the ESP-AT default speed; the driver switches it on itself.
    // A board with one UART puts the ESP on UART1 (ESP_UART 1) and has no serial console
    #define ESP_UART 2
    #define USART2_BAUD_RATE 115200
    #define USART2_BLOCKING

// ----- The ESP

    #define ESP_RESET  PortB.4
    #define ESP_HOSTNAME "PICandESPWebserver-11"
    #define DHCP_HOSTNAME "PICandESPWebserver-11"      // the syslog tag (NET_Syslog.h), same as the host name

    // Board I/O used by the tutorial (the main program does not use these names). The LED is on when its pin is high; the
    // program sets the pin as an output
    #define BOARD_POT     AN0                  // the voltage to read, RA0
    #define BOARD_LED     PortA.2              // an LED (RA2)
    #define BOARD_LED_LAT LATA.2

    // Hardware start-up. Only one #startup is allowed in a program, so all early set-up is here
    #startup PPSInit, 85

    Sub PPSInit
        // Console: UART1 on RC0 / RC1 (and RC5)
        U1RXPPS = 0x11          // RC1 is UART1 RX
        RC0PPS = 0x20           // RC0 is UART1 TX
        RC5PPS = 0x20           // RC5 is UART1 TX (second terminal)

        // ESP: UART2 on RC6 / RC7
        U2RXPPS = 0x17          // RC7 is UART2 RX, from the ESP's TX
        RC6PPS = 0x23           // RC6 is UART2 TX, to the ESP's RX
    End Sub

// ----- Device names (MQTT)

    #define MQTT_CLIENT_ID "PICandESPWebserver-11"
    #define MQTT_STATUS_TOPIC "PICandESPWebserver-11/status"
    #define MQTT_TOPIC_VALUES "PICandESPWebserver-11/values"
    #define MQTT_TOPIC_COMMAND "PICandESPWebserver-11/led/+"
    #define MQTT_COMMAND_PREFIX "PICandESPWebserver-11/led/"

// ----- Wi-Fi driver

    #include <ESP_Driver.h>

// ----- Report

Sub HardwarePrintConfig
    CONSOLE_Print ESP_HOSTNAME : CONSOLE_Print " PIC18F27Q43 " : CONSOLE_Number ChipMHz : CONSOLE_Print " MHz, ESP8266 on UART2"
    CONSOLE_CRLF
End Sub