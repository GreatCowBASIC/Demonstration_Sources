'    Change 1690 test suite - shared tests, included by each chip program in this folder.
'
'    The change (CompileCalcAdd in gcbasic.bas, build 1690):
'      1. Answer = Value + Answer is compiled as Answer = Answer + Value (every chip family).
'      2. Answer = Value - Answer works each high byte in a calc byte, then copies it to Answer (12 and 14 bit core).
'    Before build 1690, on 12 and 14 bit core PIC (no addwfc), both forms copied each high byte of Value into Answer
'    before that byte of Answer was used, so the high bytes were wrong. The compiler writes the result straight into
'    Answer for 64-bit (ULongInt) values; Word and Long go through a temporary variable, so they are checked as controls.
'
'    Each test prints its name, the result and PASS or FAIL. The last line is "Passed: n  Failed: n".
'    Expected with build 1690 or later: Failed: 0. With build 1689 on 16F877A the 64-bit tests fail.

Dim Change1690PassCount, Change1690FailCount as Byte

Dim ByteValue, ByteAnswer as Byte
Dim WordValue, WordAnswer as Word
Dim IntegerValue, IntegerAnswer as Integer
Dim LongValue, LongAnswer, LongOther as Long
Dim ActualLowPart, ActualHighPart as Long

'ULongInt variables need a Sys name
Dim SysChange1690Value, SysChange1690Answer, SysChange1690Other as ULongInt

Sub RunChange1690Tests

  Change1690PassCount = 0
  Change1690FailCount = 0

  wait 2 s 
  HSerPrintCRLF
  HSerPrintList ChipNameStr, "\r\n"
  HSerPrint "Change 1690: Answer = Value + Answer, Answer = Value - Answer"
  HSerPrintCRLF

  'Split in parts: one sub would not fit a 2K page on the 16F877A
  RunBigAddTests
  RunBigSubtractTests
  RunBigControlTests
  RunSmallTypeTests

  HSerPrintCRLF
  HSerPrint "Passed: "
  HSerPrint Change1690PassCount
  HSerPrint "  Failed: "
  HSerPrint Change1690FailCount
  HSerPrintCRLF

End Sub

Sub RunBigAddTests
  '------------------------------------------------------------ 64-bit add: Answer = Value + Answer
  SetBigValue 0xFFFFFFFF, 0
  SetBigAnswer 1, 0
  SysChange1690Answer = SysChange1690Value + SysChange1690Answer
  CheckBig "A1 0x00000000FFFFFFFF + 1          ", 0, 1

  SetBigValue 0xFFFFFFFF, 0xFFFFFFFF
  SetBigAnswer 1, 0
  SysChange1690Answer = SysChange1690Value + SysChange1690Answer
  CheckBig "A2 0xFFFFFFFFFFFFFFFF + 1 (wraps) ", 0, 0

  SetBigValue 0x9ABCDEF0, 0x12345678
  SetBigAnswer 0x87654321, 0x0FEDCBA9
  SysChange1690Answer = SysChange1690Value + SysChange1690Answer
  CheckBig "A3 0x123456789ABCDEF0 + 0x0FEDCB.. ", 0x22222211, 0x22222222

  'Every byte 255 + 255 with carry in: the case the carry code handles with a skip
  SetBigValue 0xFFFFFFFF, 0xFFFFFFFF
  SetBigAnswer 0xFFFFFFFF, 0xFFFFFFFF
  SysChange1690Answer = SysChange1690Value + SysChange1690Answer
  CheckBig "A4 0xFF..FF + 0xFF..FF            ", 0xFFFFFFFE, 0xFFFFFFFF

  SetBigValue 0x00FF00FF, 0x00FF00FF
  SetBigAnswer 0x00010001, 0x00010001
  SysChange1690Answer = SysChange1690Value + SysChange1690Answer
  CheckBig "A5 0x00FF00FF.. + 0x00010001..    ", 0x01000100, 0x01000100

  'The StringToSingle case: ten adds of 390 (passes 255 on the 7th add)
  SetBigValue 390, 0
  SetBigAnswer 0, 0
  Repeat 10
    SysChange1690Answer = SysChange1690Value + SysChange1690Answer
  End Repeat
  CheckBig "A6 ten adds of 390                ", 3900, 0
End Sub

Sub RunBigSubtractTests
  '------------------------------------------------------------ 64-bit subtract: Answer = Value - Answer
  SetBigValue 0, 1
  SetBigAnswer 1, 0
  SysChange1690Answer = SysChange1690Value - SysChange1690Answer
  CheckBig "S1 0x0000000100000000 - 1         ", 0xFFFFFFFF, 0

  SetBigValue 0, 0
  SetBigAnswer 1, 0
  SysChange1690Answer = SysChange1690Value - SysChange1690Answer
  CheckBig "S2 0 - 1 (wraps)                  ", 0xFFFFFFFF, 0xFFFFFFFF

  SetBigValue 0x22222211, 0x22222222
  SetBigAnswer 0x87654321, 0x0FEDCBA9
  SysChange1690Answer = SysChange1690Value - SysChange1690Answer
  CheckBig "S3 0x2222222222222211 - 0x0FEDC.. ", 0x9ABCDEF0, 0x12345678

  'Borrow through every byte with Answer bytes of 255: the skip case for subtract
  SetBigValue 5, 0
  SetBigAnswer 0xFFFFFFFF, 0xFFFFFFFF
  SysChange1690Answer = SysChange1690Value - SysChange1690Answer
  CheckBig "S4 5 - 0xFF..FF (wraps)           ", 6, 0

  SetBigValue 0, 0x01000000
  SetBigAnswer 0xFFFFFFFF, 0x00FFFFFF
  SysChange1690Answer = SysChange1690Value - SysChange1690Answer
  CheckBig "S5 0x0100000000000000 - 0x00FF..  ", 1, 0
End Sub

Sub RunBigControlTests
  '------------------------------------------------------------ 64-bit controls: forms the change must not alter
  SetBigValue 0x9ABCDEF0, 0x12345678
  SetBigAnswer 0x87654321, 0x0FEDCBA9
  SysChange1690Answer = SysChange1690Answer + SysChange1690Value
  CheckBig "C1 Answer = Answer + Value        ", 0x22222211, 0x22222222

  SetBigValue 0x22222211, 0x22222222
  SetBigAnswer 0x87654321, 0x0FEDCBA9
  SysChange1690Answer = SysChange1690Answer - SysChange1690Value
  CheckBig "C2 Answer = Answer - Value        ", 0x65432110, 0xEDCBA987

  SetBigValue 0x9ABCDEF0, 0x12345678
  SysChange1690Other = SysChange1690Value
  SetBigValue 0x87654321, 0x0FEDCBA9
  SysChange1690Answer = SysChange1690Other + SysChange1690Value
  CheckBig "C3 Answer = Other + Value         ", 0x22222211, 0x22222222
End Sub

Sub RunSmallTypeTests
  '------------------------------------------------------------ Byte, Word, Integer, Long in the same forms
  ByteValue = 200 : ByteAnswer = 100
  ByteAnswer = ByteValue + ByteAnswer
  CheckLong "B1 Byte 200 + 100 (wraps)         ", ByteAnswer, 44

  ByteValue = 10 : ByteAnswer = 20
  ByteAnswer = ByteValue - ByteAnswer
  CheckLong "B2 Byte 10 - 20 (wraps)           ", ByteAnswer, 246

  WordValue = 390 : WordAnswer = 300
  WordAnswer = WordValue + WordAnswer
  CheckLong "W1 Word 390 + 300                 ", WordAnswer, 690

  WordValue = 0x80FF : WordAnswer = 0x7F01
  WordAnswer = WordValue + WordAnswer
  CheckLong "W2 Word 0x80FF + 0x7F01 (wraps)   ", WordAnswer, 0

  WordValue = 0x0100 : WordAnswer = 1
  WordAnswer = WordValue - WordAnswer
  CheckLong "W3 Word 0x0100 - 1                ", WordAnswer, 0x00FF

  WordValue = 0 : WordAnswer = 1
  WordAnswer = WordValue - WordAnswer
  CheckLong "W4 Word 0 - 1 (wraps)             ", WordAnswer, 0xFFFF

  IntegerValue = -5 : IntegerAnswer = 3
  IntegerAnswer = IntegerValue + IntegerAnswer
  CheckLong "I1 Integer -5 + 3 = -2            ", [word]IntegerAnswer, 65534

  IntegerValue = 3 : IntegerAnswer = 5
  IntegerAnswer = IntegerValue - IntegerAnswer
  CheckLong "I2 Integer 3 - 5 = -2             ", [word]IntegerAnswer, 65534

  LongValue = 0x00FFFFFF : LongAnswer = 1
  LongAnswer = LongValue + LongAnswer
  CheckLong "L1 Long 0x00FFFFFF + 1            ", LongAnswer, 0x01000000

  LongValue = 0xFFFFFFFF : LongAnswer = 2
  LongAnswer = LongValue + LongAnswer
  CheckLong "L2 Long 0xFFFFFFFF + 2 (wraps)    ", LongAnswer, 1

  LongValue = 0x01000000 : LongAnswer = 1
  LongAnswer = LongValue - LongAnswer
  CheckLong "L3 Long 0x01000000 - 1            ", LongAnswer, 0x00FFFFFF

  LongValue = 5 : LongAnswer = 0xFFFFFFFF
  LongAnswer = LongValue - LongAnswer
  CheckLong "L4 Long 5 - 0xFFFFFFFF (wraps)    ", LongAnswer, 6

  'Constant first: the compiler already swaps 1000 + Answer, check it still does
  LongAnswer = 70000
  LongAnswer = 100000 + LongAnswer
  CheckLong "L5 Long 100000 + Answer           ", LongAnswer, 170000

  LongAnswer = 70000
  LongAnswer = 100000 - LongAnswer
  CheckLong "L6 Long 100000 - Answer           ", LongAnswer, 30000

End Sub

Sub SetBigValue (In LowPart as Long, In HighPart as Long)
  [byte]SysChange1690Value = [byte]LowPart
  SysChange1690Value_H = LowPart_H
  SysChange1690Value_U = LowPart_U
  SysChange1690Value_E = LowPart_E
  SysChange1690Value_A = [byte]HighPart
  SysChange1690Value_B = HighPart_H
  SysChange1690Value_C = HighPart_U
  SysChange1690Value_D = HighPart_E
End Sub

Sub SetBigAnswer (In LowPart as Long, In HighPart as Long)
  [byte]SysChange1690Answer = [byte]LowPart
  SysChange1690Answer_H = LowPart_H
  SysChange1690Answer_U = LowPart_U
  SysChange1690Answer_E = LowPart_E
  SysChange1690Answer_A = [byte]HighPart
  SysChange1690Answer_B = HighPart_H
  SysChange1690Answer_C = HighPart_U
  SysChange1690Answer_D = HighPart_E
End Sub

Sub CheckBig (In TestName as String, In ExpectedLow as Long, In ExpectedHigh as Long)
  PulseOut PORTA.0, 100 ms
  [byte]ActualLowPart = [byte]SysChange1690Answer
  ActualLowPart_H = SysChange1690Answer_H
  ActualLowPart_U = SysChange1690Answer_U
  ActualLowPart_E = SysChange1690Answer_E
  [byte]ActualHighPart = SysChange1690Answer_A
  ActualHighPart_H = SysChange1690Answer_B
  ActualHighPart_U = SysChange1690Answer_C
  ActualHighPart_E = SysChange1690Answer_D

  HSerPrint TestName
  HSerPrint " 0x"
  HSerPrint LongToHex(ActualHighPart)
  HSerPrint LongToHex(ActualLowPart)
  If ActualLowPart = ExpectedLow And ActualHighPart = ExpectedHigh Then
    HSerPrint " PASS"
    Change1690PassCount++
  Else
    HSerPrint " FAIL expected 0x"
    HSerPrint LongToHex(ExpectedHigh)
    HSerPrint LongToHex(ExpectedLow)
    Change1690FailCount++
  End If
  HSerPrintCRLF
End Sub

Sub CheckLong (In TestName as String, In ActualValue as Long, In ExpectedValue as Long)
  PulseOut PORTA.0, 100 ms
  HSerPrint TestName
  HSerPrint " 0x"
  HSerPrint LongToHex(ActualValue)
  If ActualValue = ExpectedValue Then
    HSerPrint " PASS"
    Change1690PassCount++
  Else
    HSerPrint " FAIL expected 0x"
    HSerPrint LongToHex(ExpectedValue)
    Change1690FailCount++
  End If
  HSerPrintCRLF
End Sub
