//--------------------------------------------------------------------------------------------------------------------------------
// ESP stack - the one file a program includes for an ESP-AT Wi-Fi board (in place of ENC28J60_Stack.h / WIZ_Stack.h)
//
// The ESP does Wi-Fi, DHCP, ARP, IPv4, ICMP (ping) and TCP. This file gives the ENC28J60 stack's application libraries
// (NET_HTTP.h, NET_MQTT.h, NET_Console.h) the TCP calls they use, unchanged, on the ESP's links (the "TCP
// shim"), and the program the same start-up and service calls as WIZ_Stack.h.
//
// Step 3: TCP (web server, MQTT client) and UDP (SNTP, syslog, DNS) on one link. The ESP takes its address by DHCP.
//
// Links (the ESP's, CIPMUX=1):
//   0 and 1   web server, both on TCP_LISTEN_PORT (CIPSERVERMAXCONN=2), served one at a time (TCP connection 0 to the
//             libraries): a request is not read while the other link is still sending its reply
//   4         client (TCP connection 1): MQTT
//   3         UDP (mode 2: the destination changes with each datagram), opened on the local port of the datagram sent, shared by
//             SNTP, syslog and DNS; reopened when the port changes
//   2         free
// The TCP terminal (STACK_CONSOLE 2) is not possible: ESP-AT has one server port.
//
// The TCP shim (names and meaning as NET_TCP.h and WIZ_Stack.h):
//   TCP_SendStream(length, close)   a reply of length bytes; TCP_FillData builds it in pieces of up to TCP_MSS bytes at
//                                   EthFrame(TCP_DATA), each piece sent with AT+CIPSEND
//   TCP_Connect, TCP_ClientState, TCP_ClientBusy, TCP_ClientSend, TCP_ClientClose     the client (link 4)
//   TCP_ConnState, TCP_ConnBusy, TCP_ConnSend                                           any connection
//   Received data: TCP_HandleData with TCP_Conn, TCP_RxData (= TCP_DATA), TCP_RxLength. The web server gets the first
//   part of each request only (the rest is dropped). The peer's address is not known (EthFrame(IP_SRC ...) = 0)
//
// The UDP shim keeps the names of NET_UDP.h / WIZ_Stack.h (UDP_Send, NET_Transmit, ARP_Resolve, IP_BuildHeaderTo ...), so
// NET_SNTP.h, _DNS.h and _Syslog.h are used unchanged. The ping client (ICMP_Ping) uses AT+PING.
//
// The program calls ESP_Init (the driver), Stack_Init, Stack_StartAddress, Stack_Tick once a second and NET_Service as
// often as it can. NET_LinkIsUp, NET_LinkUp and NET_ShowStatus are here under their ENC28J60 names.
//
// Needs ESP_Driver.h (included by the board file), NET_Console.h, NET_HTTP.h, NET_MQTT.h.
//
//@author    Evan R. Venn
//@licence   GPL
//@date      22/11/2026
//
// Changes:
//   21/11/2026  First version (step 2: TCP)
//   21/11/2026  Step 3: UDP shim on link 3 (SNTP, syslog, DNS), the ESP's DNS server, ping client by AT+PING
//   21/11/2026  Step 4: pieces up to 1024 bytes; the close after a reply is skipped when the link already closed or a new
//                    connection took its number (a back-to-back request stalled); UART speed by ESP_BAUD
//   22/11/2026  The shared application libraries are now NET_<name>.h (were ENC28J60_<name>.h)
//                    Calls renamed: ENC_Service to NET_Service, ENC_Transmit to NET_Transmit, ENC_LinkUp to NET_LinkUp, ENC_LinkIsUp to NET_LinkIsUp, ShowENCStatus to NET_ShowStatus
//--------------------------------------------------------------------------------------------------------------------------------

// ----- Switches: each 0 or 1 (console 0 or 1); step 2 has no UDP

    #script
        if STACK_TCP <> 1 then
            if STACK_HTTP = 1 then
                Error HTTP needs TCP - set the TCP switch to 1
            end if
            if STACK_MQTT = 1 then
                Error MQTT needs TCP - set the TCP switch to 1
            end if
        end if
        if STACK_CONSOLE = 2 then
            Error The TCP terminal is not possible with ESP-AT (one server port) - set the console switch to 0 or 1
        end if
        if STACK_CONSOLE = 1 then
            if nodef(USART_BAUD_RATE) then
                Error The serial console needs its speed - define USART_BAUD_RATE in the program before the board file
            end if
        end if
        if ESP_UART = 1 then
            if STACK_CONSOLE <> 0 then
                Error The serial console needs UART1 which the ESP uses here - set the console switch to 0
            end if
        end if
        if STACK_DHCP = 1 then
            Error The ESP does DHCP itself - set the DHCP switch to 0
        end if
        if STACK_SERIAL_UDP = 1 then
            Error Serial to UDP is not possible with ESP-AT - set the switch to 0
        end if
        if STACK_UDP = 0 then
            if STACK_SNTP = 1 then
                Error SNTP needs UDP - set the UDP switch to 1
            end if
            if STACK_DNS = 1 then
                Error DNS needs UDP - set the UDP switch to 1
            end if
            if STACK_SYSLOG = 1 then
                Error Syslog needs UDP - set the UDP switch to 1
            end if
        end if
        if STACK_UDP_ECHO = 1 then
            Error UDP echo is not possible with ESP-AT - set the switch to 0
        end if
        Info ESP stack PING STACK_PING UDP STACK_UDP DHCP STACK_DHCP SNTP STACK_SNTP DNS STACK_DNS SYSLOG STACK_SYSLOG TCP STACK_TCP HTTP STACK_HTTP MQTT STACK_MQTT STATS STACK_STATS CONSOLE STACK_CONSOLE
    #endscript

// ----- TCP names the libraries use (as NET_TCP.h)

    #ifndef TCP_LISTEN_PORT
        #define TCP_LISTEN_PORT 80
    #endif
    #ifndef TCP_IDLE_S
        #define TCP_IDLE_S 10
    #endif

    // Data in EthFrame starts where it does in an ENC28J60 frame (Ethernet 14 + IPv4 20 + TCP 20), so the libraries'
    // buffers and checks are the same
    #define TCP_DATA 54
    // A piece of a reply: what the frame buffer holds after the headers, at most 1024 (AT+CIPSEND takes up to 2048)
    #script
        TCP_MSS = ETH_BUFFER_SIZE - 54
        if TCP_MSS > 1024 then
            TCP_MSS = 1024
        end if
    #endscript
    #define IP_SRC 26

    // Connection states the libraries test (NET_TCP.h values); TCP_LISTEN also means closed for the client
    #define TCP_LISTEN       0
    #define TCP_SYN_RCVD     1
    #define TCP_ESTABLISHED  2
    #define TCP_FIN_WAIT_1   3
    #define TCP_CLOSE_WAIT   7
    #define TCP_SYN_SENT     8

    // Stack_Tick results
    #define STACK_TICK_NOTHING 0
    #define STACK_TICK_LINK_UP 1
    #define STACK_TICK_LINK_DOWN 2
    #define STACK_TICK_ESP_RESTART 3

    // The ESP's links
    #define ESP_LINK_WEB    0
    #define ESP_LINK_WEB2   1
    #define ESP_LINK_CLIENT 4
    #define ESP_LINK_UDP    3

    // IPv4 and UDP names the UDP libraries use (as NET_IPv4.h / NET_UDP.h): the libraries build and read their
    // datagrams in EthFrame with this layout; the ESP adds the real headers
    #define IP_VERHL      14
    #define IP_PROTO      23
    #define IP_DATA       34
    #define IP_HEADER_LENGTH 20
    #define IP_PROTO_ICMP 1
    #define IP_PROTO_TCP  6
    #define IP_PROTO_UDP  17
    #define UDP_SRCPORT   34
    #define UDP_DSTPORT   36
    #define UDP_LENGTH    38
    #define UDP_CHECKSUM  40
    #define UDP_DATA      42
    #define UDP_HEADER_LENGTH 8
    #define ARP_NOT_FOUND 255

    // The ping client
    #ifndef ICMP_PING_COUNT
        #define ICMP_PING_COUNT 4
    #endif

// ----- Libraries

    // Millis() for the program's one-second tick
    #include <millis.h>
    #include <NET_Console.h>
    #if STACK_HTTP = 1
        #include <NET_HTTP.h>
    #endif
    #if STACK_MQTT = 1
        #include <NET_MQTT.h>
    #endif
    #if STACK_SNTP = 1
        #include <NET_SNTP.h>
    #endif
    #if STACK_DNS = 1
        #include <NET_DNS.h>
    #endif
    #if STACK_SYSLOG = 1
        #include <NET_Syslog.h>
    #endif

    // DNS server when the ESP gives none, as WIZ_Stack.h
    #ifndef DNS_SERVER1
        #define DNS_SERVER1 IP_GATEWAY1
        #define DNS_SERVER2 IP_GATEWAY2
        #define DNS_SERVER3 IP_GATEWAY3
        #define DNS_SERVER4 IP_GATEWAY4
    #endif

// ----- Variables

    // The connection the libraries are working on, and the data received on it
    Dim TCP_Conn As Byte
    Dim TCP_RxData, TCP_RxLength As Word

    // The address (for the program and the pages, as NET_ARP.h / NET_IPv4.h)
    Dim Net_IP1, Net_IP2, Net_IP3, Net_IP4 As Byte
    Dim Net_Mask1, Net_Mask2, Net_Mask3, Net_Mask4 As Byte
    Dim Net_Gateway1, Net_Gateway2, Net_Gateway3, Net_Gateway4 As Byte

    // Wi-Fi state as Stack_Tick last saw it
    Dim NET_LinkUp As Byte

    // Per link 0-4: the stream being sent (length, offset, close), the web request taken, seconds idle
    Dim ESP_StreamLength(4) As Word
    Dim ESP_StreamOffset(4) As Word
    Dim ESP_StreamClose(4)
    Dim ESP_Streaming(4)
    Dim ESP_Handled(4)
    Dim ESP_Idle(4)

    // Wi-Fi debounce, ticks since the last check of the ESP, checks of it that failed
    Dim ESP_LinkCount, ESP_AliveCount, ESP_AliveFails As Byte

    // The link whose data TCP_HandleData is working on (TCP_SendStream starts its stream there)
    Dim ESP_CurLink As Byte

    // UDP (as NET_UDP.h / NET_IPv4.h): the datagram being sent or received, and where a sent one goes
    Dim UDP_SegLength, UDP_RxSrcPort, UDP_RxDstPort As Word
    Dim IP_Length As Word
    Dim IP_RxBroadcast As Byte
    Dim ESP_UdpPort As Word
    Dim ESP_UdpDst1, ESP_UdpDst2, ESP_UdpDst3, ESP_UdpDst4 As Byte
    // The one "ARP cache slot" (0): the host ARP_Resolve was last asked for (the ESP finds its MAC itself)
    Dim ESP_SlotIP1, ESP_SlotIP2, ESP_SlotIP3, ESP_SlotIP4 As Byte
    #if STACK_STATS = 1
        Dim Stat_UdpSent As Word
    #endif

// ----- Start-up

Sub Stack_Init
    // RAM is not cleared at reset
    Dim EspInitLink As Byte
    For EspInitLink = 0 To 4
        ESP_StreamLength(EspInitLink) = 0
        ESP_StreamOffset(EspInitLink) = 0
        ESP_StreamClose(EspInitLink) = 0
        ESP_Streaming(EspInitLink) = 0
        ESP_Handled(EspInitLink) = 0
        ESP_Idle(EspInitLink) = 0
    Next
    ESP_LinkCount = 0
    ESP_AliveCount = 0
    ESP_AliveFails = 0
    TCP_Conn = 0
    TCP_RxData = TCP_DATA
    TCP_RxLength = 0
    ESP_CurLink = 0
    NET_LinkUp = 0
    Net_IP1 = 0 : Net_IP2 = 0 : Net_IP3 = 0 : Net_IP4 = 0
    Net_Mask1 = 0 : Net_Mask2 = 0 : Net_Mask3 = 0 : Net_Mask4 = 0
    Net_Gateway1 = 0 : Net_Gateway2 = 0 : Net_Gateway3 = 0 : Net_Gateway4 = 0
    EthFrame(IP_SRC) = 0 : EthFrame(IP_SRC + 1) = 0 : EthFrame(IP_SRC + 2) = 0 : EthFrame(IP_SRC + 3) = 0
    #if STACK_HTTP = 1
        HTTP_Init
    #endif
    #if STACK_MQTT = 1
        MQTT_Init
    #endif
    ESP_UdpPort = 0
    UDP_SegLength = 0
    IP_Length = 0
    IP_RxBroadcast = 0
    ESP_SlotIP1 = 0 : ESP_SlotIP2 = 0 : ESP_SlotIP3 = 0 : ESP_SlotIP4 = 0
    #if STACK_STATS = 1
        Stat_UdpSent = 0
    #endif
    #if STACK_SNTP = 1
        SNTP_Init
    #endif
    #if STACK_DNS = 1
        DNS_Init
    #endif
    #if STACK_SYSLOG = 1
        Syslog_Init
    #endif
End Sub

Function Stack_StartAddress As Byte
    // Joins the network (when the program has WIFI_SSID), waits up to 30 s for the address from the ESP's DHCP, then
    // opens the web server. Returns 1 when the ESP has an address
    Dim EspStaWait As Byte
    ESP_Join
    ESP_Pump
    For EspStaWait = 1 To 30
        ESP_GetAddress
        If ESP_WifiUp = 1 Then Exit For
        Repeat 100
            ESP_Pump
            Wait 10 ms
        End Repeat
    Next
    NET_LinkUp = ESP_WifiUp
    Stack_StartAddress = ESP_WifiUp
    ESP_TakeAddress
    If NET_LinkUp = 1 Then
        ESP_GetRssi
        ESP_OpenServers
        #if STACK_DNS = 1
            Stack_SetDnsServer
        #endif
    End If
End Function

#if STACK_DNS = 1
Sub Stack_SetDnsServer
    // The ESP's DNS server (from its DHCP lease), else DNS_SERVER1-4
    ESP_GetDns
    If ESP_Dns(1) <> 0 Then
        DNS_SetServer ESP_Dns(1), ESP_Dns(2), ESP_Dns(3), ESP_Dns(4)
    Else
        DNS_SetServer DNS_SERVER1, DNS_SERVER2, DNS_SERVER3, DNS_SERVER4
    End If
End Sub
#endif

Sub ESP_TakeAddress
    // The ESP's address into the names the program and the pages use
    Net_IP1 = ESP_Ip(1) : Net_IP2 = ESP_Ip(2) : Net_IP3 = ESP_Ip(3) : Net_IP4 = ESP_Ip(4)
    Net_Mask1 = ESP_Mask(1) : Net_Mask2 = ESP_Mask(2) : Net_Mask3 = ESP_Mask(3) : Net_Mask4 = ESP_Mask(4)
    Net_Gateway1 = ESP_Gw(1) : Net_Gateway2 = ESP_Gw(2) : Net_Gateway3 = ESP_Gw(3) : Net_Gateway4 = ESP_Gw(4)
End Sub

Sub ESP_OpenServers
    // The web server on two links. AT+CIPSERVERMAXCONN must be set while no server runs
    Dim EspOsRes As Byte
    #if STACK_HTTP = 1
        EspOsRes = ESP_Cmd("AT+CIPSERVER=0")
        EspOsRes = ESP_Cmd("AT+CIPSERVERMAXCONN=2")
        ESP_Begin
        ESP_PutText "AT+CIPSERVER=1,"
        ESP_PutNumber TCP_LISTEN_PORT
        ESP_PutEnd
        EspOsRes = ESP_Wait(2000)
    #endif
End Sub

Function Stack_Tick As Byte
    // Once a second: the ESP's Wi-Fi state (the web server is opened when it comes up), a restart of the ESP, data the ESP
    // holds, the watchdog, MQTT. Returns STACK_TICK_LINK_UP, _LINK_DOWN or _ESP_RESTART when that happened
    Dim EspTkLink As Byte
    Stack_Tick = STACK_TICK_NOTHING
    ESP_Pump

    // The ESP restarted by itself ("ready"): set it up again
    If ESP_Restarted = 1 Then
        ESP_Restarted = 0
        ESP_Restarts++
        ESP_Pump
        EspTkLink = ESP_Configure
        If EspTkLink = 0 Then
            If ESP_SpeedFailed = 1 Then EspTkLink = ESP_Configure
        End If
        For EspTkLink = 0 To 4
            ESP_ResetLink EspTkLink
        Next
        NET_LinkUp = 0
        ESP_LinkCount = 0
        Stack_Tick = STACK_TICK_ESP_RESTART
        Exit Function
    End If

    // Is the ESP there? An AT every 10 s; two misses in a row and it is reset
    ESP_AliveCount++
    If ESP_AliveCount >= 10 Then
        ESP_AliveCount = 0
        If ESP_Cmd("AT") = 1 Then
            ESP_AliveFails = 0
        Else
            ESP_AliveFails++
            If ESP_AliveFails >= 2 Then
                ESP_AliveFails = 0
                EspTkLink = ESP_Init
                ESP_Restarts++
                For EspTkLink = 0 To 4
                    ESP_ResetLink EspTkLink
                Next
                NET_LinkUp = 0
                ESP_LinkCount = 0
                Stack_Tick = STACK_TICK_ESP_RESTART
                Exit Function
            End If
        End If
    End If

    // Wi-Fi: the event flag, a change counts only after 2 ticks in a row
    If ESP_WifiUp = NET_LinkUp Then
        ESP_LinkCount = 0
    Else
        ESP_LinkCount++
        If ESP_LinkCount >= 2 Then
            ESP_LinkCount = 0
            NET_LinkUp = ESP_WifiUp
            If NET_LinkUp = 1 Then
                ESP_GetAddress
                ESP_TakeAddress
                ESP_GetRssi
                ESP_OpenServers
                #if STACK_DNS = 1
                    Stack_SetDnsServer
                #endif
                Stack_Tick = STACK_TICK_LINK_UP
            Else
                For EspTkLink = 0 To 4
                    ESP_ResetLink EspTkLink
                Next
                Stack_Tick = STACK_TICK_LINK_DOWN
            End If
        End If
    End If

    // What the ESP holds for each link (a notice may have been missed)
    If NET_LinkUp = 1 Then
        If ESP_LinkState(0) = ESP_LINK_OPEN Or ESP_LinkState(1) = ESP_LINK_OPEN Or ESP_LinkState(4) = ESP_LINK_OPEN Then
            ESP_Begin
            ESP_PutText "AT+CIPRECVLEN?"
            ESP_PutEnd
            EspTkLink = ESP_Wait(1000)
        End If
    End If

    // No link may hang
    #if STACK_HTTP = 1
        ESP_Watchdog ESP_LINK_WEB
        ESP_Watchdog ESP_LINK_WEB2
    #endif
    #if STACK_MQTT = 1
        ESP_Watchdog ESP_LINK_CLIENT
    #endif

    #if STACK_MQTT = 1
        MQTT_Tick
    #endif
End Function

Sub ESP_ResetLink(In EspRsLink)
    // Forget the link's stream and request
    ESP_Streaming(EspRsLink) = 0
    ESP_Handled(EspRsLink) = 0
    ESP_Idle(EspRsLink) = 0
    ESP_LinkState(EspRsLink) = ESP_LINK_CLOSED
    ESP_Pending(EspRsLink) = 0
    If EspRsLink = ESP_LINK_UDP Then ESP_UdpPort = 0
End Sub

Sub ESP_Watchdog(In EspWdLink)
    // Once a second. A web link open for TCP_IDLE_S seconds with no data and nothing to send is closed; a client that has
    // been opening for that long is closed. An open MQTT connection may be quiet (it has its own keep-alive)
    If ESP_LinkState(EspWdLink) = ESP_LINK_CLOSED Then
        ESP_Idle(EspWdLink) = 0
        ESP_Handled(EspWdLink) = 0
        Exit Sub
    End If
    If ESP_LinkState(EspWdLink) = ESP_LINK_OPEN Then
        If ESP_ConnOf(EspWdLink) <> 0 Then
            ESP_Idle(EspWdLink) = 0
            Exit Sub
        End If
    End If
    ESP_Idle(EspWdLink)++
    If ESP_Idle(EspWdLink) >= TCP_IDLE_S Then
        ESP_Idle(EspWdLink) = 0
        ESP_Streaming(EspWdLink) = 0
        ESP_Close EspWdLink
    End If
End Sub

// ----- Service: as often as the program can

Sub NET_Service
    // Lines from the ESP, then each link: more of its stream, data received
    ESP_Pump
    #if STACK_HTTP = 1
        ESP_ServiceLink ESP_LINK_WEB
        ESP_ServiceLink ESP_LINK_WEB2
    #endif
    #if STACK_MQTT = 1
        ESP_ServiceLink ESP_LINK_CLIENT
    #endif
    #if STACK_UDP = 1
        ESP_UdpService
    #endif
End Sub

Sub ESP_ServiceLink(In EspSvLink)
    // One link: send more of its stream, pass received data on
    Dim EspSvConn, EspSvIndex As Byte
    Dim EspSvWant, EspSvRead As Word

    If ESP_LinkState(EspSvLink) <> ESP_LINK_OPEN Then
        ESP_Streaming(EspSvLink) = 0
        ESP_Handled(EspSvLink) = 0
        Exit Sub
    End If
    // A new connection on this link (it may have closed and opened again between two calls): forget the old one's state
    If ESP_Fresh(EspSvLink) = 1 Then
        ESP_Fresh(EspSvLink) = 0
        ESP_Streaming(EspSvLink) = 0
        ESP_Handled(EspSvLink) = 0
        ESP_Idle(EspSvLink) = 0
    End If
    EspSvConn = ESP_ConnOf(EspSvLink)

    // More of the stream
    ESP_Pump
    ESP_PumpStream EspSvLink
    If ESP_LinkState(EspSvLink) <> ESP_LINK_OPEN Then Exit Sub

    // Received data
    EspSvWant = ESP_Pending(EspSvLink)
    If EspSvWant = 0 Then Exit Sub
    ESP_Idle(EspSvLink) = 0
    If EspSvConn = 0 Then
        // Web server: one request at a time (the HTTP library has one reply state); later data of a request dropped
        If ESP_Handled(EspSvLink) = 1 Then
            EspSvRead = ESP_Recv(EspSvLink, TCP_DATA, 0, EspSvWant)
            Exit Sub
        End If
        If ESP_Streaming(ESP_LINK_WEB) = 1 Then Exit Sub
        If ESP_Streaming(ESP_LINK_WEB2) = 1 Then Exit Sub
    End If
    If EspSvWant > ETH_BUFFER_SIZE - TCP_DATA Then EspSvWant = ETH_BUFFER_SIZE - TCP_DATA
    EspSvRead = ESP_Recv(EspSvLink, TCP_DATA, EspSvWant, EspSvWant)
    If EspSvRead = 0 Then Exit Sub
    If EspSvConn = 0 Then ESP_Handled(EspSvLink) = 1
    TCP_Conn = EspSvConn
    TCP_RxData = TCP_DATA
    TCP_RxLength = EspSvRead
    ESP_CurLink = EspSvLink
    TCP_HandleData
    ESP_PumpStream EspSvLink
End Sub

Function ESP_ConnOf(In EspCoLink) As Byte
    // The libraries' TCP connection for a link: both web links are connection 0, the client is 1
    ESP_ConnOf = 0
    If EspCoLink = ESP_LINK_CLIENT Then ESP_ConnOf = 1
End Function

Function ESP_LinkOf(In EspLoConn) As Byte
    // The link for a connection (connection 0: the web link being served)
    ESP_LinkOf = ESP_CurLink
    If EspLoConn = 1 Then ESP_LinkOf = ESP_LINK_CLIENT
End Function

Sub ESP_CloseOurs(In EspCoLink)
    // Close the link after our reply, but only the connection the reply was for. A client that has the whole reply
    // closes at once and connects again; the ESP then gives the new connection the same link number, and an
    // AT+CIPCLOSE issued now would close that new one (the request would stall until the client timed out). The events
    // are handled first: a link already closed, or already a new connection, is left alone. A short wait first: the ESP
    // refuses the close while it is still sending the end of the reply
    Wait 15 ms
    ESP_Pump
    If ESP_Fresh(EspCoLink) = 1 Then Exit Sub
    If ESP_LinkState(EspCoLink) <> ESP_LINK_OPEN Then Exit Sub
    ESP_Close EspCoLink
End Sub

Sub ESP_PumpStream(In EspPsLink)
    // The next piece of the link's stream: TCP_FillData builds up to TCP_MSS bytes at EthFrame(TCP_DATA), sent with
    // AT+CIPSEND. After the last piece of a stream with close: the link is closed
    Dim EspPsCount As Word
    If ESP_Streaming(EspPsLink) = 0 Then Exit Sub
    EspPsCount = ESP_StreamLength(EspPsLink) - ESP_StreamOffset(EspPsLink)
    If EspPsCount = 0 Then
        ESP_Streaming(EspPsLink) = 0
        If ESP_StreamClose(EspPsLink) = 1 Then ESP_CloseOurs EspPsLink
        Exit Sub
    End If
    If EspPsCount > TCP_MSS Then EspPsCount = TCP_MSS

    TCP_Conn = ESP_ConnOf(EspPsLink)
    ESP_CurLink = EspPsLink
    TCP_FillData ESP_StreamOffset(EspPsLink), EspPsCount
    If ESP_Send(EspPsLink, TCP_DATA, EspPsCount) = 0 Then
        // Not sent: give the stream up and close the link
        ESP_Streaming(EspPsLink) = 0
        ESP_Close EspPsLink
        Exit Sub
    End If
    ESP_Idle(EspPsLink) = 0
    ESP_StreamOffset(EspPsLink) = ESP_StreamOffset(EspPsLink) + EspPsCount

    // The whole stream is sent: done, and closed when asked
    If ESP_StreamOffset(EspPsLink) = ESP_StreamLength(EspPsLink) Then
        ESP_Streaming(EspPsLink) = 0
        If ESP_StreamClose(EspPsLink) = 1 Then ESP_CloseOurs EspPsLink
    End If
End Sub

// ----- The TCP shim

Sub TCP_SendStream(In TcpStreamLength As Word, In TcpStreamClose)
    // A reply of TcpStreamLength bytes on the link being served (built by TCP_FillData); close = 1 ends the connection
    // after it. Called from TCP_HandleData; NET_Service sends it
    If ESP_Streaming(ESP_CurLink) = 1 Then Exit Sub
    ESP_StreamLength(ESP_CurLink) = TcpStreamLength
    ESP_StreamOffset(ESP_CurLink) = 0
    ESP_StreamClose(ESP_CurLink) = TcpStreamClose
    ESP_Streaming(ESP_CurLink) = 1
End Sub

Function TCP_ConnState(In TcpStateConn) As Byte
    TCP_ConnState = ESP_TcpState(ESP_LinkOf(TcpStateConn))
End Function

Function TCP_ConnBusy(In TcpBusyConn) As Byte
    TCP_ConnBusy = ESP_Streaming(ESP_LinkOf(TcpBusyConn))
End Function

Sub TCP_ConnSend(In TcpSendConn, In TcpSendLength As Word)
    // Send TcpSendLength bytes on connection TcpSendConn (built by TCP_FillData), without close
    ESP_CurLink = ESP_LinkOf(TcpSendConn)
    TCP_SendStream TcpSendLength, 0
    ESP_PumpStream ESP_CurLink
End Sub

Function TCP_ClientState As Byte
    // The client's state: TCP_LISTEN (closed), TCP_SYN_SENT, TCP_ESTABLISHED
    TCP_ClientState = ESP_TcpState(ESP_LINK_CLIENT)
End Function

Function TCP_ClientBusy As Byte
    // 1 while the stream is not all sent (the next TCP_ClientSend must wait)
    TCP_ClientBusy = ESP_Streaming(ESP_LINK_CLIENT)
End Function

Sub TCP_ClientSend(In TcpClientLength As Word)
    // Send TcpClientLength bytes on the client (built by TCP_FillData with TCP_Conn = 1), without close
    ESP_CurLink = ESP_LINK_CLIENT
    TCP_SendStream TcpClientLength, 0
    ESP_PumpStream ESP_LINK_CLIENT
End Sub

Sub TCP_Connect(In TcpCon1, In TcpCon2, In TcpCon3, In TcpCon4, In TcpConPort As Word)
    // Open the client to TcpCon1-4, port TcpConPort. TCP_ClientState tells when it is open
    If NET_LinkUp = 0 Then Exit Sub
    If ESP_LinkState(ESP_LINK_CLIENT) <> ESP_LINK_CLOSED Then Exit Sub
    ESP_ResetLink ESP_LINK_CLIENT
    ESP_Connect ESP_LINK_CLIENT, TcpCon1, TcpCon2, TcpCon3, TcpCon4, TcpConPort
End Sub

Sub TCP_ClientClose
    // End the client (the application gave up on it): TCP_ClientState reads TCP_LISTEN at once
    ESP_Streaming(ESP_LINK_CLIENT) = 0
    ESP_Close ESP_LINK_CLIENT
    ESP_LinkState(ESP_LINK_CLIENT) = ESP_LINK_CLOSED
    ESP_Pending(ESP_LINK_CLIENT) = 0
End Sub

Function ESP_TcpState(In EspTsLink) As Byte
    // The ESP's link state as an NET_TCP.h state
    ESP_TcpState = TCP_LISTEN
    If ESP_LinkState(EspTsLink) = ESP_LINK_OPEN Then ESP_TcpState = TCP_ESTABLISHED
    If ESP_LinkState(EspTsLink) = ESP_LINK_OPENING Then ESP_TcpState = TCP_SYN_SENT
End Function

// ----- TCP to the applications: connection 0 web server, 1 MQTT (as ENC28J60_Stack.h)

Sub TCP_HandleData
    #if STACK_MQTT = 1
        If TCP_Conn = 1 Then
            MQTT_HandleData
            Exit Sub
        End If
    #endif
    #if STACK_HTTP = 1
        If TCP_Conn = 0 Then HTTP_HandleData
    #endif
End Sub

Sub TCP_FillData(In TcpFillOffset As Word, In TcpFillCount As Word)
    #if STACK_MQTT = 1
        If TCP_Conn = 1 Then
            MQTT_FillData TcpFillOffset, TcpFillCount
            Exit Sub
        End If
    #endif
    #if STACK_HTTP = 1
        If TCP_Conn = 0 Then HTTP_FillData TcpFillOffset, TcpFillCount
    #endif
End Sub

// ----- Addresses (as NET_ARP.h / NET_IPv4.h): the ESP's, kept in Net_

Function NET_IsConfigured As Byte
    NET_IsConfigured = 1
    If Net_IP1 = 0 And Net_IP2 = 0 And Net_IP3 = 0 And Net_IP4 = 0 Then NET_IsConfigured = 0
End Function

Sub ARP_SendGratuitous
    // The ESP announces nothing on request; kept so programs that call it build unchanged
End Sub

#if STACK_UDP = 1
// ----- The UDP shim: one UDP link (ESP_LINK_UDP), opened on the local port of the datagram being sent

Function IP_ResolveNextHop(In EspNhIp1, In EspNhIp2, In EspNhIp3, In EspNhIp4) As Byte
    // The ESP routes and resolves MAC addresses itself: always "found" (slot 0)
    IP_ResolveNextHop = 0
End Function

Sub IP_BuildHeaderTo(In IpToSlot, In IpTo1, In IpTo2, In IpTo3, In IpTo4, In IpToProto, In IpToLength As Word)
    // Record where the datagram goes (the ESP builds the IPv4 header)
    ESP_UdpDst1 = IpTo1 : ESP_UdpDst2 = IpTo2 : ESP_UdpDst3 = IpTo3 : ESP_UdpDst4 = IpTo4
    EthFrame(IP_PROTO) = IpToProto
    IP_Length = IP_HEADER_LENGTH + IpToLength
End Sub

Sub UDP_SetChecksum
    // The ESP adds the UDP checksum
End Sub

Function NET_Transmit(In EspUtLength As Word) As Byte
    // Send the UDP datagram the library built in EthFrame: ports from the UDP header fields, data from UDP_DATA,
    // UDP_SegLength - 8 bytes, to the address IP_BuildHeaderTo recorded. The link is opened on the datagram's source port
    // (again when the port changes). Returns 1 when the ESP reports SEND OK
    Dim EspUtSrc, EspUtDst, EspUtCount As Word
    Dim EspUtOpen As Byte
    NET_Transmit = 0
    If EthFrame(IP_PROTO) <> IP_PROTO_UDP Then Exit Function
    EspUtSrc_H = EthFrame(UDP_SRCPORT) : [byte]EspUtSrc = EthFrame(UDP_SRCPORT + 1)
    EspUtDst_H = EthFrame(UDP_DSTPORT) : [byte]EspUtDst = EthFrame(UDP_DSTPORT + 1)
    EspUtCount = UDP_SegLength - UDP_HEADER_LENGTH

    // Two tests, not one with Or: a function call in an Or condition miscompiles (see CLAUDE.md pitfalls)
    EspUtOpen = 0
    If EspUtSrc <> ESP_UdpPort Then EspUtOpen = 1
    If ESP_LinkState(ESP_LINK_UDP) <> ESP_LINK_OPEN Then EspUtOpen = 1
    If EspUtOpen = 1 Then
        If ESP_UdpOpen(ESP_LINK_UDP, EspUtSrc, ESP_UdpDst1, ESP_UdpDst2, ESP_UdpDst3, ESP_UdpDst4, EspUtDst) = 0 Then
            ESP_UdpPort = 0
            Exit Function
        End If
        ESP_UdpPort = EspUtSrc
    End If
    NET_Transmit = ESP_SendTo(ESP_LINK_UDP, UDP_DATA, EspUtCount, ESP_UdpDst1, ESP_UdpDst2, ESP_UdpDst3, ESP_UdpDst4, EspUtDst)
End Function

Function ARP_Resolve(In EspArIP1, In EspArIP2, In EspArIP3, In EspArIP4) As Byte
    // The ESP finds the MAC when it sends: keep the address as slot 0 for UDP_Send
    ESP_SlotIP1 = EspArIP1 : ESP_SlotIP2 = EspArIP2 : ESP_SlotIP3 = EspArIP3 : ESP_SlotIP4 = EspArIP4
    ARP_Resolve = 0
End Function

Function UDP_Send(In EspSdSlot, In EspSdSrcPort As Word, In EspSdDstPort As Word, In EspSdLength As Word) As Byte
    // As NET_UDP.h: EspSdLength bytes, already in EthFrame from UDP_DATA, to the host of ARP_Resolve
    UDP_SegLength = UDP_HEADER_LENGTH + EspSdLength
    IP_BuildHeaderTo EspSdSlot, ESP_SlotIP1, ESP_SlotIP2, ESP_SlotIP3, ESP_SlotIP4, IP_PROTO_UDP, UDP_SegLength
    EthFrame(UDP_SRCPORT) = EspSdSrcPort_H
    EthFrame(UDP_SRCPORT + 1) = [byte]EspSdSrcPort
    EthFrame(UDP_DSTPORT) = EspSdDstPort_H
    EthFrame(UDP_DSTPORT + 1) = [byte]EspSdDstPort
    EthFrame(UDP_LENGTH) = UDP_SegLength_H
    EthFrame(UDP_LENGTH + 1) = [byte]UDP_SegLength
    UDP_Send = NET_Transmit(IP_Length + IP_VERHL)
    If UDP_Send Then
        #if STACK_STATS = 1
            Stat_UdpSent++
        #endif
    End If
End Function

Sub ESP_UdpService
    // A datagram waiting on the UDP link: fetched and laid out as the libraries expect (peer address at IP_SRC, ports at
    // UDP_SRCPORT / UDP_DSTPORT, data from UDP_DATA), then UDP_HandleDatagram
    Dim EspUsWant, EspUsMax, EspUsGot As Word
    Dim EspUsIndex As Byte
    If ESP_LinkState(ESP_LINK_UDP) <> ESP_LINK_OPEN Then Exit Sub
    EspUsWant = ESP_Pending(ESP_LINK_UDP)
    If EspUsWant = 0 Then Exit Sub
    EspUsMax = ETH_BUFFER_SIZE - UDP_DATA
    If EspUsWant > EspUsMax Then EspUsWant = EspUsMax
    EspUsGot = ESP_Recv(ESP_LINK_UDP, UDP_DATA, EspUsMax, EspUsWant)
    If EspUsGot = 0 Then Exit Sub
    For EspUsIndex = 1 To 4
        EthFrame(IP_SRC + EspUsIndex - 1) = ESP_RxIp(EspUsIndex)
    Next
    EthFrame(IP_PROTO) = IP_PROTO_UDP
    EthFrame(UDP_SRCPORT) = ESP_RxPort_H : EthFrame(UDP_SRCPORT + 1) = [byte]ESP_RxPort
    EthFrame(UDP_DSTPORT) = ESP_UdpPort_H : EthFrame(UDP_DSTPORT + 1) = [byte]ESP_UdpPort
    UDP_RxSrcPort = ESP_RxPort
    UDP_RxDstPort = ESP_UdpPort
    // Only the bytes kept: a library reads UDP_SegLength - 8 bytes from UDP_DATA
    UDP_SegLength = EspUsGot + UDP_HEADER_LENGTH
    IP_RxBroadcast = 0
    UDP_HandleDatagram
End Sub

Sub UDP_HandleDatagram
    // A datagram for us (as ENC28J60_Stack.h): to the module that owns the port
    #if STACK_DNS = 1
        If UDP_RxDstPort = DNS_LOCAL_PORT Then
            If UDP_RxSrcPort = DNS_SERVER_PORT Then DNS_ProcessReply
            Exit Sub
        End If
    #endif
    #if STACK_SNTP = 1
        If UDP_RxDstPort = SNTP_LOCAL_PORT Then
            If UDP_RxSrcPort = SNTP_SERVER_PORT Then SNTP_ProcessReply
            Exit Sub
        End If
    #endif
End Sub
#endif

// ----- Ping client: AT+PING (the ESP answers pings to us itself)

#if STACK_PING = 1
#if STACK_CONSOLE <> 0
Sub ICMP_Ping(In PIP1, In PIP2, In PIP3, In PIP4)
    // ICMP_PING_COUNT echo requests, each reply or time-out reported (as NET_ICMP.h)
    Dim PingNo As Byte
    Dim PingMs As Word
    CONSOLE_Print "Ping " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
    CONSOLE_Print " by the ESP (AT+PING):" : CONSOLE_CRLF
    For PingNo = 1 To ICMP_PING_COUNT
        PingMs = ESP_PingOnce(PIP1, PIP2, PIP3, PIP4)
        If PingMs = 65535 Then
            CONSOLE_Print "Request timed out (seq=" : CONSOLE_Number PingNo : CONSOLE_Print ")" : CONSOLE_CRLF
        Else
            CONSOLE_Print "Reply from " : CONSOLE_Number PIP1 : CONSOLE_Print "." : CONSOLE_Number PIP2 : CONSOLE_Print "." : CONSOLE_Number PIP3 : CONSOLE_Print "." : CONSOLE_Number PIP4
            CONSOLE_Print ": seq=" : CONSOLE_Number PingNo : CONSOLE_Print " time=" : CONSOLE_Number PingMs : CONSOLE_Print " ms" : CONSOLE_CRLF
        End If
    Next
End Sub
#endif
#endif

// ----- ENC28J60 names the programs use

Function NET_LinkIsUp As Byte
    NET_LinkIsUp = ESP_WifiUp
End Function

#if STACK_CONSOLE <> 0
Sub NET_ShowStatus
    ShowESPStatus
End Sub

#if STACK_STATS = 1
Sub Stack_PrintStats
    #if STACK_HTTP = 1
        HTTP_PrintStats
    #endif
    #if STACK_SNTP = 1
        SNTP_PrintStats
    #endif
    #if STACK_DNS = 1
        DNS_PrintStats
    #endif
    #if STACK_SYSLOG = 1
        Syslog_PrintStats
    #endif
    ShowESPStatus
End Sub
#endif
#endif
