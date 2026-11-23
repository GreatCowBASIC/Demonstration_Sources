'    Version 1.0 (2026-11-09)
'    AVR shim for sd_card.h: the SD card's SPI on an AVR's SPI module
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
'    sd_card.h includes this file on an AVR: do not include it yourself. It holds the only code that touches the
'    SPI on an AVR, through the compiler's hwspi.h (SPIMode, HWSPITransfer), so it works on every AVR hwspi.h
'    knows. sd_card.h's transport routines (SDCSpiStart, SDCSpiFast, SDCSpi) call the routines here.
'
'    Why the routines here have their own names (SDCAvr...), not the transport names: when a library has two Subs
'    of the same name in #ifdef blocks that exclude each other, the compiler uses the FIRST one even when its
'    #ifdef is false, and a file #included in a false #ifdef is still read. A PIC shim, with routines of the same
'    names, would then replace these on an AVR (or these would replace it on a PIC).
'
'    Pins: define them before the #include of sd_card.h (pin names, eg PortB.5). On the ATmega328P (Arduino
'    Uno / Nano) and ATmega168 / 88 / 8:
'      #define SDC_SCK  PortB.5     ' D13, SCK
'      #define SDC_DO   PortB.3     ' D11, MOSI: to the card's DI
'      #define SDC_DI   PortB.4     ' D12, MISO: from the card's DO
'      #define SDC_CS   PortB.2     ' D10: the card's chip select (most SD shields, eg Deek-Robot data logging)
'    SDC_SS: the AVR's SS pin (PortB.2 on the ATmega328P), only when SDC_CS is another pin. In SPI master mode
'    SS must be an output, or held high: as an input that goes low, it turns the SPI module into a slave and the
'    transfers stop. When SDC_SS is defined it is made an output and set high (deselected).
'
'    Clocks (hwspi.h modes; sd_card.h's SDC_SPI_SLOW and SDC_SPI_FAST):
'      SDC_SPI_SLOW  start-up, the card must start at 100 to 400 kHz: MasterSlow is Fosc / 64, 250 kHz at 16 MHz.
'                    Above 25.6 MHz use your own slower setting.
'      SDC_SPI_FAST  data: MasterFast is Fosc / 4 (4 MHz at 16 MHz); MasterUltraFast is Fosc / 2 (8 MHz).
'    SPI mode 0 (CPOL 0, CPHA 0) is set with SPIMode's second parameter: on an AVR, SPIMode with one parameter
'    sets CPHA 1 (mode 1), which an SD card does not take.

'Changes:
'   09/11/2026: First version.
'   10/11/2026: #include <hwspi.h>: the program's #option IncludePath finds the SDCard project's copy (its
'               LGT8F328P receive wait fixed) before the compiler's own lowlevel\hwspi.h.
'   12/11/2026: #include <hwspi.h> removed with the project's copy: the compiler's lowlevel\hwspi.h (loaded by
'               lowlevel.dat) has the LGT8F328P FIFO handling now.

#script
  IF DEF(AVR) THEN
    IF NODEF(SDC_SCK) THEN
      Error "sd_card_avr.h: define SDC_SCK, the SPI clock pin (ATmega328P: #define SDC_SCK PortB.5)"
    END IF
    IF NODEF(SDC_DO) THEN
      Error "sd_card_avr.h: define SDC_DO, MOSI to the card's DI (ATmega328P: #define SDC_DO PortB.3)"
    END IF
    IF NODEF(SDC_DI) THEN
      Error "sd_card_avr.h: define SDC_DI, MISO from the card's DO (ATmega328P: #define SDC_DI PortB.4)"
    END IF
  END IF
#endscript

'''The SPI pins, then the SPI module at the start-up clock, mode 0
'''@hide
Sub SDCAvrSpiStart
  #ifdef SDC_SS
    SDC_SS = 1                             ' master mode needs SS as an output (or high)
    Dir SDC_SS Out
  #endif
  Dir SDC_SCK Out
  Dir SDC_DO Out
  Dir SDC_DI In
  SPIMode SDC_SPI_SLOW, 0                  ' mode 0: CPOL 0, CPHA 0
End Sub

'''The SPI module at the data clock, mode 0
'''@hide
Sub SDCAvrSpiFast
  SPIMode SDC_SPI_FAST, 0
End Sub

'''One SPI transfer: sends SDCAvrOut, returns the byte received
'''@hide
Function SDCAvrSpi(In SDCAvrOut) As Byte
  Dim SDCAvrIn As Byte
  HWSPITransfer SDCAvrOut, SDCAvrIn
  SDCAvrSpi = SDCAvrIn
End Function
