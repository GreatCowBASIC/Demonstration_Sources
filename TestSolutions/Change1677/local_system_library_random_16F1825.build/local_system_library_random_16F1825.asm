;Program compiled by GCBASIC (2026.11.18 (Windows 64 bit) : Build 1677) for Microchip MPASM/MPLAB-X Assembler using FreeBASIC 1.07.1/2026-11-18 CRC170
;Need help? 
;  Please donate to help support the operational costs of the project.  Donate via https://gcbasic.com/donate/
;  
;  See the GCBASIC forums at http://sourceforge.net/projects/gcbasic/forums,
;  Check the documentation and Help at http://gcbasic.sourceforge.net/help/,
;or, email us:
;   evanvennn at users dot sourceforge dot net
;********************************************************************************
;   Installation Dir : C:\GCstudio\gcbasic
;   Source file      : D:\GreatCowBASICGits\Demonstration_Sources.git\TestSolutions\Change1677\local_system_library_random_16F1825.gcb
;   Setting file     : C:\GCstudio\gcbasic\use.ini
;   Preserve mode    : 2
;   Assembler        : GCASM
;   Programmer       : 
;   Output file      : D:\GreatCowBASICGits\Demonstration_Sources.git\TestSolutions\Change1677\local_system_library_random_16F1825.build\local_system_library_random_16F1825.asm
;   Float Capability : 1
;********************************************************************************

;Set up the assembler options (Chip type, clock source, other bits and pieces)
 LIST p=16F1825, r=DEC
 TITLE       "D:\GreatCowBASICGits\Demonstration_Sources.git\TestSolutions\Change1677\local_system_library_random_16F1825.gcb"
 SUBTITLE    "11-18-2026 08:52:46"
#include <P16F1825.inc>
 __CONFIG _CONFIG1, _FCMEN_ON & _CLKOUTEN_OFF & _CPD_OFF & _CP_OFF & _MCLRE_OFF & _WDTE_OFF & _FOSC_INTOSC
 __CONFIG _CONFIG2, _LVP_OFF & _PLLEN_OFF & _WRT_OFF

;********************************************************************************

;Set aside memory locations for variables
;  Shared/Access RAM = (SA)
RANDOM                           EQU      32          ; 0x20
RANDOMSEED                       EQU      33          ; 0x21
RANDOMSEED_H                     EQU      34          ; 0x22
RANDOMTEMP                       EQU      35          ; 0x23
RANDOMTEMP_H                     EQU      36          ; 0x24
RANDOMVALUE                      EQU      37          ; 0x25
SYSBYTETEMPX                     EQU     112          ; 0x70 (SA)
SYSREPEATTEMP1                   EQU      38          ; 0x26
SYSTEMP1                         EQU      39          ; 0x27
SYSTEMP1_H                       EQU      40          ; 0x28
SYSTEMP2                         EQU      41          ; 0x29
SYSTEMP2_H                       EQU      42          ; 0x2A
SYSWORDTEMPA                     EQU     117          ; 0x75 (SA)
SYSWORDTEMPA_H                   EQU     118          ; 0x76 (SA)
SYSWORDTEMPB                     EQU     121          ; 0x79 (SA)
SYSWORDTEMPB_H                   EQU     122          ; 0x7A (SA)

;********************************************************************************

;Alias variables
TIMER1 EQU 22
TIMER1_H EQU 23

;********************************************************************************

;Vectors
	ORG	0
	pagesel	BASPROGRAMSTART
	goto	BASPROGRAMSTART
	ORG	4
	retfie

;********************************************************************************

;Program_memory_page: 0
	ORG	5
BASPROGRAMSTART
;Call initialisation routines
	call	INITSYS
	call	INITRANDOM

;Start_of_the_main_program
;Change 1677: a local copy of a system (lowlevel.dat) library is used in place of the system library.
;Expect: Information: ...random.h is used in place of the system library random.h
;Expect: InitRandom loads the fixed seed 1234 (movlw 210 / movlw 4) and Randomize reads TIMER1 (RANDOMIZE_SEED from the local #script).
;Before 1677 both copies were loaded: two #scripts, every Sub twice, and the build failed.
;Dim RandomValue As Byte
;Randomize
	movf	TIMER1,W
	movwf	RANDOMTEMP
	movf	TIMER1_H,W
	movwf	RANDOMTEMP_H
	call	RANDOMIZE
;Do
SysDoLoop_S1
;RandomValue = Random
	call	FN_RANDOM
	movf	RANDOM,W
	movwf	RANDOMVALUE
;Loop
	goto	SysDoLoop_S1
SysDoLoop_E1
BASPROGRAMEND
	sleep
	goto	BASPROGRAMEND

;********************************************************************************

;Source: random.h (37)
INITRANDOM
;Dim RandomSeed As Word
;RandomSeed = RandStart
	movlw	210
	movwf	RANDOMSEED
	movlw	4
	movwf	RANDOMSEED_H
	return

;********************************************************************************

;Source: system.h (211)
INITSYS
;Handle chips with only 2 IRCF bits (IRCF1, IRCF0) like 16F720/721 and its LF siblings
;16F72x has 500kHz INTOSC with 32x PLL option and postscaler (÷1,2,4,8)
;ChipSubFamily 15001 (16F152xx) has OSCCON with NOSC/NDIV bits but no IRCF bits,
;so it must be handled outside the IRCF based type 103 section
;Type 103: Chips without SPLLEN, IRCF3, but must have at least IRCF2 (exclude 2-bit IRCF chips)
;OSCCON type is 105 'Bit(SPLLEN) Or Bit(IRCF3) And NoBit(INTSRC) and ifdef Bit(IRCF3)
;equates to OSCCON = OSCCON AND b'10000111' & OSCCON = OSCCON OR b'11110000'
;= 32Mhz
;Set IRCF3 On
	banksel	OSCCON
	bsf	OSCCON,IRCF3
;Set IRCF2 On
	bsf	OSCCON,IRCF2
;Set IRCF1 On
	bsf	OSCCON,IRCF1
;Set IRCF0 Off
	bcf	OSCCON,IRCF0
;Set SPLLEN On
	bsf	OSCCON,SPLLEN
;_Complete_the_chip_setup_of_BSR_ADCs_ANSEL_and_other_key_setup_registers_or_register_bits
;Ensure all ports are set for digital I/O and, turn off A/D
;SET ADFM OFF
	bcf	ADCON1,ADFM
;Switch off A/D Var(ADCON0)
;SET ADCON0.ADON OFF
	bcf	ADCON0,ADON
;ANSELA = 0
	banksel	ANSELA
	clrf	ANSELA
;ANSELC = 0
	clrf	ANSELC
;Set comparator register bits for many MCUs with register CM2CON0
;C2ON = 0
	banksel	CM2CON0
	bcf	CM2CON0,C2ON
;C1ON = 0
	bcf	CM1CON0,C1ON
;Turn off all ports
;PORTA = 0
	banksel	PORTA
	clrf	PORTA
;PORTC = 0
	clrf	PORTC
;ClearRAM
;Macro Source: system.h (1838)
;No code. User has not included <clearram.h>
	return

;********************************************************************************

;Source: random.h (43)
FN_RANDOM
;Repeat 7
	movlw	7
	movwf	SysRepeatTemp1
SysRepeatLoop1
;Dim RandomTemp As Word
;Dim RandomSeed As Word
;RandomTemp = RandomSeed
	movf	RANDOMSEED,W
	movwf	RANDOMTEMP
	movf	RANDOMSEED_H,W
	movwf	RANDOMTEMP_H
;Rotate RandomTemp Left Simple
	rlf	RANDOMTEMP_H,W
	rlf	RANDOMTEMP,F
	rlf	RANDOMTEMP_H,F
;Taps at 16, 15, 13, 11, And with b'1101 0100 0000 0000' = D800
;Expanded below calculation to reduce complexity of calc
;RandomSeed = RandomTemp XOR (Not (RandomSeed And 1) + 1 And 0xB400)
	movlw	1
	andwf	RANDOMSEED,W
	movwf	SysTemp1
	clrf	SysTemp1_H
	comf	SysTemp1,W
	movwf	SysTemp2
	comf	SysTemp1_H,W
	movwf	SysTemp2_H
	movlw	1
	addwf	SysTemp2,W
	movwf	SysTemp1
	movlw	0
	addwfc	SysTemp2_H,W
	movwf	SysTemp1_H
	clrf	SysTemp2
	movlw	180
	andwf	SysTemp1_H,W
	movwf	SysTemp2_H
	movf	RANDOMTEMP,W
	xorwf	SysTemp2,W
	movwf	RANDOMSEED
	movf	RANDOMTEMP_H,W
	xorwf	SysTemp2_H,W
	movwf	RANDOMSEED_H
;Expanded below calculation to reduce complexity of calc
;RandomSeed = Not (RandomSeed And 1) + 1
;RandomSeed = RandomSeed And 0xB400
;RandomSeed = RandomTemp XOR RandomSeed
;Random = Random Xor RandomSeed_H
	movf	RANDOM,W
	xorwf	RANDOMSEED_H,W
	movwf	RANDOM
;End Repeat
	decfsz	SysRepeatTemp1,F
	goto	SysRepeatLoop1
SysRepeatLoopEnd1
	return

;********************************************************************************

;Source: random.h (65)
RANDOMIZE
;Dim RandomSeed As Word
;RandomSeed += RandomTemp
	movf	RANDOMTEMP,W
	addwf	RANDOMSEED,F
	movf	RANDOMTEMP_H,W
	addwfc	RANDOMSEED_H,F
;If random seed gets set to 0, Random will return nothing but 0
;If RandomSeed = 0 Then RandomSeed = 1
	movf	RANDOMSEED,W
	movwf	SysWORDTempA
	movf	RANDOMSEED_H,W
	movwf	SysWORDTempA_H
	clrf	SysWORDTempB
	clrf	SysWORDTempB_H
	call	SYSCOMPEQUAL16
	btfss	SysByteTempX,0
	goto	ENDIF1
;If RandomSeed = 0 Then RandomSeed = 1
	movlw	1
	movwf	RANDOMSEED
	clrf	RANDOMSEED_H
;If RandomSeed = 0 Then RandomSeed = 1
ENDIF1
	return

;********************************************************************************

;Source: system.h (4437)
SYSCOMPEQUAL16
;dim SysWordTempA as word
;dim SysWordTempB as word
;dim SysByteTempX as byte
;clrf SysByteTempX
	clrf	SYSBYTETEMPX
;Test low, exit if false
;movf SysWordTempA, W
	movf	SYSWORDTEMPA, W
;subwf SysWordTempB, W
	subwf	SYSWORDTEMPB, W
;btfss STATUS, Z
	btfss	STATUS, Z
;return
	return
;Test high, exit if false
;movf SysWordTempA_H, W
	movf	SYSWORDTEMPA_H, W
;subwf SysWordTempB_H, W
	subwf	SYSWORDTEMPB_H, W
;btfss STATUS, Z
	btfss	STATUS, Z
;return
	return
;comf SysByteTempX,F
	comf	SYSBYTETEMPX,F
	return

;********************************************************************************

;Program_memory_page: 1
	ORG	2048
;Program_memory_page: 2
	ORG	4096
;Program_memory_page: 3
	ORG	6144

 END
