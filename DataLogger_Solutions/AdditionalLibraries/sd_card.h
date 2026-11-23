'    Version 1.2 (2026-11-22)
'    SD card block driver (SPI mode) for the GCBASIC compiler
'    Copyright (C) 2014-2026 Hugh Considine and Evan R. Venn
'    Licence: LGPL 2.1 for everyone, or a commercial licence for products that do not want the LGPL's conditions.
'    Licensor: Evan R. Venn, on behalf of the GCBASIC project.
'    For commercial inquiries and licensing, email: license_management AT anobium.co.uk
'
'    This file is free software; you can redistribute it and/or modify it under the terms of the GNU Lesser General
'    Public License as published by the Free Software Foundation; either version 2.1 of the License, or (at your
'    option) any later version. It is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY;
'    without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU Lesser
'    General Public License for more details.
'
'    A block-level driver: start-up, capacity, and reading and writing 512-byte blocks.
'    It has no file system; use it under a FAT library, or directly (for example to make
'    the card a USB drive, as SDPT_GCB does with usb_msd.h).
'
'    Cards: SD version 1 (SDSC), SD version 2 (SDSC) and SDHC / SDXC (block addressed).
'    MMC cards are not supported.
'
'    Start-up follows the SD Physical Layer specification (SPI mode): at least 74 clocks
'    with CS high at a slow clock, CMD0 (go idle), CMD8 (interface condition: tells v1
'    and v2 cards apart), ACMD41 with the HCS bit for v2 cards (repeated until the card
'    leaves idle, up to 1 s), CMD58 (OCR: the CCS bit marks SDHC/SDXC, which use block
'    numbers instead of byte addresses), CMD16 (512-byte blocks, SDSC only), then CMD9
'    (CSD) for the capacity. After start-up the SPI runs at the fast clock.
'
'    SPI: through a shim, one per chip family, holding the only code that touches the SPI.
'    The SD card code above it is the same on every chip. Three transport routines
'    (SDCSpiStart, SDCSpiFast, SDCSpi, at the end of this file) call the chip family's shim:
'      AVR   sd_card_avr.h, included here: the AVR's SPI module through hwspi.h (SPIMode,
'            HWSPITransfer). Its pins: SDC_SCK, SDC_DO, SDC_DI (and SDC_SS); see that file.
'      PIC   sd_card_pic.h, included here: an MSSP module (MSSP1 or MSSP2) driven directly.
'            Its settings: SDC_SPI_BUF, SDC_SPI_IF, SDC_SPI_CON1, SDC_SPI_STAT; see that file.
'    Define before the #include:
'      SDC_CS        the chip-select output pin (required), for example PortB.2 or LATC.6
'      SDC_SPI_SLOW  the SPI setting for start-up, 100 to 400 kHz:
'                    AVR: a hwspi.h mode (default MasterSlow); PIC: an SSPxCON1 value (default 0x22)
'      SDC_SPI_FAST  the SPI setting for data:
'                    AVR: a hwspi.h mode (default MasterFast); PIC: an SSPxCON1 value (default 0x20)
'    SPI mode 0 is used (CPOL 0, CPHA 0).
'
'    API (a Function is always called with (), to show it is a Function)
'      SDCInit()                        start the card: returns SDC_OK or an SDC_ERR_ code
'      SDCCardType                      SDC_TYPE_NONE / SDC_TYPE_SD1 / SDC_TYPE_SD2 / SDC_TYPE_SDHC
'      SDCBlocks                        capacity in 512-byte blocks (Long)
'      SDCReadBlock(block, buffer())    read a block into a 512-byte array (index 0..511)
'      SDCWriteBlock(block, buffer())   write a block from a 512-byte array
'    Streaming, for moving a block without a 512-byte buffer:
'      SDCReadStart(block)              then 512 x SDCReadByte(), then SDCReadEnd
'      SDCWriteStart(block)             then 512 x SDCWriteByte(value), then SDCWriteEnd()
'    Start / End functions return SDC_OK or an SDC_ERR_ code; SDCError holds the last one.

'Changes:
'   28/09/2026: First version.
'   09/11/2026: The SPI goes through a shim per chip family (SDCSpiStart, SDCSpiFast, SDCSpi call it).
'               The AVR shim is sd_card_avr.h, on hwspi.h; a PIC shim is to follow (a compile error until
'               then). SDC_SPI_SLOW / SDC_SPI_FAST are hwspi.h modes (were SSPxCON1 values), and
'               SDC_SPI_BUF / _IF / _CON1 / _STAT are not used. SDC_CS is checked at compile time.
'               SDCReadByte / SDCWriteByte use SDCSpi. A Function with no parameters is called with (),
'               eg SDCWaitToken(), to show it is a Function.
'   22/11/2026: The PIC shim, sd_card_pic.h: the MSSP code of the starter kit's version 1.0, so one sd_card.h
'               serves the starter kit and the AVR projects. On a PIC, SDC_SPI_BUF / _IF / _CON1 / _STAT
'               choose the MSSP module again, and SDC_SPI_SLOW / SDC_SPI_FAST are SSPxCON1 values (defaults
'               0x22 / 0x20); on an AVR they stay hwspi.h modes. Every Function call is written with ().

' ----- Defaults. SDC_SPI_SLOW / SDC_SPI_FAST mean a different thing per chip family, so their defaults are
' set in the #script below: a #DEFINE inside an #ifdef inside an #IFNDEF is made even when the #ifdef is false.
' PIC: the MSSP module (default MSSP1). Not used on an AVR.
#IFNDEF SDC_SPI_BUF
  #DEFINE SDC_SPI_BUF SSPBUF
#ENDIF
#IFNDEF SDC_SPI_IF
  #DEFINE SDC_SPI_IF SSPIF
#ENDIF
#IFNDEF SDC_SPI_CON1
  #DEFINE SDC_SPI_CON1 SSPCON1
#ENDIF
#IFNDEF SDC_SPI_STAT
  #DEFINE SDC_SPI_STAT SSPSTAT
#ENDIF

' ----- Checks, and the chip family's shim
#script
  IF NODEF(SDC_CS) THEN
    Error "sd_card.h: define SDC_CS, the card's chip-select pin (eg #define SDC_CS PortB.2)"
  END IF
  IF NODEF(SDC_SPI_SLOW) THEN
    IF DEF(PIC) THEN
      SDC_SPI_SLOW = 0x22                 ' SSPxCON1: SPI master, Fosc / 64
    END IF
    IF DEF(AVR) THEN
      SDC_SPI_SLOW = MasterSlow           ' hwspi.h mode
    END IF
  END IF
  IF NODEF(SDC_SPI_FAST) THEN
    IF DEF(PIC) THEN
      SDC_SPI_FAST = 0x20                 ' SSPxCON1: SPI master, Fosc / 4
    END IF
    IF DEF(AVR) THEN
      SDC_SPI_FAST = MasterFast           ' hwspi.h mode
    END IF
  END IF
#endscript

#ifdef AVR
  #include <sd_card_avr.h>
#endif
#ifdef PIC
  #include <sd_card_pic.h>
#endif

' ----- Results
#DEFINE SDC_OK             0
#DEFINE SDC_ERR_NO_CARD    1      ' no answer to CMD0
#DEFINE SDC_ERR_VOLTAGE    2      ' CMD8 echo wrong: card does not accept 2.7-3.6 V
#DEFINE SDC_ERR_INIT       3      ' ACMD41 did not finish within 1 s
#DEFINE SDC_ERR_OCR        4      ' CMD58 failed
#DEFINE SDC_ERR_CSD        5      ' CMD9 failed or CSD version unknown
#DEFINE SDC_ERR_CMD        6      ' read / write command rejected
#DEFINE SDC_ERR_TIMEOUT    7      ' no data token, or the card stayed busy
#DEFINE SDC_ERR_WRITE      8      ' data response was not "accepted"
#DEFINE SDC_ERR_NOT_READY  9      ' SDCInit has not succeeded

' ----- Card types
#DEFINE SDC_TYPE_NONE 0
#DEFINE SDC_TYPE_SD1  1
#DEFINE SDC_TYPE_SD2  2
#DEFINE SDC_TYPE_SDHC 3

' ----- Variables
Dim SDCCardType, SDCError, SDCR1 As Byte
Dim SDCBlocks As Long
Dim SDCAddress As Long
Dim SDCCSD(16) As Byte
Dim SDCWait As Word
Dim SDCCount As Word

'''Start the card. Returns SDC_OK, or an SDC_ERR_ code; sets SDCCardType and SDCBlocks.
Function SDCInit As Byte
  Dim SDCTry, SDCByte As Byte
  Dim SDCCSize As Long
  Dim SDCShift As Byte

  SDCCardType = SDC_TYPE_NONE
  SDCBlocks = 0
  Dir SDC_CS Out
  SDC_CS = 1

  ' The SPI pins, the slow clock, mode 0
  SDCSpiStart

  ' At least 74 clocks with CS high
  Repeat 10
    SDCByte = SDCSpi(0xFF)
  End Repeat

  ' CMD0: go idle (SPI mode). R1 = 0x01 when idle.
  SDCR1 = 0
  For SDCTry = 1 To 10
    SDCR1 = SDCCommand(0, 0)
    If SDCR1 = 0x01 Then Exit For
    SDCDeselect
    Wait 1 ms
  Next
  If SDCR1 <> 0x01 Then
    SDCDeselect
    SDCError = SDC_ERR_NO_CARD
    SDCInit = SDCError
    Exit Function
  End If

  ' CMD8: interface condition, 2.7-3.6 V, check pattern 0xAA. v1 cards reject it (illegal command).
  SDCR1 = SDCCommand(8, 0x000001AA)
  If SDCR1 = 0x01 Then
    ' v2 card: 4-byte R7, the last two bytes echo 0x01 0xAA
    SDCByte = SDCSpi(0xFF)
    SDCByte = SDCSpi(0xFF)
    SDCTry = SDCSpi(0xFF)
    SDCByte = SDCSpi(0xFF)
    If (SDCTry And 0x0F) <> 0x01 Or SDCByte <> 0xAA Then
      SDCDeselect
      SDCError = SDC_ERR_VOLTAGE
      SDCInit = SDCError
      Exit Function
    End If
    SDCCardType = SDC_TYPE_SD2
  Else
    SDCCardType = SDC_TYPE_SD1
  End If
  SDCDeselect

  ' ACMD41 until the card leaves idle (R1 = 0), up to 1 s. HCS set for v2 cards.
  SDCWait = 0
  Do
    SDCR1 = SDCCommand(55, 0)
    SDCDeselect
    If SDCCardType = SDC_TYPE_SD2 Then
      SDCR1 = SDCCommand(41, 0x40000000)
    Else
      SDCR1 = SDCCommand(41, 0)
    End If
    SDCDeselect
    If SDCR1 = 0 Then Exit Do
    Wait 1 ms
    SDCWait++
    If SDCWait > 1000 Then
      SDCCardType = SDC_TYPE_NONE
      SDCError = SDC_ERR_INIT
      SDCInit = SDCError
      Exit Function
    End If
  Loop

  ' v2: CMD58 reads the OCR. CCS (OCR bit 30) set = SDHC / SDXC.
  If SDCCardType = SDC_TYPE_SD2 Then
    SDCR1 = SDCCommand(58, 0)
    If SDCR1 <> 0 Then
      SDCDeselect
      SDCCardType = SDC_TYPE_NONE
      SDCError = SDC_ERR_OCR
      SDCInit = SDCError
      Exit Function
    End If
    SDCByte = SDCSpi(0xFF)
    If SDCByte.6 = 1 Then SDCCardType = SDC_TYPE_SDHC
    Repeat 3
      SDCByte = SDCSpi(0xFF)
    End Repeat
    SDCDeselect
  End If

  ' SDSC: 512-byte blocks (SDHC is always 512)
  If SDCCardType <> SDC_TYPE_SDHC Then
    SDCR1 = SDCCommand(16, 512)
    SDCDeselect
  End If

  ' CMD9: the CSD register, for the capacity
  SDCR1 = SDCCommand(9, 0)
  If SDCR1 = 0 Then
    If SDCWaitToken() = 0xFE Then
      For SDCTry = 0 To 15
        SDCCSD(SDCTry) = SDCSpi(0xFF)
      Next
      SDCByte = SDCSpi(0xFF)             ' CRC
      SDCByte = SDCSpi(0xFF)
    Else
      SDCR1 = 0xFF
    End If
  End If
  SDCDeselect
  If SDCR1 <> 0 Then
    SDCCardType = SDC_TYPE_NONE
    SDCError = SDC_ERR_CSD
    SDCInit = SDCError
    Exit Function
  End If

  ' CSD_STRUCTURE (bits 7..6 of byte 0), taken into a variable first: Select Case on the
  ' expression SDCCSD(0) And 0xC0 did not compile correctly (the test was a constant)
  SDCByte = SDCCSD(0) And 0xC0
  Select Case SDCByte
    Case 0x40
      ' CSD version 2: capacity = (C_SIZE + 1) x 512 KB = (C_SIZE + 1) x 1024 blocks
      SDCCSize = SDCCSD(7) And 0x3F
      SDCCSize = SDCCSize * 256 + SDCCSD(8)
      SDCCSize = SDCCSize * 256 + SDCCSD(9)
      SDCBlocks = (SDCCSize + 1) * 1024
    Case 0x00
      ' CSD version 1: blocks = (C_SIZE + 1) x 2^(C_SIZE_MULT + 2) x 2^READ_BL_LEN / 512
      SDCCSize = SDCCSD(6) And 0x03
      SDCCSize = SDCCSize * 256 + SDCCSD(7)
      SDCCSize = SDCCSize * 4 + (SDCCSD(8) / 64)
      SDCShift = (SDCCSD(9) And 0x03) * 2 + (SDCCSD(10) / 128)      ' C_SIZE_MULT
      SDCShift = SDCShift + 2 + (SDCCSD(5) And 0x0F)                 ' + 2 + READ_BL_LEN
      SDCBlocks = SDCCSize + 1
      Repeat SDCShift - 9
        SDCBlocks = SDCBlocks * 2
      End Repeat
    Case Else
      SDCCardType = SDC_TYPE_NONE
      SDCError = SDC_ERR_CSD
      SDCInit = SDCError
      Exit Function
  End Select

  ' Data transfers at the fast clock
  SDCSpiFast
  SDCError = SDC_OK
  SDCInit = SDC_OK
End Function

'''Start reading a block: then call SDCReadByte 512 times, then SDCReadEnd.
Function SDCReadStart(In SDCBlock As Long) As Byte
  If SDCCardType = SDC_TYPE_NONE Then
    SDCError = SDC_ERR_NOT_READY
    SDCReadStart = SDCError
    Exit Function
  End If
  SDCSetAddress(SDCBlock)
  SDCR1 = SDCCommand(17, SDCAddress)
  If SDCR1 <> 0 Then
    SDCDeselect
    SDCError = SDC_ERR_CMD
    SDCReadStart = SDCError
    Exit Function
  End If
  If SDCWaitToken() <> 0xFE Then
    SDCDeselect
    SDCError = SDC_ERR_TIMEOUT
    SDCReadStart = SDCError
    Exit Function
  End If
  SDCError = SDC_OK
  SDCReadStart = SDC_OK
End Function

'''One byte of the block being read
Function SDCReadByte As Byte
  SDCReadByte = SDCSpi(0xFF)
End Function

'''Finish a block read: the 2 CRC bytes, then deselect
Sub SDCReadEnd
  Dim SDCDummy As Byte
  SDCDummy = SDCSpi(0xFF)
  SDCDummy = SDCSpi(0xFF)
  SDCDeselect
End Sub

'''Start writing a block: then call SDCWriteByte 512 times, then SDCWriteEnd.
Function SDCWriteStart(In SDCBlock As Long) As Byte
  Dim SDCDummy As Byte
  If SDCCardType = SDC_TYPE_NONE Then
    SDCError = SDC_ERR_NOT_READY
    SDCWriteStart = SDCError
    Exit Function
  End If
  SDCSetAddress(SDCBlock)
  SDCR1 = SDCCommand(24, SDCAddress)
  If SDCR1 <> 0 Then
    SDCDeselect
    SDCError = SDC_ERR_CMD
    SDCWriteStart = SDCError
    Exit Function
  End If
  SDCDummy = SDCSpi(0xFF)                ' one byte gap, then the start token
  SDCDummy = SDCSpi(0xFE)
  SDCError = SDC_OK
  SDCWriteStart = SDC_OK
End Function

'''One byte of the block being written
Sub SDCWriteByte(In SDCValue)
  SDCValue = SDCSpi(SDCValue)
End Sub

'''Finish a block write: dummy CRC, check the data response, wait while the card is busy
Function SDCWriteEnd As Byte
  Dim SDCResponse As Byte
  SDCResponse = SDCSpi(0xFF)             ' CRC (not checked in SPI mode)
  SDCResponse = SDCSpi(0xFF)
  SDCResponse = SDCSpi(0xFF) And 0x1F
  If SDCResponse <> 0x05 Then
    SDCDeselect
    SDCError = SDC_ERR_WRITE
    SDCWriteEnd = SDCError
    Exit Function
  End If
  ' Busy: the card holds DO low while it programs the block (up to 250 ms for SDHC)
  SDCWait = 0
  Do While SDCSpi(0xFF) = 0
    Wait 10 us
    SDCWait++
    If SDCWait > 50000 Then
      SDCDeselect
      SDCError = SDC_ERR_TIMEOUT
      SDCWriteEnd = SDCError
      Exit Function
    End If
  Loop
  SDCDeselect
  SDCError = SDC_OK
  SDCWriteEnd = SDC_OK
End Function

'''Read a whole block into a 512-byte array (index 0..511)
Function SDCReadBlock(In SDCBlock As Long, SDCBuffer()) As Byte
  SDCReadBlock = SDCReadStart(SDCBlock)
  If SDCReadBlock <> SDC_OK Then Exit Function
  For SDCCount = 0 To 511
    SDCBuffer(SDCCount) = SDCReadByte()
  Next
  SDCReadEnd
End Function

'''Write a whole block from a 512-byte array (index 0..511)
Function SDCWriteBlock(In SDCBlock As Long, SDCBuffer()) As Byte
  SDCWriteBlock = SDCWriteStart(SDCBlock)
  If SDCWriteBlock <> SDC_OK Then Exit Function
  For SDCCount = 0 To 511
    SDCWriteByte(SDCBuffer(SDCCount))
  Next
  SDCWriteBlock = SDCWriteEnd()
End Function

' ----- Internal

'''SDHC / SDXC take block numbers; SDSC takes byte addresses
'''@hide
Sub SDCSetAddress(In SDCBlockNo As Long)
  If SDCCardType = SDC_TYPE_SDHC Then
    SDCAddress = SDCBlockNo
  Else
    SDCAddress = SDCBlockNo * 512
  End If
End Sub

' ----- Transport: the only routines that touch the SPI. Each calls the chip family's shim.
' One routine with an #ifdef per family inside it, not one routine per family: when a library has
' two Subs of the same name in #ifdef blocks that exclude each other, the compiler uses the FIRST
' one even when its #ifdef is false.

'''The SPI pins, then the SPI at the start-up clock (SDC_SPI_SLOW), mode 0
'''@hide
Sub SDCSpiStart
  #ifdef AVR
    SDCAvrSpiStart
  #endif
  #ifdef PIC
    SDCPicSpiStart
  #endif
End Sub

'''The SPI at the data clock (SDC_SPI_FAST)
'''@hide
Sub SDCSpiFast
  #ifdef AVR
    SDCAvrSpiFast
  #endif
  #ifdef PIC
    SDCPicSpiFast
  #endif
End Sub

'''One SPI transfer: sends SDCOut, returns the byte received
'''@hide
Function SDCSpi(In SDCOut) As Byte
  #ifdef AVR
    SDCSpi = SDCAvrSpi(SDCOut)
  #endif
  #ifdef PIC
    SDCSpi = SDCPicSpi(SDCOut)
  #endif
End Function

'''Select the card and send a command; returns R1 (0xFF if the card did not answer).
'''The card stays selected: the caller reads any further response bytes, then SDCDeselect.
'''@hide
Function SDCCommand(In SDCCmd, In SDCArg As Long) As Byte
  Dim SDCTries, SDCDummy As Byte
  SDC_CS = 0
  SDCDummy = SDCSpi(0xFF)
  SDCDummy = SDCSpi(0x40 Or SDCCmd)
  SDCDummy = SDCSpi(SDCArg_E)
  SDCDummy = SDCSpi(SDCArg_U)
  SDCDummy = SDCSpi(SDCArg_H)
  SDCDummy = SDCSpi([Byte]SDCArg)
  ' CRC: only checked for CMD0 and CMD8 in SPI mode
  Select Case SDCCmd
    Case 0: SDCDummy = SDCSpi(0x95)
    Case 8: SDCDummy = SDCSpi(0x87)
    Case Else: SDCDummy = SDCSpi(0x01)
  End Select
  ' R1 arrives within 8 bytes; bit 7 clear marks it
  SDCCommand = 0xFF
  For SDCTries = 1 To 10
    SDCDummy = SDCSpi(0xFF)
    If SDCDummy.7 = 0 Then
      SDCCommand = SDCDummy
      Exit Function
    End If
  Next
End Function

'''Wait up to about 200 ms for a data token; returns it (0xFE = start of data), or 0xFF
'''@hide
Function SDCWaitToken As Byte
  SDCWait = 0
  Do
    SDCWaitToken = SDCSpi(0xFF)
    If SDCWaitToken <> 0xFF Then Exit Function
    Wait 10 us
    SDCWait++
  Loop While SDCWait < 20000
End Function

'''Deselect the card, with one clock byte so it releases DO
'''@hide
Sub SDCDeselect
  Dim SDCDummy As Byte
  SDC_CS = 1
  SDCDummy = SDCSpi(0xFF)
End Sub
