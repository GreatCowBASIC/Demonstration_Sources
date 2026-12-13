# Pointer tests (build 1684) on the 18F16Q20 with a serial terminal

The build 1684 pointer proof suite, made to run on a real 18F16Q20 and print every check on a serial terminal.
Made from `TestSolutions\Change1684\*.gcb` by `make_q20_serial_tests.py` (in the Pointers work folder);
the checks are the same, only the chip, the include and the title line differ.

## Wiring and terminal
- Chip: 18F16Q20 at 64 MHz (internal oscillator).
- TX: RB7 (UART1 through PPS) to the RX of a USB-serial adapter, plus ground.
- Terminal: 9600 baud, 8 data bits, no parity, 1 stop bit.

## What you see
Each program prints its name, one line per check and a result line, then stops in an endless loop:

    ==== PtrBasic ====
    Check  1 PASS  90
    ...
    Check 16 PASS  10
    RESULT: PASS  all 16 checks passed

A failing check prints `Check  N FAIL  actual ... expected ...`, and the result line gives the first failed
check and how many failed.

## The tests
| File | What it tests | Checks |
|---|---|---|
| 010-PtrCheckSelfTest.gcb | The reporting itself, no pointers. Checks 4 and 5 FAIL on purpose (the program says so); the result must still be PASS | 7 |
| 020-PtrBasic.gcb | Declare, `@`, read and write through `*`, `Ptr(Index)` | 16 |
| 030-PtrWalk.gcb | Walk buffers with `*Ptr++`, `+=`, `-=` (MemSet, MemCopy, MemCompare) | 13 |
| 040-PtrScalar.gcb | Pointers to Word, Integer and Long variables | 8 |
| 050-PtrOffset.gcb | Element-scaled moves and `@Array(Index)` for Word and Long | 16 |
| 060-PtrParam.gcb | Pointer parameters of subs and functions | 11 |
| 070-PtrFifo.gcb | Ring buffer with a head and a tail pointer, wrap-around | 14 |
| 080-PtrTwoSubs.gcb | Local pointers with the same name in two subs | 6 |
| 090-PtrInterrupt.gcb | A Timer 0 interrupt walks its own pointer while the main program walks another | 3 |

## Results in the MDB simulator (build 1684, 2026-12-10)
010 to 080: every check PASS, the result PASS (the simulator's UART output was captured as the terminal text).

090-PtrInterrupt passes on a real 18F16Q20 (checked by the user, 2026-12-10).
Terminal output from the chip:

    ==== PtrInterrupt ====
    Check  1 PASS  0
    Check  2 PASS  1
    Check  3 PASS  1
    RESULT: PASS  all 3 checks passed

It cannot be checked in the MDB simulator (MPLAB X v6.35): there, when the Timer 0 interrupt fires, the
simulated 18F16Q20 never reaches the handler at 0x0008 - it lands near 0x000C, the stack grows by one each time,
and the chip resets with STKOVF set. A program with no pointers and only a Timer 0 interrupt does the same in
the simulator, and the config word in the hex has MVECEN = OFF. As the real chip runs 090 correctly, this is a
limitation of the simulator's 18F16Q20 model: test Q20 interrupts on hardware, not in MDB.
