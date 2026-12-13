# Change 1685 - ProgMem pointers and the program memory read methods

Build 1685 adds pointers that read program memory: `DATA` blocks, where text and tables can be kept without using RAM.
Pointers are still opt-in, with `#define ENABLE1684`.

## What changed

**system.h** - new methods that read program memory through an address held in a variable:

| Method | Does |
|---|---|
| `ProgMemRead( Address )` | Function: the byte at the address |
| `ProgMemReadWord( Address )` | Function: the word at the address, for `DATA ... As Word` |
| `ProgMemSetAddress Address, @DataName` | Macro: set the address to the start of a DATA block, on every chip (AVR labels are word addresses, so it doubles them there) |
| `ProgMemReadNext Address, ByteValue` | Macro: read the byte, then move the address on one byte |
| `ProgMemReadWordNext Address, WordValue` | Macro: read the word, then move the address on one word |
| `ProgMemSkip Address, Count` / `ProgMemSkipWord Address, Count` | Macro: move the address on Count bytes or words |

How each family reads, and the address parameter (an alias of the chip's own address registers where it can be):

| Family | Read | Address |
|---|---|---|
| PIC18 | `TBLRD*` into `TABLAT` | Long, alias of `TBLPTRU:TBLPTRH:TBLPTRL` |
| Enhanced PIC16 (16F1xxx, 16F18xxx) | `FSR0` with bit 15 set, `INDF0` (bytes); `ProgramRead` (words) | Word, alias of `FSR0H:FSR0L` |
| Older PIC16 with `EEADRH` or `PMADRH` | `ProgramRead` | Word |
| AVR | `lpm` through Z; `elpm` and `RAMPZ` on chips over 64 KB | Word alias of Z; Long over 64 KB |
| Reduced-core tinyAVR (family 121) | `Peek` of the flash mapped at 0x4000 | Word |

Chips that cannot read their own program memory (16F84A, 16F628A, baseline PIC) give a compiler error when a method is used.

**Compiler** - `Dim Name As Byte ProgMem Pointer` and `Dim Name As Word ProgMem Pointer`, also as sub parameters:

| You write | Compiles to |
|---|---|
| `Name = @DataName` | the DATA block's address (doubled on AVR) |
| `*Name` | `ProgMemRead( address )` (`ProgMemReadWord` for a Word ProgMem Pointer) |
| `*Name++` | the read, then the address moves on one element |
| `Name(Index)` | the element Index places on, the pointer does not move |
| `Name += Count`, `Name++`, `Name--` | the address moves by whole elements |

One element is one address on PIC16 (each DATA byte or word takes a program word), and one byte or two on PIC18 and AVR.

The compiler checks each ProgMem pointer is used in the right order and the right way. Each misuse gives one error:

| Misuse | Message |
|---|---|
| `Dim Name As Long ProgMem Pointer` | `PointerProgMemBadType` |
| `Name = @RamArray` | `PointerProgMemNotData` |
| `Name = 0x100`, `Name = RamPointer` | `PointerProgMemBadSource` |
| Byte ProgMem Pointer set to a `DATA ... As Word` block | `PointerProgMemTypeMismatch` |
| A ProgMem pointer parameter given anything but `@DataName` or a ProgMem pointer of the same type | `PointerProgMemBadArgument` |
| `*Name = Value`, `*Name++ = Value`, `Name(Index) = Value` | `PointerProgMemReadOnly` |

## Tests

| File | Checks | Expected |
|---|---|---|
| `ProgMemBasic.gcb` | the system.h methods, 13 checks | `TestResult` = 0x55 |
| `PtrProgMem.gcb` | Byte and Word ProgMem Pointers, 9 checks, including a sub parameter | `TestResult` = 0x55 |
| `PtrErrProgMem.gcb` | `#SKIPTEST` - 8 misuses, 8 errors, each on its own line | does not compile |
| `PtrProgMemCompare.gcb` | 6 checks: `@DataName` passed straight to a ProgMem pointer parameter (function and sub), compared with the pointer, and in a calculation - the AVR word/byte address conversion | `TestResult` = 0x55 |
| `PtrErrProgMemArgument.gcb` | `#SKIPTEST` - 5 wrong arguments for a ProgMem pointer parameter, 5 errors | does not compile |
| `Demos\330_progmem_pointers_text_and_tables_to_serial_terminal.gcb` | 18F16Q20 demo board, serial terminal | text, address, sine table, LED pattern |
| `Demos\331_progmem_without_pointers_text_and_tables_to_serial_terminal.gcb` | the same program without pointers (String variables, ReadTable) | 241 bytes RAM against 98 for demo 330 |

Real hardware, 18F16Q20 demo board (12-12-2026): Q20_SerialTerminal 010, 020, 030 and 040, and demos 330 and 331, all work.

Results in the MDB simulator (build 1685 test compiler):

| Chip | ProgMemBasic | PtrProgMem |
|---|---|---|
| 18F46K22 | PASS | PASS |
| 18F16Q20 | PASS | PASS |
| 18F27K42 | PASS | - |
| 16F1829 | PASS | PASS |
| 16F18855 | PASS | PASS |
| 16F877A | PASS | PASS |
| mega328p | PASS | PASS |
| mega2560 | PASS | PASS |
| mega4809 (AVR DX / megaAVR 0) | PASS | PASS |

The build 1684 RAM pointer suite (9 tests) still passes on 18F46K22, 16F1829, 16F877A and mega328p.
The reduced-core tinyAVR path compiles, but could not be run: the simulator does not run the test harness on tiny40.

A DATA block has no length and no end marker: reading past its end reads the next DATA block (an odd-length block
on PIC18 and AVR is padded with one 0 byte, but that is padding, not a terminator). So text in a DATA block ends with
its own 0. A Table is different: ReadTable gives 0 past its end.

**AVR fix (before the build 1685 commit).** On AVR a program label is a word address, but a ProgMem pointer holds a byte
address. `Name = @DataName` already converted it; `@DataName` passed straight to a ProgMem pointer parameter, compared
with a pointer, or used in a calculation with one did not, so it read or matched the wrong place. The compiler now
converts `@DataName` in those places too (at assembly time, as `@DataName+@DataName`), and checks every argument given
to a ProgMem pointer parameter. `PtrProgMemCompare` fails all 6 checks on mega328p with the earlier build and passes
with the fix.
