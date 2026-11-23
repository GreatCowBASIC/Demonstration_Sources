// touch_4wire.h - a 4-wire resistive touch panel: is it pressed, and a touch event once for each press.
//
// A 4-wire panel is two resistive plates, one over the other, each with a wire at both ends: XP and XM on one
// plate, YP and YM on the other. On the 8-bit display shields (the "UNO" ILI9341 / MCUFRIEND shields) the four
// wires share the display's pins: two control lines (on the ADC) and two data lines. This library borrows the
// four pins for the reading and gives them back as outputs, so it is called between display updates, never in
// an interrupt that can come during one.
//
// The reading: XP and XM driven low (the X plate at 0 V), YP an input with its pull-up, YM an input (open). Not
// pressed, YP is pulled up (near 1023); pressed, the plates touch and YP is pulled down towards 0 V.
//
// Settings (the four pins and YP's ADC channel are needed):
//   #define TOUCH_XP        PortB.0     // D8, the display's DB0
//   #define TOUCH_XM        PortC.2     // A2, the display's RS
//   #define TOUCH_YP        PortC.3     // A3, the display's CS
//   #define TOUCH_YM        PortB.1     // D9, the display's DB1
//   #define TOUCH_YP_AN     AN3         // YP's ADC channel
//   #define TOUCH_XM_AN     AN2         // XM's ADC channel: only for TouchRawY
//   #define TOUCH_THRESHOLD 500         // a reading below this (of 1023) is pressed; default 500
//   #define TOUCH_DEBOUNCE  2           // readings in a row, pressed (or released) to count; default 2
//   #define TOUCH_DOUBLE_CALLS 20       // TouchTaps: calls to wait for a second tap; default 20 (0.4 s at 20 ms)
//
// After a reading the four pins are outputs again, with YP and XM high. On the display shields that is CS high
// (the display not selected) and RS high (data), as the display library leaves them. The data lines' levels do
// not matter: the next transfer sets them.
//
// Methods:
//   TouchPressed()    1 when the panel is pressed now, else 0
//   TouchEvent()      1 once for each press (TOUCH_DEBOUNCE readings in a row pressed); 0 until the panel has
//                     been released (TOUCH_DEBOUNCE readings in a row) and pressed again. Call it every 10 to
//                     50 ms.
//   TouchTaps()       TOUCH_NONE (0), TOUCH_SINGLE (1) or TOUCH_DOUBLE (2). A tap starts a wait of
//                     TOUCH_DOUBLE_CALLS calls: a second tap in it is TOUCH_DOUBLE (at once); none is TOUCH_SINGLE
//                     (at the end of the wait). Call it every 20 ms (the wait is counted in calls, not time).
//                     Use either TouchEvent or TouchTaps in a program, not both.
//   TouchRawX()       where the panel is pressed along the X plate, 0 .. 1023 (raw: not calibrated, and only
//   TouchRawY()       right while it is pressed). TouchRawY needs TOUCH_XM_AN. Which is the screen's x, and
//                     which way, depends on the panel: find it with Touch_Calibrate_ILI9341_mega328p.gcb.
//
// Found on the shield used here with a probe (an analog pin with its pull-up, each data pin low in turn):
// A2 - D8 and A3 - D9 read about 30 of 1023, every other pair 900 or more.
//
// Change log
//   09/11/2026  First version: for the Arduino Uno with an 8-bit ILI9341 shield (ATmega328P); no chip registers,
//               so any chip with an ADC on YP
//   09/11/2026  TouchTaps: a single or a double tap
//   09/11/2026  TouchRawX, TouchRawY: where it is pressed (raw)

#script
    If NODEF(TOUCH_XP) Then
        Error "touch_4wire.h: TOUCH_XP is not defined (the X plate's + wire)"
    End If
    If NODEF(TOUCH_XM) Then
        Error "touch_4wire.h: TOUCH_XM is not defined (the X plate's - wire)"
    End If
    If NODEF(TOUCH_YP) Then
        Error "touch_4wire.h: TOUCH_YP is not defined (the Y plate's + wire, on the ADC)"
    End If
    If NODEF(TOUCH_YM) Then
        Error "touch_4wire.h: TOUCH_YM is not defined (the Y plate's - wire)"
    End If
    If NODEF(TOUCH_YP_AN) Then
        Error "touch_4wire.h: TOUCH_YP_AN is not defined (YP's ADC channel, eg AN3)"
    End If
#endscript

#ifndef TOUCH_THRESHOLD
    #define TOUCH_THRESHOLD 500
#endif
#ifndef TOUCH_DEBOUNCE
    #define TOUCH_DEBOUNCE 2
#endif
#ifndef TOUCH_DOUBLE_CALLS
    #define TOUCH_DOUBLE_CALLS 20
#endif

#define TOUCH_NONE   0
#define TOUCH_SINGLE 1
#define TOUCH_DOUBLE 2

#startup TouchInit

Dim TouchCount As Byte          // readings in a row that differ from TouchDown
Dim TouchDown As Bit            // 1 = the press has been counted (TouchEvent), until a release
Dim TouchTapWait As Byte        // TouchTaps: calls left to wait for a second tap (0 = no tap waiting)

'''Start: no press counted
Sub TouchInit
    TouchCount = 0
    TouchDown = 0
    TouchTapWait = 0
End Sub

'''1 when the panel is pressed now. The four pins are outputs again after, YP and XM high.
Function TouchPressed As Byte
    Dim TouchReading As Word

    // the X plate at 0 V
    TOUCH_XP = 0
    TOUCH_XM = 0
    Dir TOUCH_XP Out
    Dir TOUCH_XM Out
    // YM open, YP an input with its pull-up (on an AVR, the port bit 1 on an input)
    Dir TOUCH_YM In
    TOUCH_YM = 0
    Dir TOUCH_YP In
    TOUCH_YP = 1
    Wait 100 us                 // the plates' capacitance charges through the pull-up
    TouchReading = ReadAD10(TOUCH_YP_AN)

    TouchPressed = 0
    If TouchReading < TOUCH_THRESHOLD Then TouchPressed = 1

    TouchPinsBack
End Function

'''The four pins back as outputs, YP and XM high (CS and RS idle on a display shield)
Sub TouchPinsBack
    TOUCH_YP = 1
    TOUCH_XM = 1
    Dir TOUCH_YP Out
    Dir TOUCH_XM Out
    Dir TOUCH_XP Out
    Dir TOUCH_YM Out
End Sub

'''Where the panel is pressed along the X plate (raw, 0 .. 1023): the X plate from 0 V (XM) to 5 V (XP), read on
'''YP with YM open. The mean of 4 readings. Only right while the panel is pressed.
Function TouchRawX As Word
    Dim TouchSum As Word
    TOUCH_XP = 1
    TOUCH_XM = 0
    Dir TOUCH_XP Out
    Dir TOUCH_XM Out
    Dir TOUCH_YP In
    TOUCH_YP = 0
    Dir TOUCH_YM In
    TOUCH_YM = 0
    Wait 100 us
    TouchSum = 0
    Repeat 4
        TouchSum = TouchSum + ReadAD10(TOUCH_YP_AN)
    End Repeat
    TouchRawX = TouchSum / 4
    TouchPinsBack
End Function

#ifdef TOUCH_XM_AN
'''Where the panel is pressed along the Y plate (raw, 0 .. 1023): the Y plate from 0 V (YM) to 5 V (YP), read on
'''XM with XP open. The mean of 4 readings. Only right while the panel is pressed. Needs TOUCH_XM_AN.
Function TouchRawY As Word
    Dim TouchSum As Word
    TOUCH_YP = 1
    TOUCH_YM = 0
    Dir TOUCH_YP Out
    Dir TOUCH_YM Out
    Dir TOUCH_XP In
    TOUCH_XP = 0
    Dir TOUCH_XM In
    TOUCH_XM = 0
    Wait 100 us
    TouchSum = 0
    Repeat 4
        TouchSum = TouchSum + ReadAD10(TOUCH_XM_AN)
    End Repeat
    TouchRawY = TouchSum / 4
    TouchPinsBack
End Function
#endif

'''1 once for each press: TOUCH_DEBOUNCE readings in a row pressed. Then 0 until TOUCH_DEBOUNCE readings in a row
'''released, and a new press. Call it every 10 to 50 ms.
Function TouchEvent As Byte
    Dim TouchNow As Bit
    TouchEvent = 0
    TouchNow = 0
    If TouchPressed() = 1 Then TouchNow = 1
    If TouchNow = TouchDown Then
        TouchCount = 0                  // as it was: nothing to count
        Exit Function
    End If
    TouchCount++
    If TouchCount < TOUCH_DEBOUNCE Then Exit Function
    TouchCount = 0
    TouchDown = TouchNow
    If TouchDown = 1 Then TouchEvent = 1
End Function

'''TOUCH_NONE, TOUCH_SINGLE or TOUCH_DOUBLE. A tap waits TOUCH_DOUBLE_CALLS calls for a second: a second tap is
'''TOUCH_DOUBLE at once; none, TOUCH_SINGLE when the wait ends. Call it every 20 ms.
Function TouchTaps As Byte
    TouchTaps = TOUCH_NONE
    If TouchEvent() = 1 Then
        If TouchTapWait > 0 Then
            TouchTapWait = 0                // the second tap
            TouchTaps = TOUCH_DOUBLE
        Else
            TouchTapWait = TOUCH_DOUBLE_CALLS   // the first: wait for a second
        End If
        Exit Function
    End If
    If TouchTapWait = 0 Then Exit Function
    TouchTapWait--
    If TouchTapWait = 0 Then TouchTaps = TOUCH_SINGLE
End Function
