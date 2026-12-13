# Pointer proof suite

These are the acceptance tests for GCBASIC pointers, written before any compiler change. They replace sd.h as
the first proof (see PLAN_POINTERS.md, "De-risked proving case"). Once the build number is fixed, they move to
`Demonstration_Sources.git\TestSolutions\Change<NNNN>\`. Rename `ENABLE1684` in each file if the feature ships
in a different build.

## How a test reports
Each test includes `PtrCheck.h`, runs numbered checks, and stops in an endless loop at the label
`PtrTestFinished`. An MDB simulator run sets a breakpoint there and reads three variables:

| Variable | Meaning |
|---|---|
| `TestResult` | `0x55` all checks passed, `0xAA` a check failed, `0x00` the program never got there (crash or hang) |
| `FailedCheck` | the number of the first failed check (0 when all passed) |
| `FailCount` | how many checks failed |

The checks read results through ordinary variables and arrays, never through pointers, so they are an
independent oracle.

## Programs

| Program | Proves | sd.h need it stands in for |
|---|---|---|
| `PtrCheckSelfTest.gcb` | the oracle itself (no pointers; compiles today) | none |
| `PtrBasic.gcb` | declare, `@TargetByte`, `*BytePtr` read/write, `5 * *BytePtr`, index form, copy and compare pointers | basic dereference |
| `PtrWalk.gcb` | MemSet / MemCopy / MemCompare with `*DestPtr++ = *SourcePtr++`, `+= StepCount`, `-=`, guard byte | streaming a sector |
| `PtrScalar.gcb` | the bytes of a `Word` / `Long` through `@var`, a `Word Pointer` on a `Long`, a record field copied into a `Long` | FATFileStart / FATFileSize |
| `PtrOffset.gcb` | `@SectorBuffer(10)`, `@SectorBuffer(RecordIndex)`, a `Word Pointer` stepping 2 bytes, a byte view of a Word element | a record at an offset |
| `PtrParam.gcb` | pointer parameters called with an array, an element, a scalar and a pointer; a function; two pointer parameters | `SDReadBytes @FATFileStart, 2` |
| `PtrFifo.gcb` | ring buffer: `HeadPtr` / `TailPtr`, compare, wrap-around, full and empty, 40 put/get cycles | a small reusable buffer; main-loop form of the serial ring buffer showcase |
| `PtrTwoSubs.gcb` | same-named local pointers and same-named pointer parameters in two subs, one calling the other | the global-handler risk |
| `PtrGateOff.gcb` (`#SKIPTEST`) | without `#define ENABLE1684`, the "enable pointers" error | the opt-in gate |

## Semantics the tests assume (to confirm while implementing)
- A bare pointer name in an expression is its address (a Word): it can be copied, compared and passed to a Word parameter.
- `Value = *Ptr++` reads then moves on: the read-side form of decision 0a.
- `Ptr -= StepCount` moves back (PtrWalk checks 9-10; drop them if `-=` is left out).
- `@Name(ElementIndex)` = `@Name + ElementIndex * element size`, for a constant or a variable index.
- An `In` pointer parameter is a copy: moving it in the sub does not move the caller's pointer.
- A Byte pointer may be aimed at a Word element (no pointee type check).
- A Word / Long is stored low byte first in consecutive bytes (PtrScalar). If PtrScalar fails alone on a chip,
  check that chip's variable allocation first.

## Running per chip family
Every program is written for `#chip 18F46K22, 64`. For the other families, replace only the `#chip` line, in
this order:

| Order | Family | `#chip` line | Notes |
|---|---|---|---|
| 1 | PIC18 | `#chip 18F46K22, 64` | |
| 2 | Enhanced 16F | `#chip 16F1829, 32` | |
| 3 | Legacy 16F | `#chip 16F877A, 20` | arrays must be in reach of the 512-byte IRP window |
| 4 | AVR | `#chip mega328p, 16` | if MDB cannot simulate it, compile and read the `.asm` |

## Status (2026-12-10, compiler build 1684, gated by `#define ENABLE1684`)
Run in the MDB simulator with `Tools\run_proof_suite.sh` (compile, break at `PtrTestFinished`, read
`TestResult`, `FailedCheck`, `FailCount`):

| Test | 18F46K22 | 16F1829 | 16F877A | mega328p |
|---|---|---|---|---|
| PtrCheckSelfTest | PASS | PASS | PASS | PASS |
| PtrBasic | PASS | PASS | PASS | PASS |
| PtrWalk | PASS | PASS | PASS | PASS |
| PtrScalar | PASS | PASS | PASS | PASS |
| PtrOffset | PASS | PASS | PASS | PASS |
| PtrParam | PASS | PASS | PASS | PASS |
| PtrFifo | PASS | PASS | PASS | PASS |
| PtrTwoSubs | PASS | PASS | PASS | PASS |
| PtrInterrupt | PASS | PASS | PASS | PASS |

Error tests (`#SKIPTEST`, each must stop with its one message): PtrGateOff, PtrErrBadType, PtrErrBaseline
(12F509), PtrErrIncInCondition, PtrErrAddressOfPointer - all give the expected error.

Programs without pointers: 60 sample programs across the four families give the same `.asm` as build 1683.

PtrInterrupt: a Timer 0 interrupt walks its own pointer while the main program walks another. The interrupt
context save keeps the indirect registers the interrupt uses (FSR0L/FSR0H on PIC18, FSR0 on enhanced 16F, FSR on
legacy 16F - IRP is in STATUS, which is always saved - and SysStringA, the X register, on AVR). Negative control:
with the four FSR0 save/restore instructions replaced by NOPs in the PIC18 hex, the test fails (check 1, 39
mismatched bytes), so the test does detect a missing save.

Side findings:
- Under `#option explicit`, a line the array code could not rewrite also reported
  `Variable SYNERR was not explicitly declared`. Fixed in build 1683 (TestSolutions\Change1683).
- An array used only through `@Name` (never by its own name) was given no RAM. GCASM then failed
  (`Symbol [SFR]lFIFOB0 has not been defined` for FifoBuffer) or, with other names, silently used a wrong
  address. Build 1684 allocates such an array when `@Name` is used in a program with pointers. Without
  pointers the old behaviour is unchanged (still a bug in programs that only use `@Array`).
