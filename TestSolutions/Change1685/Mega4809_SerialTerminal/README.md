# Change 1685 - ProgMem pointer tests for the mega4809 Curiosity Nano, with a serial terminal

The same tests as `..\Q20_SerialTerminal`, for an AVR: on AVR a program label is a word address and a ProgMem
pointer holds a byte address, so these show the compiler's address conversion on real AVR hardware.
Output is on USART3, the Nano's own USB virtual COM port (9600 8N1) - no adapter needed.

| File | Checks | Expected |
|---|---|---|
| `010-ProgMemBasic.gcb` | 13 - the system.h ProgMem methods | every check PASS, `RESULT: PASS  all 13 checks passed` |
| `020-PtrProgMem.gcb` | 9 - Byte and Word ProgMem Pointers | every check PASS, `RESULT: PASS  all 9 checks passed` |
| `040-PtrProgMemCompare.gcb` | 6 - `@DataName` passed to a ProgMem pointer parameter, compared, and in a calculation | every check PASS, `RESULT: PASS  all 6 checks passed` |

There is no 030: the Q20's 030 uses PFMRead, which is PIC18 only. All three compile with build 1685; the same
checks pass in the MDB simulator on the mega4809 (ProofSuite runs).
