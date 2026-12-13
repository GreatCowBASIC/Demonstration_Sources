' Pointer proof suite - shared result reporting.
'
' Each test calls TestStart, then CheckByte / CheckWord / CheckLong with a check number, then TestFinish.
' TestFinish sets TestResult and stops at the label PtrTestFinished (an endless loop), where an MDB run
' sets its breakpoint and reads the result variables:
'   TestResult  = PTR_PASS (0x55) when every check passed, PTR_FAIL (0xAA) when any failed,
'                 PTR_RUNNING (0x00) if the program never reached TestFinish (a crash or a hang).
'   FailedCheck = the number of the first check that failed (0 when all passed).
'   FailCount   = how many checks failed.
'
' The checks use only ordinary variables and arrays, never pointers, so they are an independent oracle.

#define PTR_PASS 0x55
#define PTR_FAIL 0xAA
#define PTR_RUNNING 0x00

Dim TestResult As Byte
Dim FailedCheck As Byte
Dim FailCount As Byte

Sub TestStart
    TestResult = PTR_RUNNING
    FailedCheck = 0
    FailCount = 0
End Sub

Sub RecordFailure(In FailedNumber As Byte)
    FailCount = FailCount + 1
    If FailedCheck = 0 Then
        FailedCheck = FailedNumber
    End If
End Sub

Sub CheckByte(In CheckNumber As Byte, In ActualByte As Byte, In ExpectedByte As Byte)
    If ActualByte <> ExpectedByte Then
        RecordFailure CheckNumber
    End If
End Sub

Sub CheckWord(In CheckNumber As Byte, In ActualWord As Word, In ExpectedWord As Word)
    If ActualWord <> ExpectedWord Then
        RecordFailure CheckNumber
    End If
End Sub

Sub CheckLong(In CheckNumber As Byte, In ActualLong As Long, In ExpectedLong As Long)
    If ActualLong <> ExpectedLong Then
        RecordFailure CheckNumber
    End If
End Sub

Sub TestFinish
    If FailCount = 0 Then
        TestResult = PTR_PASS
    Else
        TestResult = PTR_FAIL
    End If
    Do
PtrTestFinished:
    Loop
End Sub
