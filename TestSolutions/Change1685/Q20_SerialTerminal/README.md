# Change 1685 - ProgMem pointer tests for the 18F16Q20, with a serial terminal

The same tests as `..\ProgMemBasic.gcb` and `..\PtrProgMem.gcb`, set up as in `Change1684\Q20_SerialTerminal`:
each check prints a line on the serial terminal (9600 8N1, TX on RB7), then a RESULT line.

| File | Checks | Expected |
|---|---|---|
| `010-ProgMemBasic.gcb` | 13 - the system.h ProgMem methods | every check PASS, `RESULT: PASS  all 13 checks passed` |
| `020-PtrProgMem.gcb` | 9 - Byte and Word ProgMem Pointers | every check PASS, `RESULT: PASS  all 9 checks passed` |
| `030-ProgMemWithoutPointers.gcb` | the same 9 checks without pointers: a Long address, `PFMRead`/`PFMReadWord`, the program moves the address itself | the same output as 020 |
| `040-PtrProgMemCompare.gcb` | 6 - `@DataName` passed straight to a ProgMem pointer parameter, compared with a pointer, and in a calculation | every check PASS, `RESULT: PASS  all 6 checks passed` |

All four pass in the MDB simulator with build 1685, and on real hardware (18F16Q20 demo board, 12-12-2026). `PtrCheckSerial.h` is the same as in Change1684.
Made by `Tools\make_q20_serial_tests.py <ProofSuite> <output> ProgMemBasic,PtrProgMem`.

020 and 030 print the same lines. The compiler summary (build 1685):

| Test | RAM | Program memory |
|---|---|---|
| 020 with ProgMem pointers | 122 bytes | 1250 words |
| 030 without pointers | 120 bytes | 1248 words |

The cost is the same. What a ProgMem pointer adds is the checking and the portability: in 030 nothing stops the
address being set from a RAM array or a number, a word block being read as bytes, or a write, and the steps
(+1 for a byte, +2 for a word) are right only on PIC18 - on PIC16 a word is +1 and on AVR the address must be
doubled. `PFMRead` is PIC18 only; a ProgMem pointer works on PIC16 and AVR too.
