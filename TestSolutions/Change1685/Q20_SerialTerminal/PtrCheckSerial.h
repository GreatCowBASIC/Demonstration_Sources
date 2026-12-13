' Pointer proof suite - shared result reporting, serial terminal version for the 18F16Q20.
'
' The same calls as PtrCheck.h (TestStart, CheckByte / CheckWord / CheckLong, TestFinish), and every check is
' also printed on the serial terminal, so the test can be watched on real hardware:
'
'   ==== PtrBasic ====
'   Check  1 PASS  171
'   Check  2 FAIL  actual 17 expected 18
'   ...
'   RESULT: FAIL  first failed check 2, 1 of 16 failed
'
' Terminal: 9600 baud, 8 data bits, no parity, 1 stop bit. TX is RB7: connect it to the RX of a USB-serial adapter.
' TestResult, FailedCheck and FailCount are set as in PtrCheck.h, so an MDB run can still read them.
' The checks use only ordinary variables, never pointers, so they are an independent oracle.

#define USART_BAUD_RATE 9600
#define USART_TX_BLOCKING
#define USART_DELAY OFF

#startup InitPtrSerialPPS, 85

#define PTR_PASS 0x55
#define PTR_FAIL 0xAA
#define PTR_RUNNING 0x00

Dim TestResult As Byte
Dim FailedCheck As Byte
Dim FailCount As Byte
Dim CheckCount As Byte

Sub InitPtrSerialPPS
    ' UART1 TX on RB7
    Dir PORTB.7 Out
    RB7PPS = 0x0013
End Sub

Sub TestTitle(In TitleText As String)
    ' Let the terminal settle, then print the name of the test
    Wait 200 ms
    HSerPrintCRLF
    HSerPrint "==== "
    HSerPrint TitleText
    HSerPrint " ===="
    HSerPrintCRLF
End Sub

Sub TestStart
    TestResult = PTR_RUNNING
    FailedCheck = 0
    FailCount = 0
    CheckCount = 0
End Sub

Sub RecordFailure(In FailedNumber As Byte)
    FailCount = FailCount + 1
    If FailedCheck = 0 Then
        FailedCheck = FailedNumber
    End If
End Sub

Sub PrintCheckNumber(In CheckNumber As Byte)
    CheckCount = CheckCount + 1
    HSerPrint "Check "
    If CheckNumber < 10 Then
        HSerPrint " "
    End If
    HSerPrint CheckNumber
End Sub

Sub CheckByte(In CheckNumber As Byte, In ActualByte As Byte, In ExpectedByte As Byte)
    PrintCheckNumber CheckNumber
    If ActualByte = ExpectedByte Then
        HSerPrint " PASS  "
        HSerPrint ActualByte
    Else
        RecordFailure CheckNumber
        HSerPrint " FAIL  actual "
        HSerPrint ActualByte
        HSerPrint " expected "
        HSerPrint ExpectedByte
    End If
    HSerPrintCRLF
End Sub

Sub CheckWord(In CheckNumber As Byte, In ActualWord As Word, In ExpectedWord As Word)
    PrintCheckNumber CheckNumber
    If ActualWord = ExpectedWord Then
        HSerPrint " PASS  "
        HSerPrint ActualWord
    Else
        RecordFailure CheckNumber
        HSerPrint " FAIL  actual "
        HSerPrint ActualWord
        HSerPrint " expected "
        HSerPrint ExpectedWord
    End If
    HSerPrintCRLF
End Sub

Sub CheckLong(In CheckNumber As Byte, In ActualLong As Long, In ExpectedLong As Long)
    PrintCheckNumber CheckNumber
    If ActualLong = ExpectedLong Then
        HSerPrint " PASS  "
        HSerPrint ActualLong
    Else
        RecordFailure CheckNumber
        HSerPrint " FAIL  actual "
        HSerPrint ActualLong
        HSerPrint " expected "
        HSerPrint ExpectedLong
    End If
    HSerPrintCRLF
End Sub

Sub TestFinish
    If FailCount = 0 Then
        TestResult = PTR_PASS
        HSerPrint "RESULT: PASS  all "
        HSerPrint CheckCount
        HSerPrint " checks passed"
    Else
        TestResult = PTR_FAIL
        HSerPrint "RESULT: FAIL  first failed check "
        HSerPrint FailedCheck
        HSerPrint ", "
        HSerPrint FailCount
        HSerPrint " of "
        HSerPrint CheckCount
        HSerPrint " failed"
    End If
    HSerPrintCRLF
    Do
PtrTestFinished:
    Loop
End Sub
