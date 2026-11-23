'    Version 1.0 (2026-11-22)
'    PIC shim for sd_card.h: the SD card's SPI on a PIC's MSSP module
'    Copyright (C) 2026 Evan R. Venn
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
'    sd_card.h includes this file on a PIC: do not include it yourself. It holds the only code that touches the
'    SPI on a PIC: it drives an MSSP module directly (the code of the starter kit's sd_card.h version 1.0), so it
'    works with MSSP1 or MSSP2. sd_card.h's transport routines (SDCSpiStart, SDCSpiFast, SDCSpi) call the
'    routines here.
'
'    Why the routines here have their own names (SDCPic...), not the transport names: when a library has two Subs
'    of the same name in #ifdef blocks that exclude each other, the compiler uses the FIRST one even when its
'    #ifdef is false, and a file #included in a false #ifdef is still read. The AVR shim, with routines of the
'    same names, would then replace these on a PIC (or these would replace it on an AVR).
'
'    Settings: define them before the #include of sd_card.h (sd_card.h holds the defaults, MSSP1):
'      SDC_SPI_BUF   SSPBUF  / SSP1BUF  / SSP2BUF
'      SDC_SPI_IF    SSPIF   / SSP1IF   / SSP2IF
'      SDC_SPI_CON1  SSPCON1 / SSP1CON1 / SSP2CON1
'      SDC_SPI_STAT  SSPSTAT / SSP1STAT / SSP2STAT
'      SDC_CS        the chip-select output pin (required), for example LATC.6
'    The program sets the SCK / SDO / SDI pin directions (and the PPS mapping on PPS chips) before SDCInit,
'    because they differ between chips.
'
'    Clocks (SSPxCON1 values; sd_card.h's SDC_SPI_SLOW and SDC_SPI_FAST):
'      SDC_SPI_SLOW  start-up: default 0x22, SPI master Fosc / 64 (750 kHz at 48 MHz, as in version 1.0).
'      SDC_SPI_FAST  data: default 0x20, SPI master Fosc / 4. Both values have SSPEN set and CKP = 0.
'    SPI mode 0 (CKP = 0, CKE = 1: SDCPicSpiStart writes 0x40 to SDC_SPI_STAT).
'
'    Example, the PIC18F Starter Kit 1 (PIC18F46J50: the card on MSSP2, chip select on RC6):
'      #DEFINE SDC_CS        LATC.6
'      #DEFINE SDC_SPI_BUF   SSP2BUF
'      #DEFINE SDC_SPI_IF    SSP2IF
'      #DEFINE SDC_SPI_CON1  SSP2CON1
'      #DEFINE SDC_SPI_STAT  SSP2STAT
'      #include <sd_card.h>

'Changes:
'   22/11/2026: First version, from the starter kit's sd_card.h version 1.0 (20/10/2026).

#script
  IF DEF(PIC) THEN
    IF NOVAR(SSPCON1) THEN
      IF NOVAR(SSP1CON1) THEN
        IF NOVAR(SSP2CON1) THEN
          Error "sd_card_pic.h: this chip has no MSSP module, which sd_card.h uses for the SD card's SPI"
        END IF
      END IF
    END IF
  END IF
#endscript

'''Mode 0 (CKE = 1), then the MSSP at the start-up clock
'''@hide
Sub SDCPicSpiStart
  SDC_SPI_STAT = 0x40
  SDC_SPI_CON1 = SDC_SPI_SLOW
End Sub

'''The MSSP at the data clock
'''@hide
Sub SDCPicSpiFast
  SDC_SPI_CON1 = SDC_SPI_FAST
End Sub

'''One SPI transfer: sends SDCPicOut, returns the byte received
'''@hide
Function SDCPicSpi(In SDCPicOut) As Byte
  SDC_SPI_IF = 0
  SDC_SPI_BUF = SDCPicOut
  Do While SDC_SPI_IF = 0
  Loop
  SDCPicSpi = SDC_SPI_BUF
End Function
