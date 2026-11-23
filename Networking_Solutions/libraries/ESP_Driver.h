//--------------------------------------------------------------------------------------------------------------------------------
// ESP-AT driver - an ESP8266 (D1 mini) running Espressif's ESP-AT v2.3.0.0, driven over a UART (ESP_UART 1 or 2)
//
// The ESP does Wi-Fi, DHCP, ARP, IP, ICMP, TCP and UDP. The PIC sends AT commands and moves data between EthFrame and the
// ESP's links (CIPMUX=1, links 0-4). TCP data is received in passive mode (CIPRECVMODE=1): the ESP buffers it and announces
// "+IPD,link,length", and the PIC fetches it with AT+CIPRECVDATA at its own pace.
//
// The ESP's UART is ESP_UART (set in the board file; 2 on the PIC18F27Q43 board, routed by PPS). UART1 then stays the console,
// so NET_Console.h is used unchanged. With ESP_UART 1 there is no serial console (STACK_CONSOLE 0).
//
// Routines:
//   Function ESP_Init As Byte                  reset the ESP (pin ESP_RESET), wait for "ready", set it up; 1 = it answers
//   Function ESP_Configure As Byte             the set-up commands only (after the ESP restarted by itself); 1 = ok
//   Function ESP_Cmd(text) As Byte             send an AT command, wait for OK; 1 = OK
//   Sub ESP_Join                               AT+CWJAP with WIFI_SSID / WIFI_PASSWORD (only when WIFI_SSID is defined)
//   Sub ESP_GetAddress                         AT+CIPSTA?: the address in ESP_Ip(1-4), ESP_Mask(1-4), ESP_Gw(1-4); ESP_WifiUp
//   Sub ESP_GetRssi                            AT+CWJAP?: ESP_RssiAbs, the signal in -dBm
//   Function ESP_GetLine(wait ms) As Byte      read and handle one line from the ESP; 0 = none yet (wait 0 = do not wait)
//   Sub ESP_Pump                               handle every line that has arrived
//   Function ESP_Send(link, from, count)       AT+CIPSEND: count bytes of EthFrame(from ...); 1 = SEND OK
//   Function ESP_Recv(link, to, max, want)     AT+CIPRECVDATA: up to want bytes, the first max kept at EthFrame(to ...)
//   Sub ESP_Close(link)                        AT+CIPCLOSE
//   Sub ESP_Connect(link, ip1-4, port)         AT+CIPSTART as a TCP client; ends by itself (ESP_LinkState 1 or 0)
//   Sub ShowESPStatus                          version, address, signal, links, UART errors (console)
//
// Events kept up to date by ESP_GetLine: ESP_WifiUp (WIFI GOT IP / WIFI DISCONNECT), ESP_LinkState(0-4) (0 closed, 1 open,
// 2 opening), ESP_Pending(0-4) (bytes waiting in the ESP), ESP_Restarted (the ESP printed "ready" by itself).
//
// The program (or board file) defines:
//   ESP_RESET              the pin on the ESP's RST (low resets)
//   ESP_BAUD               required: the speed of the PIC to ESP link once start-up is done. The ESP starts at 115200 and
//                          the driver changes both ends (AT+UART_CUR); a reset of the ESP brings it back to 115200
//                            115200  no change (slowest)
//                            460800  about twice as fast as 115200 (a 2 KB page about 364 ms against 754 ms)
//                            921600  the ESP8266 limit, no faster than 460800 in the test and less steady
//                          If the ESP does not answer at the new speed it is reset and stays at 115200
//   ESP_HOSTNAME           host name (optional)
//   WIFI_SSID, WIFI_PASSWORD   optional: without them the ESP uses the network it has stored. Never printed or logged
//   ETH_BUFFER_SIZE        bytes in EthFrame
//   ESP_UART               1 or 2: the UART the ESP is on (the board file), with USARTn_BAUD_RATE 115200 (the ESP-AT default) for it
//
//@author    Evan R. Venn
//@licence   GPL
//@date      22/11/2026
//
// Changes:
//   21/11/2026  First version: UART2 ring, line parser, AT commands, links, UDP and ping helpers, status
//   21/11/2026  Passive receive with the peer address (CIPDINFO); ESP_Close tries three times; ESP_Fresh marks a new connection
//   21/11/2026  Reset by the pin (ESP_RESET) with the AT+RST fallback; modem sleep off (AT+SLEEP=0); host name
//   21/11/2026  ESP_BAUD: UART speed change by AT+UART_CUR (ESP_SpeedUp), back to 115200 if the ESP does not answer
//   22/11/2026  ESP_Join: AT+CWJAP_CUR (a failed join no longer replaces the network stored in the ESP), three tries, escaping
//   22/11/2026  ESP_UART (1 or 2) names the UART and the code is conditional on it: a chip without a UART2 can use UART1
//   22/11/2026  ESP_SetPicBaud switches the UART on (TXEN, RXEN, ON): a program with no console never ran the compiler's
//                    InitUSART, so the ESP's UART was off and ESP_Init failed (tutorial step 1)
//   21/11/2026  ShowESPStatus shows the ESP's AT+CIPSTATUS, the UART2 speed, modem sleep and the UART error counters
//   22/11/2026  The shared application libraries are now NET_<name>.h (were ENC28J60_<name>.h)
//   23/11/2026  ESP_Join: AT+SYSSTORE=0, AT+CWJAP, AT+SYSSTORE=1 - ESP-AT v2.3.0.0 answers AT+CWJAP_CUR with ERROR, so the
//               program never joined the network of WIFI_SSID
//   23/11/2026  ESP_ShowLine: the reply to AT+CWJAP? (+CWJAP:"network",...) is shown without the network
//--------------------------------------------------------------------------------------------------------------------------------

    #ifndef ETH_BUFFER_SIZE
        #define ETH_BUFFER_SIZE 64
    #endif

    // The frame buffer the stack works in: data to send, data received
    Dim EthFrame(ETH_BUFFER_SIZE)

    // Receive ring of the ESP's UART (a power of two)
    #ifndef ESP_RX_SIZE
        #define ESP_RX_SIZE 512
    #endif
    #script
        ESP_RX_MASK = ESP_RX_SIZE - 1
    #endscript

    #define ESP_LINE_SIZE 48

    // The speed of the ESP's UART after start-up (the ESP starts at 115200, then AT+UART_CUR changes it): 115200, 460800,
    // 921600. The program defines it before the board file
    #script
        if nodef(ESP_BAUD) then
            Error ESP speed missing - define ESP_BAUD in the program before including hardwareconfig.h
        end if
    #endscript

    // Which of the chip's UARTs the ESP is on: 1 or 2 (the UARTn module of the PIC18 Q43 family: U1CON0, U2CON0 ...). The
    // board file defines it, with PPS and USARTn_BAUD_RATE for that UART. A chip without a second UART uses 1, and then the
    // serial console (UART1) is not available: STACK_CONSOLE 0
    #script
        if nodef(ESP_UART) then
            Error The ESP UART number is missing - the board file must define it, a number from 1 to 2
        end if
        if ESP_UART <> 1 then
            if ESP_UART <> 2 then
                Error The ESP UART number in the board file is neither 1 nor 2
            end if
        end if
    #endscript

    // Link states
    #define ESP_LINK_CLOSED  0
    #define ESP_LINK_OPEN    1
    #define ESP_LINK_OPENING 2

    Dim ESP_Ring(ESP_RX_SIZE)
    Dim ESP_RingHead, ESP_RingTail As Word

    // The line being collected, and what became of it
    Dim ESP_Line(ESP_LINE_SIZE)
    Dim ESP_LineLen As Byte
    Dim ESP_FeedDone As Byte
    Dim ESP_Prompt As Byte
    // Result of the command in progress: 0 none yet, 1 OK, 2 ERROR or FAIL, 3 SEND OK, 4 SEND FAIL
    Dim ESP_Res As Byte
    // 1 while an asynchronous command (AT+CIPSTART) has not been answered
    Dim ESP_Async As Byte

    // Raw data of AT+CIPRECVDATA: where it goes, how much is kept, what the ESP gave
    Dim ESP_RawTo, ESP_RawMax, ESP_RawGot, ESP_RawLen As Word

    // Events
    Dim ESP_WifiUp, ESP_Ready, ESP_Restarted As Byte
    Dim ESP_LinkState(4)
    Dim ESP_Pending(4) As Word
    // 1 from a new connection on the link (CONNECT) until the stack has reset its per-connection state
    Dim ESP_Fresh(4)

    // Address from AT+CIPSTA?, signal, version
    Dim ESP_Ip(4), ESP_Mask(4), ESP_Gw(4)
    Dim ESP_Quad(4)
    Dim ESP_RssiAbs As Byte
    Dim ESP_Version(8)
    Dim ESP_VersionLen As Byte

    // Peer of the datagram (or TCP data) last fetched: address and port (CIPDINFO=1)
    Dim ESP_RxIp(4)
    Dim ESP_RxPort As Word
    Dim ESP_RawOk As Byte
    // DNS server from AT+CIPDNS?, result of the latest AT+PING (milliseconds; 65535 = no answer)
    Dim ESP_Dns(4)
    Dim ESP_PingMs As Word
    // 1 when the ESP printed "ready" after the reset pin (0: the pin did not reset it, AT+RST was used)
    Dim ESP_ResetSeen As Byte
    // 1 while the lines from the ESP are also shown on the console (the d command: AT+CIPSTATUS)
    Dim ESP_Echo As Byte
    // 1 when the ESP's UART runs at ESP_BAUD; 1 when a change of speed failed once (then it stays at 115200)
    Dim ESP_Fast, ESP_SpeedFailed As Byte
    // 1 when the ESP accepted AT+SLEEP=0 (modem sleep off)
    Dim ESP_SleepOff As Byte

    // Counts
    Dim ESP_UartOver, ESP_UartFrame, ESP_RingDrops, ESP_Restarts As Word

//--------------------------------------------------------------------------------------------------------------------------------
// The ESP's UART (ESP_UART 1 or 2): receive interrupt and send

Sub ESP_Isr
    // One character per interrupt into the ring; a full ring drops it. Receive errors are counted and cleared
    Dim EspIsrNext As Word
    Dim EspIsrByte As Byte
    EspIsrNext = (ESP_RingHead + 1) And ESP_RX_MASK
    #if ESP_UART = 2
        If EspIsrNext <> ESP_RingTail Then
            ESP_Ring(ESP_RingHead) = U2RXB
            ESP_RingHead = EspIsrNext
        Else
            EspIsrByte = U2RXB
            ESP_RingDrops++
        End If
        If U2RXFOIF = 1 Then ESP_UartOver++
        If U2FERIF = 1 Then ESP_UartFrame++
        U2RXEN = 1
        U2ERRIR = 0
    #endif
    #if ESP_UART = 1
        If EspIsrNext <> ESP_RingTail Then
            ESP_Ring(ESP_RingHead) = U1RXB
            ESP_RingHead = EspIsrNext
        Else
            EspIsrByte = U1RXB
            ESP_RingDrops++
        End If
        If U1RXFOIF = 1 Then ESP_UartOver++
        If U1FERIF = 1 Then ESP_UartFrame++
        U1RXEN = 1
        U1ERRIR = 0
    #endif
End Sub

Sub ESP_Put(In EspPutByte)
    #if ESP_UART = 2
        Do While U2TXIF = 0
        Loop
        U2TXB = EspPutByte
    #endif
    #if ESP_UART = 1
        Do While U1TXIF = 0
        Loop
        U1TXB = EspPutByte
    #endif
End Sub

Sub ESP_PutText(In EspPtText As String)
    Dim EspPtIndex As Byte
    For EspPtIndex = 1 To Len(EspPtText)
        ESP_Put EspPtText(EspPtIndex)
    Next
End Sub

Sub ESP_PutNumber(In EspPnValue As Word)
    // Decimal, most significant digit first
    Dim EspPnDigits(5)
    Dim EspPnCount As Byte
    EspPnCount = 0
    Do
        EspPnCount++
        EspPnDigits(EspPnCount) = EspPnValue Mod 10
        EspPnValue = EspPnValue / 10
    Loop While EspPnValue > 0
    Do While EspPnCount > 0
        ESP_Put 48 + EspPnDigits(EspPnCount)
        EspPnCount--
    Loop
End Sub

Sub ESP_PutLong(In EspPlValue As Long)
    // Decimal, most significant digit first
    Dim EspPlDigits(10)
    Dim EspPlCount As Byte
    Dim EspPlQuotient As Long
    EspPlCount = 0
    Do
        EspPlQuotient = EspPlValue / 10
        EspPlCount++
        EspPlDigits(EspPlCount) = EspPlValue - EspPlQuotient * 10
        EspPlValue = EspPlQuotient
    Loop While EspPlValue > 0
    Do While EspPlCount > 0
        ESP_Put 48 + EspPlDigits(EspPlCount)
        EspPlCount--
    Loop
End Sub

Sub ESP_PutEnd
    ESP_Put 13
    ESP_Put 10
End Sub

//--------------------------------------------------------------------------------------------------------------------------------
// Lines from the ESP

Function ESP_GetLine(In EspGlWait As Word) As Byte
    // Handles the bytes that have arrived, up to the end of one line. Returns 1 when a line was completed (and handled by
    // ESP_Handle). With a wait it keeps looking for that many ms
    Dim EspGlByte As Byte
    ESP_GetLine = 0
    Do
        Do While ESP_RingHead <> ESP_RingTail
            EspGlByte = ESP_Ring(ESP_RingTail)
            IntOff
            ESP_RingTail = (ESP_RingTail + 1) And ESP_RX_MASK
            IntOn
            ESP_Feed EspGlByte
            If ESP_FeedDone = 1 Then
                ESP_GetLine = 1
                Exit Function
            End If
        Loop
        If EspGlWait = 0 Then Exit Function
        Wait 1 ms
        EspGlWait--
    Loop
End Function

Sub ESP_Feed(In EspFdByte)
    // One character: collect it into ESP_Line; at the end of a line handle it (ESP_FeedDone = 1)
    ESP_FeedDone = 0
    If EspFdByte = 13 Then Exit Sub
    If EspFdByte = 10 Then
        If ESP_LineLen > 0 Then
            #if STACK_CONSOLE <> 0
                If ESP_Echo = 1 Then ESP_ShowLine
            #endif
            ESP_Handle
            ESP_LineLen = 0
            ESP_FeedDone = 1
        End If
        Exit Sub
    End If
    If ESP_LineLen = 0 Then
        If EspFdByte = 32 Then Exit Sub
        // The prompt of AT+CIPSEND: ">" with no line end
        If EspFdByte = 62 Then
            ESP_Prompt = 1
            ESP_FeedDone = 1
            Exit Sub
        End If
    End If
    If ESP_LineLen < ESP_LINE_SIZE Then
        ESP_LineLen++
        ESP_Line(ESP_LineLen) = EspFdByte
    End If
    // "+CIPRECVDATA:46," is followed by that many raw bytes
    If EspFdByte = 44 Then
        If ESP_LineLen >= 15 Then
            If ESP_Line(1) = 43 And ESP_Line(5) = 82 And ESP_Line(9) = 68 Then ESP_RawRead
        End If
    End If
End Sub

Function ESP_RawNext As Byte
    // The next raw byte from the ring, waiting up to 300 ms; ESP_RawOk = 0 when none came
    Dim EspRnWait As Word
    ESP_RawNext = 0
    ESP_RawOk = 0
    EspRnWait = 300
    Do While ESP_RingHead = ESP_RingTail
        If EspRnWait = 0 Then Exit Function
        Wait 1 ms
        EspRnWait--
    Loop
    ESP_RawNext = ESP_Ring(ESP_RingTail)
    IntOff
    ESP_RingTail = (ESP_RingTail + 1) And ESP_RX_MASK
    IntOn
    ESP_RawOk = 1
End Function

Sub ESP_RawRead
    // The header "+CIPRECVDATA:<length>," is in ESP_Line: take the length, then the peer ("ip",port, when the ESP gives it),
    // then the data bytes themselves
    Dim EspRrIndex, EspRrByte, EspRrPart, EspRrFirst As Byte
    Dim EspRrLength, EspRrCount, EspRrValue As Word
    EspRrLength = 0
    For EspRrIndex = 14 To ESP_LineLen - 1
        EspRrLength = EspRrLength * 10 + ESP_Line(EspRrIndex) - 48
    Next
    ESP_LineLen = 0
    ESP_RawLen = EspRrLength
    ESP_RawGot = 0
    ESP_RxPort = 0
    For EspRrIndex = 1 To 4
        ESP_RxIp(EspRrIndex) = 0
    Next
    If EspRrLength = 0 Then Exit Sub

    // The first byte is a quote when the peer comes first
    EspRrFirst = ESP_RawNext
    If ESP_RawOk = 0 Then Exit Sub
    EspRrCount = 1
    If EspRrFirst = 34 Then
        EspRrPart = 1
        EspRrValue = 0
        Do
            EspRrByte = ESP_RawNext
            If ESP_RawOk = 0 Then Exit Sub
            If EspRrByte = 34 Then Exit Do
            If EspRrByte = 46 Then
                If EspRrPart <= 4 Then ESP_RxIp(EspRrPart) = EspRrValue
                EspRrPart++
                EspRrValue = 0
            Else
                EspRrValue = EspRrValue * 10 + EspRrByte - 48
            End If
        Loop
        If EspRrPart <= 4 Then ESP_RxIp(EspRrPart) = EspRrValue
        // the comma, then the port up to the next comma
        EspRrByte = ESP_RawNext
        EspRrValue = 0
        Do
            EspRrByte = ESP_RawNext
            If ESP_RawOk = 0 Then Exit Sub
            If EspRrByte = 44 Then Exit Do
            EspRrValue = EspRrValue * 10 + EspRrByte - 48
        Loop
        ESP_RxPort = EspRrValue
        EspRrFirst = ESP_RawNext
        If ESP_RawOk = 0 Then Exit Sub
    End If

    // The data: EspRrFirst is its first byte
    For EspRrCount = 1 To EspRrLength
        If EspRrCount > 1 Then
            EspRrFirst = ESP_RawNext
            If ESP_RawOk = 0 Then Exit Sub
        End If
        If EspRrCount <= ESP_RawMax Then
            EthFrame(ESP_RawTo + EspRrCount - 1) = EspRrFirst
            ESP_RawGot = EspRrCount
        End If
    Next
End Sub
Function ESP_Starts(In EspStText As String) As Byte
    // 1 when the line begins with the text
    Dim EspStIndex As Byte
    ESP_Starts = 0
    If Len(EspStText) > ESP_LineLen Then Exit Function
    For EspStIndex = 1 To Len(EspStText)
        If ESP_Line(EspStIndex) <> EspStText(EspStIndex) Then Exit Function
    Next
    ESP_Starts = 1
End Function

Sub ESP_SetRes(In EspSrValue)
    // The result of the command in progress; an asynchronous command ends here
    ESP_Res = EspSrValue
    If ESP_Async = 1 Then
        ESP_Async = 0
        If EspSrValue = 2 Then
            If ESP_LinkState(4) = ESP_LINK_OPENING Then ESP_LinkState(4) = ESP_LINK_CLOSED
        End If
    End If
End Sub

Sub ESP_Handle
    // One complete line from the ESP, in ESP_Line(1 ... ESP_LineLen)
    Dim EspHdLink, EspHdIndex, EspHdCount As Byte
    Dim EspHdValue As Word

    // Results
    If ESP_LineLen = 2 Then
        If ESP_Starts("OK") = 1 Then
            ESP_SetRes 1
            Exit Sub
        End If
    End If
    If ESP_Starts("ERROR") = 1 Then
        ESP_SetRes 2
        Exit Sub
    End If
    If ESP_Starts("FAIL") = 1 Then
        ESP_SetRes 2
        Exit Sub
    End If
    If ESP_Starts("SEND OK") = 1 Then
        ESP_SetRes 3
        Exit Sub
    End If
    If ESP_Starts("SEND FAIL") = 1 Then
        ESP_SetRes 4
        Exit Sub
    End If

    // Events
    If ESP_Starts("ready") = 1 Then
        ESP_Ready = 1
        ESP_Restarted = 1
        ESP_WifiUp = 0
        For EspHdLink = 0 To 4
            ESP_LinkState(EspHdLink) = ESP_LINK_CLOSED
            ESP_Pending(EspHdLink) = 0
        Next
        ESP_Async = 0
        Exit Sub
    End If
    If ESP_Starts("WIFI GOT IP") = 1 Then
        ESP_WifiUp = 1
        Exit Sub
    End If
    If ESP_Starts("WIFI DISCONNECT") = 1 Then
        ESP_WifiUp = 0
        Exit Sub
    End If
    // "n,CONNECT" and "n,CLOSED"
    If ESP_LineLen >= 8 Then
        If ESP_Line(2) = 44 And ESP_Line(1) >= 48 And ESP_Line(1) <= 52 Then
            EspHdLink = ESP_Line(1) - 48
            If ESP_Line(3) = 67 And ESP_Line(4) = 79 And ESP_LineLen = 9 Then ESP_LinkState(EspHdLink) = ESP_LINK_OPEN
            If ESP_Line(3) = 67 And ESP_Line(4) = 79 And ESP_LineLen = 9 Then
                ESP_Fresh(EspHdLink) = 1
                ESP_Pending(EspHdLink) = 0
            End If
            If ESP_Line(3) = 67 And ESP_Line(4) = 76 Then
                ESP_LinkState(EspHdLink) = ESP_LINK_CLOSED
                ESP_Pending(EspHdLink) = 0
            End If
            Exit Sub
        End If
    End If
    // "+IPD,link,length": data waiting in the ESP (passive receive)
    If ESP_Starts("+IPD,") = 1 Then
        EspHdLink = ESP_Line(6) - 48
        If EspHdLink <= 4 Then
            EspHdValue = 0
            For EspHdIndex = 8 To ESP_LineLen
                If ESP_Line(EspHdIndex) < 48 Then Exit For
                If ESP_Line(EspHdIndex) > 57 Then Exit For
                EspHdValue = EspHdValue * 10 + ESP_Line(EspHdIndex) - 48
            Next
            ESP_Pending(EspHdLink) = EspHdValue
        End If
        Exit Sub
    End If

    // Replies to queries
    If ESP_Starts("+CIPSTA:ip:") = 1 Then
        ESP_ParseQuad 13
        For EspHdIndex = 1 To 4
            ESP_Ip(EspHdIndex) = ESP_Quad(EspHdIndex)
        Next
        Exit Sub
    End If
    If ESP_Starts("+CIPSTA:gateway:") = 1 Then
        ESP_ParseQuad 18
        For EspHdIndex = 1 To 4
            ESP_Gw(EspHdIndex) = ESP_Quad(EspHdIndex)
        Next
        Exit Sub
    End If
    If ESP_Starts("+CIPSTA:netmask:") = 1 Then
        ESP_ParseQuad 18
        For EspHdIndex = 1 To 4
            ESP_Mask(EspHdIndex) = ESP_Quad(EspHdIndex)
        Next
        Exit Sub
    End If
    If ESP_Starts("+CIPRECVLEN:") = 1 Then
        // 46,0,0,0,0: the bytes waiting on links 0 to 4
        EspHdLink = 0
        EspHdValue = 0
        For EspHdIndex = 13 To ESP_LineLen + 1
            EspHdCount = 44
            If EspHdIndex <= ESP_LineLen Then EspHdCount = ESP_Line(EspHdIndex)
            If EspHdCount >= 48 And EspHdCount <= 57 Then
                EspHdValue = EspHdValue * 10 + EspHdCount - 48
            Else
                If EspHdLink <= 4 Then ESP_Pending(EspHdLink) = EspHdValue
                EspHdLink++
                EspHdValue = 0
            End If
        Next
        Exit Sub
    End If
    If ESP_Starts("+CWJAP:") = 1 Then
        // "ssid","bssid",channel,rssi,...: the signal follows the channel after the fourth quote
        EspHdCount = 0
        For EspHdIndex = 1 To ESP_LineLen
            If ESP_Line(EspHdIndex) = 34 Then
                EspHdCount++
                If EspHdCount = 4 Then Exit For
            End If
        Next
        If EspHdCount = 4 Then
            // after the quote: ,channel,-rssi
            EspHdIndex++
            EspHdCount = 0
            For EspHdIndex = EspHdIndex To ESP_LineLen
                If ESP_Line(EspHdIndex) = 44 Then
                    EspHdCount++
                    If EspHdCount = 2 Then Exit For
                End If
            Next
            EspHdValue = 0
            For EspHdIndex = EspHdIndex + 1 To ESP_LineLen
                If ESP_Line(EspHdIndex) < 48 Then
                    If ESP_Line(EspHdIndex) <> 45 Then Exit For
                Else
                    If ESP_Line(EspHdIndex) > 57 Then Exit For
                    EspHdValue = EspHdValue * 10 + ESP_Line(EspHdIndex) - 48
                End If
            Next
            ESP_RssiAbs = EspHdValue
        End If
        Exit Sub
    End If
    If ESP_Starts("+CIPDNS:") = 1 Then
        // +CIPDNS:0,"192.168.0.250","8.8.8.8": the first server
        For EspHdIndex = 9 To ESP_LineLen
            If ESP_Line(EspHdIndex) = 34 Then
                ESP_ParseQuad EspHdIndex + 1
                For EspHdCount = 1 To 4
                    ESP_Dns(EspHdCount) = ESP_Quad(EspHdCount)
                Next
                Exit For
            End If
        Next
        Exit Sub
    End If
    If ESP_Starts("+PING:") = 1 Then
        // +PING:3 (milliseconds) or +PING:TIMEOUT
        ESP_PingMs = 65535
        If ESP_Line(7) >= 48 And ESP_Line(7) <= 57 Then
            EspHdValue = 0
            For EspHdIndex = 7 To ESP_LineLen
                EspHdValue = EspHdValue * 10 + ESP_Line(EspHdIndex) - 48
            Next
            ESP_PingMs = EspHdValue
        End If
        Exit Sub
    End If
    If ESP_Starts("AT version:") = 1 Then
        // "AT version:2.3.0.0(...": the number up to the bracket
        ESP_VersionLen = 0
        For EspHdIndex = 12 To ESP_LineLen
            If ESP_Line(EspHdIndex) = 40 Then Exit For
            If ESP_VersionLen < 8 Then
                ESP_VersionLen++
                ESP_Version(ESP_VersionLen) = ESP_Line(EspHdIndex)
            End If
        Next
        Exit Sub
    End If
End Sub

Sub ESP_ParseQuad(In EspPqStart)
    // A dotted address from ESP_Line(EspPqStart ...), up to the closing quote, into ESP_Quad(1-4)
    Dim EspPqIndex, EspPqPart, EspPqChar As Byte
    Dim EspPqValue As Word
    ESP_Quad(1) = 0 : ESP_Quad(2) = 0 : ESP_Quad(3) = 0 : ESP_Quad(4) = 0
    EspPqPart = 1
    EspPqValue = 0
    For EspPqIndex = EspPqStart To ESP_LineLen
        EspPqChar = ESP_Line(EspPqIndex)
        If EspPqChar >= 48 And EspPqChar <= 57 Then
            EspPqValue = EspPqValue * 10 + EspPqChar - 48
        Else
            If EspPqPart <= 4 Then ESP_Quad(EspPqPart) = EspPqValue
            EspPqPart++
            EspPqValue = 0
            If EspPqChar <> 46 Then Exit For
        End If
    Next
End Sub

Sub ESP_Pump
    // Handle every line that has arrived, without waiting
    Dim EspPmGot As Byte
    Do
        EspPmGot = ESP_GetLine(0)
    Loop While EspPmGot = 1
End Sub

//--------------------------------------------------------------------------------------------------------------------------------
// Commands

Sub ESP_Begin
    // Before a command: wait (up to 6 s) for an asynchronous one to end, clear the result
    Dim EspBgWait As Word
    Dim EspBgGot As Byte
    EspBgWait = 6000
    Do While ESP_Async = 1
        EspBgGot = ESP_GetLine(1)
        EspBgWait--
        If EspBgWait = 0 Then
            ESP_Async = 0
            If ESP_LinkState(4) = ESP_LINK_OPENING Then ESP_LinkState(4) = ESP_LINK_CLOSED
        End If
    Loop
    ESP_Res = 0
End Sub

Function ESP_Wait(In EspWtMs As Word) As Byte
    // Wait for the result of the command: 1 OK, 2 ERROR / FAIL, 3 SEND OK, 4 SEND FAIL, 0 nothing in time
    Dim EspWtGot As Byte
    Do While ESP_Res = 0
        If EspWtMs = 0 Then Exit Do
        EspWtGot = ESP_GetLine(1)
        EspWtMs--
    Loop
    ESP_Wait = ESP_Res
End Function

Function ESP_Cmd(In EspCmText As String) As Byte
    // A command with no parts to add: 1 when the ESP answers OK
    ESP_Begin
    ESP_PutText EspCmText
    ESP_PutEnd
    ESP_Cmd = 0
    If ESP_Wait(2000) = 1 Then ESP_Cmd = 1
End Function

Sub ESP_SetPicBaud(In EspSbRate As Long)
    // The ESP's UART of the PIC to EspSbRate: high-speed baud rate generator, Fosc / (4 x (UnBRG + 1)), rounded
    Dim EspSbValue As Long
    EspSbValue = (ChipMHz * 250000 + EspSbRate / 2) / EspSbRate - 1
    // The UART is switched on here, not left to the compiler: its InitUSART is only in a program that uses a hardware
    // serial routine, such as the console. Without it (a program with no console) the ESP's UART stayed off.
    // BRGS (128), TXEN (32), RXEN (16), mode 0: asynchronous 8 bit; then the module's ON bit
    #if ESP_UART = 2
        U2CON0 = U2CON0 Or 176
        U2CON1 = U2CON1 Or 128
        U2BRGH = 0
        U2BRGL = EspSbValue
        If EspSbValue > 255 Then
            U2BRGH = [byte]FnLSR(EspSbValue, 8)
        End If
    #endif
    #if ESP_UART = 1
        U1CON0 = U1CON0 Or 176
        U1CON1 = U1CON1 Or 128
        U1BRGH = 0
        U1BRGL = EspSbValue
        If EspSbValue > 255 Then
            U1BRGH = [byte]FnLSR(EspSbValue, 8)
        End If
    #endif
    // What arrived at the old speed is noise
    IntOff
    ESP_RingTail = ESP_RingHead
    IntOn
    ESP_LineLen = 0
End Sub

Sub ESP_HardReset
    // Reset the ESP with its pin (low 20 ms), then wait for "ready" (up to 4 s; its boot text at 74880 baud is noise here).
    // The ESP starts at 115200, so its UART does too
    Dim EspHrWait As Word
    Dim EspHrGot As Byte
    ESP_SetPicBaud 115200
    ESP_Fast = 0
    ESP_Ready = 0
    Dir ESP_RESET Out
    ESP_RESET = 0
    Wait 20 ms
    ESP_RESET = 1
    EspHrWait = 4000
    Do While ESP_Ready = 0
        If EspHrWait = 0 Then Exit Do
        EspHrGot = ESP_GetLine(1)
        EspHrWait--
    Loop
End Sub

Function ESP_Init As Byte
    // Reset the ESP, wait for "ready", set it up. 1 = it answers
    Dim EspInWait As Word
    Dim EspInGot As Byte
    Dim EspInLink As Byte

    #if ESP_UART = 2
        On Interrupt UART2ReceiveInterrupt Call ESP_Isr
    #endif
    #if ESP_UART = 1
        On Interrupt UART1ReceiveInterrupt Call ESP_Isr
    #endif

    ESP_RingHead = 0
    ESP_RingTail = 0
    ESP_LineLen = 0
    ESP_FeedDone = 0
    ESP_Prompt = 0
    ESP_Res = 0
    ESP_Async = 0
    ESP_WifiUp = 0
    ESP_Ready = 0
    ESP_Restarted = 0
    ESP_Restarts = 0
    ESP_ResetSeen = 0
    ESP_Echo = 0
    ESP_SleepOff = 0
    ESP_Fast = 0
    ESP_SpeedFailed = 0
    ESP_PingMs = 65535
    ESP_RssiAbs = 0
    ESP_VersionLen = 0
    ESP_RawGot = 0
    ESP_RawLen = 0
    For EspInLink = 0 To 4
        ESP_LinkState(EspInLink) = ESP_LINK_CLOSED
        ESP_Pending(EspInLink) = 0
        ESP_Fresh(EspInLink) = 0
    Next
    For EspInLink = 1 To 4
        ESP_Ip(EspInLink) = 0
        ESP_Mask(EspInLink) = 0
        ESP_Gw(EspInLink) = 0
    Next

    ESP_HardReset
    ESP_ResetSeen = ESP_Ready
    If ESP_Ready = 0 Then
        // The pin did not reset it (no "ready"): reset it with AT+RST, at 115200 and, if it was left running fast, at ESP_BAUD
        EspInGot = ESP_Cmd("AT+RST")
        If EspInGot = 0 Then
            ESP_SetPicBaud ESP_BAUD
            EspInGot = ESP_Cmd("AT+RST")
            ESP_SetPicBaud 115200
        End If
        EspInWait = 4000
        Do While ESP_Ready = 0
            If EspInWait = 0 Then Exit Do
            EspInGot = ESP_GetLine(1)
            EspInWait--
        Loop
    End If
    ESP_Init = ESP_Configure
    If ESP_Init = 0 Then
        // A failed change of speed resets the ESP and sets ESP_SpeedFailed: set it up again, at 115200
        If ESP_SpeedFailed = 1 Then ESP_Init = ESP_Configure
    End If
    ESP_Restarted = 0
    ESP_UartOver = 0
    ESP_UartFrame = 0
    ESP_RingDrops = 0
End Function

Sub ESP_SpeedUp
    // AT+UART_CUR: the ESP, then its UART, to ESP_BAUD (not stored in the ESP: a reset brings it back to 115200). Checked
    // with AT; when the ESP does not answer it is reset, left at 115200, and ESP_SpeedFailed is set
    #if ESP_BAUD <> 115200
        Dim EspSuTry As Byte
        ESP_Fast = 0
        If ESP_SpeedFailed = 1 Then Exit Sub
        ESP_Begin
        ESP_PutText "AT+UART_CUR="
        ESP_PutLong ESP_BAUD
        ESP_PutText ",8,1,0,0"
        ESP_PutEnd
        If ESP_Wait(1000) <> 1 Then Exit Sub
        // The ESP changes after it has sent OK
        Wait 40 ms
        ESP_SetPicBaud ESP_BAUD
        For EspSuTry = 1 To 3
            Wait 20 ms
            If ESP_Cmd("AT") = 1 Then
                ESP_Fast = 1
                Exit For
            End If
        Next
        If ESP_Fast = 0 Then
            ESP_SpeedFailed = 1
            ESP_HardReset
        End If
    #endif
End Sub

Function ESP_Configure As Byte
    // The set-up commands: echo off, station mode, several links, passive TCP receive, the host name, the version
    Dim EspCfTry As Byte
    Dim EspCfOk As Byte
    ESP_Configure = 0
    // The ESP may still be starting (WIFI events): ask until it answers
    EspCfOk = 0
    For EspCfTry = 1 To 5
        Wait 100 ms
        ESP_Pump
        If ESP_Cmd("ATE0") = 1 Then
            EspCfOk = 1
            Exit For
        End If
    Next
    If EspCfOk = 0 Then Exit Function
    If ESP_Cmd("AT+CWMODE=1") = 0 Then Exit Function
    // The ESP may not have been reset (no "ready"): a server or links left from before stop AT+CIPMUX. Close them first
    EspCfOk = ESP_Cmd("AT+CIPSERVER=0")
    EspCfOk = ESP_Cmd("AT+CIPCLOSE=5")
    If ESP_Cmd("AT+CIPMUX=1") = 0 Then Exit Function
    If ESP_Cmd("AT+CIPRECVMODE=1") = 0 Then Exit Function
    // The peer (address and port) with each datagram
    EspCfOk = ESP_Cmd("AT+CIPDINFO=1")
    // No modem sleep: it adds 10 to 180 ms to every answer
    ESP_SleepOff = ESP_Cmd("AT+SLEEP=0")
    #ifdef ESP_HOSTNAME
        ESP_Begin
        ESP_PutText "AT+CWHOSTNAME="
        ESP_Put 34
        ESP_PutText ESP_HOSTNAME
        ESP_Put 34
        ESP_PutEnd
        EspCfOk = ESP_Wait(2000)
    #endif
    // AT+GMR: "AT version:2.3.0.0(...)"
    EspCfOk = ESP_Cmd("AT+GMR")
    ESP_Configure = 1
    // Faster UART (a failed change resets the ESP and returns 0: the caller sets it up again at 115200)
    #if ESP_BAUD <> 115200
        If ESP_SpeedFailed = 0 Then
            ESP_SpeedUp
            If ESP_SpeedFailed = 1 Then ESP_Configure = 0
        End If
    #endif
End Function

Sub ESP_Join
    // Join the network of WIFI_SSID / WIFI_PASSWORD. Without them the ESP uses the network stored in it. The text is sent,
    // never printed
    // AT+SYSSTORE=0 first: the AT+CWJAP is used but not stored in the ESP, so a failed join leaves the stored network alone
    // (a reset brings the ESP back to it); AT+SYSSTORE=1 after it, the ESP's default. ESP-AT v2 has no AT+CWJAP_CUR (ERROR).
    // Up to three tries, a second apart. The ESP wants " , and \ in the text after a \
    #ifdef WIFI_SSID
        Dim EspJnRes, EspJnTry, EspJnStore As Byte
        EspJnRes = 0
        EspJnStore = ESP_Cmd("AT+SYSSTORE=0")
        For EspJnTry = 1 To 3
            ESP_Begin
            ESP_PutText "AT+CWJAP="
            ESP_Put 34
            ESP_PutEscaped WIFI_SSID
            ESP_Put 34
            ESP_Put 44
            ESP_Put 34
            ESP_PutEscaped WIFI_PASSWORD
            ESP_Put 34
            ESP_PutEnd
            EspJnRes = ESP_Wait(20000)
            If EspJnRes = 1 Then Exit For
            Wait 1 s
        Next
        EspJnStore = ESP_Cmd("AT+SYSSTORE=1")
    #endif
End Sub

Sub ESP_PutEscaped(In EspPeText As String)
    // The text of an AT command string: a backslash before each " , and \
    Dim EspPeIndex, EspPeByte As Byte
    For EspPeIndex = 1 To Len(EspPeText)
        EspPeByte = EspPeText(EspPeIndex)
        If EspPeByte = 34 Then ESP_Put 92
        If EspPeByte = 44 Then ESP_Put 92
        If EspPeByte = 92 Then ESP_Put 92
        ESP_Put EspPeByte
    Next
End Sub

Sub ESP_GetAddress
    // AT+CIPSTA?: the address, mask and gateway. ESP_WifiUp follows the address (0.0.0.0 = no network)
    Dim EspGaRes As Byte
    ESP_Begin
    ESP_PutText "AT+CIPSTA?"
    ESP_PutEnd
    EspGaRes = ESP_Wait(2000)
    ESP_WifiUp = 0
    If EspGaRes = 1 Then
        If ESP_Ip(1) <> 0 Then ESP_WifiUp = 1
    End If
End Sub

Sub ESP_GetRssi
    // AT+CWJAP?: the signal strength into ESP_RssiAbs (-dBm)
    Dim EspGrRes As Byte
    ESP_Begin
    ESP_PutText "AT+CWJAP?"
    ESP_PutEnd
    EspGrRes = ESP_Wait(2000)
End Sub

//--------------------------------------------------------------------------------------------------------------------------------
// Links

Function ESP_Send(In EspSnLink, In EspSnFrom As Word, In EspSnCount As Word) As Byte
    // EspSnCount bytes of EthFrame(EspSnFrom ...) on the link: AT+CIPSEND, the prompt, the bytes, SEND OK. 1 = sent
    Dim EspSnWait As Word
    Dim EspSnGot As Byte
    Dim EspSnIndex As Word
    ESP_Send = 0
    ESP_Begin
    ESP_Prompt = 0
    ESP_PutText "AT+CIPSEND="
    ESP_PutNumber EspSnLink
    ESP_Put 44
    ESP_PutNumber EspSnCount
    ESP_PutEnd
    If ESP_Wait(1000) <> 1 Then Exit Function
    EspSnWait = 1000
    Do While ESP_Prompt = 0
        If EspSnWait = 0 Then Exit Function
        EspSnGot = ESP_GetLine(1)
        EspSnWait--
    Loop
    ESP_Res = 0
    For EspSnIndex = 0 To EspSnCount - 1
        ESP_Put EthFrame(EspSnFrom + EspSnIndex)
    Next
    If ESP_Wait(3000) = 3 Then ESP_Send = 1
End Function

Function ESP_Recv(In EspRvLink, In EspRvTo As Word, In EspRvMax As Word, In EspRvWant As Word) As Word
    // Fetch up to EspRvWant bytes of what the ESP holds for the link; the first EspRvMax are kept at EthFrame(EspRvTo ...),
    // the rest dropped. Returns the number kept
    Dim EspRvRes As Byte
    ESP_Begin
    ESP_RawTo = EspRvTo
    ESP_RawMax = EspRvMax
    ESP_RawGot = 0
    ESP_RawLen = 0
    ESP_PutText "AT+CIPRECVDATA="
    ESP_PutNumber EspRvLink
    ESP_Put 44
    ESP_PutNumber EspRvWant
    ESP_PutEnd
    EspRvRes = ESP_Wait(2000)
    ESP_Recv = ESP_RawGot
    If ESP_RawLen >= ESP_Pending(EspRvLink) Then
        ESP_Pending(EspRvLink) = 0
    Else
        ESP_Pending(EspRvLink) = ESP_Pending(EspRvLink) - ESP_RawLen
    End If
    If EspRvRes <> 1 Then ESP_Pending(EspRvLink) = 0
End Function

Sub ESP_Close(In EspClLink)
    // AT+CIPCLOSE; the ESP then reports "n,CLOSED". The ESP refuses it while it is still sending ("busy"): tried again up to
    // 3 times, 30 ms apart, unless the link has closed meanwhile. An answer of ERROR on the last try means the link was not
    // open
    Dim EspClRes, EspClTry As Byte
    EspClRes = 0
    For EspClTry = 1 To 3
        ESP_Begin
        ESP_PutText "AT+CIPCLOSE="
        ESP_PutNumber EspClLink
        ESP_PutEnd
        EspClRes = ESP_Wait(1000)
        If EspClRes = 1 Then Exit For
        If ESP_LinkState(EspClLink) = ESP_LINK_CLOSED Then Exit For
        Wait 30 ms
    Next
    If EspClRes <> 1 Then
        ESP_LinkState(EspClLink) = ESP_LINK_CLOSED
        ESP_Pending(EspClLink) = 0
    End If
End Sub

Sub ESP_Connect(In EspCnLink, In EspCnIp1, In EspCnIp2, In EspCnIp3, In EspCnIp4, In EspCnPort As Word)
    // AT+CIPSTART as a TCP client. Not waited for: the link goes to ESP_LINK_OPEN or back to ESP_LINK_CLOSED by itself
    ESP_Begin
    ESP_PutText "AT+CIPSTART="
    ESP_PutNumber EspCnLink
    ESP_PutText ","
    ESP_Put 34
    ESP_PutText "TCP"
    ESP_Put 34
    ESP_PutText ","
    ESP_Put 34
    ESP_PutNumber EspCnIp1
    ESP_PutText "."
    ESP_PutNumber EspCnIp2
    ESP_PutText "."
    ESP_PutNumber EspCnIp3
    ESP_PutText "."
    ESP_PutNumber EspCnIp4
    ESP_Put 34
    ESP_PutText ","
    ESP_PutNumber EspCnPort
    ESP_PutEnd
    ESP_LinkState(EspCnLink) = ESP_LINK_OPENING
    ESP_Pending(EspCnLink) = 0
    ESP_Async = 1
End Sub

Sub ESP_GetDns
    // AT+CIPDNS?: the DNS server the ESP got (ESP_Dns(1-4)), 0.0.0.0 when none
    Dim EspGdRes As Byte
    ESP_Dns(1) = 0 : ESP_Dns(2) = 0 : ESP_Dns(3) = 0 : ESP_Dns(4) = 0
    ESP_Begin
    ESP_PutText "AT+CIPDNS?"
    ESP_PutEnd
    EspGdRes = ESP_Wait(2000)
End Sub

Function ESP_UdpOpen(In EspUoLink, In EspUoPort As Word, In EspUoIp1, In EspUoIp2, In EspUoIp3, In EspUoIp4, In EspUoRemote As Word) As Byte
    // A UDP link on local port EspUoPort whose destination can change with each send (mode 2); the first destination is
    // given. Closed first when open. 1 = open
    Dim EspUoRes As Byte
    ESP_UdpOpen = 0
    If ESP_LinkState(EspUoLink) <> ESP_LINK_CLOSED Then ESP_Close EspUoLink
    ESP_Begin
    ESP_PutText "AT+CIPSTART="
    ESP_PutNumber EspUoLink
    ESP_PutText ","
    ESP_Put 34
    ESP_PutText "UDP"
    ESP_Put 34
    ESP_PutText ","
    ESP_Put 34
    ESP_PutNumber EspUoIp1
    ESP_PutText "."
    ESP_PutNumber EspUoIp2
    ESP_PutText "."
    ESP_PutNumber EspUoIp3
    ESP_PutText "."
    ESP_PutNumber EspUoIp4
    ESP_Put 34
    ESP_PutText ","
    ESP_PutNumber EspUoRemote
    ESP_PutText ","
    ESP_PutNumber EspUoPort
    ESP_PutText ",2"
    ESP_PutEnd
    EspUoRes = ESP_Wait(3000)
    If EspUoRes = 1 Then ESP_UdpOpen = 1
End Function

Function ESP_SendTo(In EspStLink, In EspStFrom As Word, In EspStCount As Word, In EspStIp1, In EspStIp2, In EspStIp3, In EspStIp4, In EspStPort As Word) As Byte
    // A datagram: EspStCount bytes of EthFrame(EspStFrom ...) to the address and port, on a UDP link of mode 2. 1 = SEND OK
    Dim EspStWait As Word
    Dim EspStGot As Byte
    Dim EspStIndex As Word
    ESP_SendTo = 0
    ESP_Begin
    ESP_Prompt = 0
    ESP_PutText "AT+CIPSEND="
    ESP_PutNumber EspStLink
    ESP_Put 44
    ESP_PutNumber EspStCount
    ESP_PutText ","
    ESP_Put 34
    ESP_PutNumber EspStIp1
    ESP_PutText "."
    ESP_PutNumber EspStIp2
    ESP_PutText "."
    ESP_PutNumber EspStIp3
    ESP_PutText "."
    ESP_PutNumber EspStIp4
    ESP_Put 34
    ESP_PutText ","
    ESP_PutNumber EspStPort
    ESP_PutEnd
    If ESP_Wait(1000) <> 1 Then Exit Function
    EspStWait = 1000
    Do While ESP_Prompt = 0
        If EspStWait = 0 Then Exit Function
        EspStGot = ESP_GetLine(1)
        EspStWait--
    Loop
    ESP_Res = 0
    For EspStIndex = 0 To EspStCount - 1
        ESP_Put EthFrame(EspStFrom + EspStIndex)
    Next
    If ESP_Wait(3000) = 3 Then ESP_SendTo = 1
End Function

Function ESP_PingOnce(In EspPgIp1, In EspPgIp2, In EspPgIp3, In EspPgIp4) As Word
    // AT+PING: milliseconds to the answer, 65535 when none
    Dim EspPgRes As Byte
    ESP_PingMs = 65535
    ESP_Begin
    ESP_PutText "AT+PING="
    ESP_Put 34
    ESP_PutNumber EspPgIp1
    ESP_PutText "."
    ESP_PutNumber EspPgIp2
    ESP_PutText "."
    ESP_PutNumber EspPgIp3
    ESP_PutText "."
    ESP_PutNumber EspPgIp4
    ESP_Put 34
    ESP_PutEnd
    EspPgRes = ESP_Wait(4000)
    ESP_PingOnce = ESP_PingMs
End Function

//--------------------------------------------------------------------------------------------------------------------------------
// Diagnostics

#if STACK_CONSOLE <> 0
Sub ShowESPStatus
    Dim EspShIndex As Byte
    CONSOLE_Print "ESP-AT "
    For EspShIndex = 1 To ESP_VersionLen
        CONSOLE_Char ESP_Version(EspShIndex)
    Next
    CONSOLE_Print "  host " : CONSOLE_Print ESP_HOSTNAME
    CONSOLE_CRLF
    CONSOLE_Print "IP "
    ESP_PrintQuad ESP_Ip(1), ESP_Ip(2), ESP_Ip(3), ESP_Ip(4)
    CONSOLE_Print "  mask "
    ESP_PrintQuad ESP_Mask(1), ESP_Mask(2), ESP_Mask(3), ESP_Mask(4)
    CONSOLE_Print "  gateway "
    ESP_PrintQuad ESP_Gw(1), ESP_Gw(2), ESP_Gw(3), ESP_Gw(4)
    CONSOLE_CRLF
    CONSOLE_Print "Wi-Fi "
    If ESP_WifiUp = 1 Then
        CONSOLE_Print "up, -" : CONSOLE_Number ESP_RssiAbs : CONSOLE_Print " dBm"
    Else
        CONSOLE_Print "down"
    End If
    CONSOLE_Print "  links"
    For EspShIndex = 0 To 4
        CONSOLE_Print " " : CONSOLE_Number ESP_LinkState(EspShIndex) : CONSOLE_Print "/" : CONSOLE_Number ESP_Pending(EspShIndex)
    Next
    CONSOLE_CRLF
    CONSOLE_Print "UART" : CONSOLE_Number ESP_UART : CONSOLE_Print " "
    If ESP_Fast = 1 Then
        CONSOLE_Number ESP_BAUD
    Else
        CONSOLE_Print "115200"
    End If
    CONSOLE_Print " baud"
    If ESP_SpeedFailed = 1 Then CONSOLE_Print " (the change to ESP_BAUD failed)"
    CONSOLE_CRLF
    CONSOLE_Print "Modem sleep "
    If ESP_SleepOff = 1 Then
        CONSOLE_Print "off"
    Else
        CONSOLE_Print "NOT turned off"
    End If
    CONSOLE_Print "  reset pin "
    If ESP_ResetSeen = 1 Then
        CONSOLE_Print "resets the ESP (ready seen)"
    Else
        CONSOLE_Print "no ready seen (AT+RST used)"
    End If
    CONSOLE_CRLF
    // The ESP's own view of its links
    ESP_Echo = 1
    ESP_Begin
    ESP_PutText "AT+CIPSTATUS"
    ESP_PutEnd
    EspShIndex = ESP_Wait(1000)
    ESP_Echo = 0
    CONSOLE_Print "UART" : CONSOLE_Number ESP_UART : CONSOLE_Print " overrun " : CONSOLE_Number ESP_UartOver : CONSOLE_Print "  framing " : CONSOLE_Number ESP_UartFrame
    CONSOLE_Print "  ring drops " : CONSOLE_Number ESP_RingDrops : CONSOLE_Print "  ESP restarts " : CONSOLE_Number ESP_Restarts
    CONSOLE_CRLF
End Sub

Sub ESP_ShowLine
    // The line just received, on the console. The reply to AT+CWJAP? (+CWJAP:"network",...) holds the network name,
    // which is never printed: only its signal part is shown
    Dim EspSlIndex As Byte
    If ESP_LineLen >= 8 Then
        If ESP_Line(8) = 34 Then
            If ESP_Starts("+CWJAP:") = 1 Then
                CONSOLE_Print "  ESP: +CWJAP: (joined; the network name is not shown)"
                CONSOLE_CRLF
                Exit Sub
            End If
        End If
    End If
    CONSOLE_Print "  ESP: "
    For EspSlIndex = 1 To ESP_LineLen
        CONSOLE_Char ESP_Line(EspSlIndex)
    Next
    CONSOLE_CRLF
End Sub

Sub ESP_PrintQuad(In EspPqA, In EspPqB, In EspPqC, In EspPqD)
    CONSOLE_Number EspPqA : CONSOLE_Print "." : CONSOLE_Number EspPqB : CONSOLE_Print "." : CONSOLE_Number EspPqC : CONSOLE_Print "." : CONSOLE_Number EspPqD
End Sub
#endif
