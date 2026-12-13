# Pointers in GCBASIC - a primer (builds 1684 and 1685)

## What a pointer is

A pointer is a variable that holds the **address** of another variable, rather than a value of its own. Through
the pointer a program can read and write the variable it points at, and move the pointer on to the next
element of an array - without knowing, when the code is written, which array or variable it will be.

In GCBASIC a pointer is a Word (the RAM address), declared with the type of the value it points at:

```
#define ENABLE1684                  ' pointers are opt-in in build 1684

Dim Buffer(16) As Byte
Dim BufferPtr As Byte Pointer       ' Byte, Word, Integer or Long Pointer

BufferPtr = @Buffer(1)              ' point at element 1 of Buffer
*BufferPtr = 42                     ' Buffer(1) = 42
```

## Why use them

* **One routine, many buffers.** A sub that takes a pointer can fill, copy, checksum or print *any* buffer it
  is given, instead of one copy of the code per array. This is the main gain: a ring buffer routine that serves
  UART1 and UART2, a display routine that draws from any line buffer, a checksum over any block.
* **Walking data.** `*Ptr++` reads or writes one element and moves on, which is the natural way to stream bytes
  in and out of a buffer (a serial packet, a sector read from a card, a block for a display).
* **Many places into one buffer.** A ring buffer keeps a head pointer and a tail pointer into the same array;
  comparing them tells you whether it is empty or full.
* **Data of a different shape.** A Byte pointer at a Long variable reads its four bytes one at a time - useful
  to send a value byte by byte or to build one from received bytes.

If the code only ever works on one fixed array, an ordinary array index (`Buffer(Index)`) is simpler and just as
fast. Use a pointer when the *array itself* has to be a parameter, or when walking is clearer than indexing.

## Usage

| Write | Means |
|---|---|
| `Dim Name As Byte Pointer` | A pointer to Byte values (also `Word`, `Integer`, `Long Pointer`) |
| `Name = @Array` | Point at element 0 of `Array` |
| `Name = @Array(Index)` | Point at element `Index` of `Array` |
| `Name = @Variable` | Point at a variable |
| `Name = OtherPtr` | Copy a pointer |
| `Value = *Name` | Read the value it points at |
| `*Name = Value` | Write the value it points at |
| `Value = *Name++` | Read, then move on one element |
| `*Name++ = Value` | Write, then move on one element |
| `Name += Count`, `Name -= Count` | Move on or back `Count` elements |
| `Name++`, `Name--` | Move on or back one element |
| `Value = Name(Index)` | Element `Index` counted from where it points (`Name(0)` is `*Name`) |
| `Name(Index) = Value` | Write element `Index` from where it points |
| `If Name = @Array + 8 Then` | Compare addresses (a bare pointer name is its address, a Word) |
| `Sub Fill(In Target As Byte Pointer, ...)` | A pointer parameter: pass `@Array`, `@Array(Index)` or a pointer |

**Moves count elements, not bytes.** For a `Word Pointer`, `Ptr += 1` and `*Ptr++` add 2 to the address; for a
`Long Pointer`, 4. `@WordArray(3)` is also counted in elements.

### Example: one routine for any buffer

```
#chip 18F16Q20, 64
#option explicit
#define ENABLE1684

Dim RxBuffer(32) As Byte
Dim TxBuffer(32) As Byte
Dim Total As Word

FillBytes(@RxBuffer(1), 32, 0)          ' clear one buffer
FillBytes(@TxBuffer(1), 32, 0x20)       ' fill another with spaces
Total = SumBytes(@RxBuffer(1), 32)

Sub FillBytes(In Target As Byte Pointer, In Count As Byte, In FillValue As Byte)
    Repeat Count
        *Target++ = FillValue
    End Repeat
End Sub

Function SumBytes(In Source As Byte Pointer, In Count As Byte) As Word
    SumBytes = 0
    Repeat Count
        SumBytes = SumBytes + *Source++
    End Repeat
End Function
```

### Example: a ring buffer with two pointers

```
#define RING_SIZE 8
Dim RingBuffer(RING_SIZE) As Byte
Dim HeadPtr As Byte Pointer             ' next place to write
Dim TailPtr As Byte Pointer             ' next place to read

HeadPtr = @RingBuffer
TailPtr = @RingBuffer

Sub RingPut(In NewValue As Byte)
    *HeadPtr++ = NewValue
    If HeadPtr = @RingBuffer + RING_SIZE Then HeadPtr = @RingBuffer   ' wrap
End Sub
```

(See `PtrFifo.gcb` for the full version with an item count and the checks.)

## Gotchas

1. **Turn them on.** Without `#define ENABLE1684` a pointer declaration gives
   `... is a pointer: pointers are not enabled`. Programs without pointers compile exactly as before.

2. **`Ptr` versus `*Ptr`.** The bare name is the *address*; the star is the *value*. `Total = Total + Ptr` adds
   an address, which compiles but is almost never what was meant. Read it aloud: "star pointer" is the value.

3. **No range check.** A pointer moved past the end of an array reads and writes whatever is next in RAM -
   other variables, quietly. Stop or wrap at the end address: `If Ptr = @Buffer + Length Then ...`.

4. **Element 0 and element 1.** `@Buffer` is the address of element 0. GCBASIC arrays normally start at
   element 1 (element 0 is reserved, and holds the item count after `Buffer = 1, 2, 3`). Use `@Buffer(1)` to
   start at the first normal element, and remember `Dim Buffer(16)` has elements 0 to 16.

5. **`*Ptr++` in a condition is an error.** The move is placed after the line, so in an `If`, `Do While`,
   `Select Case` and so on it would happen inside the block. Read into a variable first:
   `ReadValue = *Ptr++` then `If ReadValue = 13 Then`.

6. **One `*Ptr++` per pointer per line.** `*Dest++ = *Source++` is fine (two different pointers). Do not use
   the same pointer twice with `++` in one line; write two lines.

7. **Interrupts.** The interrupt context save keeps the indirect registers a pointer uses (FSR0/FSR on PIC,
   X on AVR), so the main program and an interrupt routine can both use pointers. But the pointer *variable* is
   ordinary data: if the interrupt and the main program change the same pointer, the main program can be
   interrupted half way through changing its two bytes. Give the interrupt its own pointer, or use
   `IntOff` / `IntOn` around the main program's change. With `#option NoContextSave` nothing is saved for you.

8. **Types.** Byte, Word, Integer and Long only. No String, Single or Bit pointers, and no pointer to a pointer
   (`@Ptr` is an error - `Ptr` already is the address).
   For a string, use a Byte Pointer: element 0 is the length, then the characters (see `Demos\020...`).

9. **Chips.** Not on 12-bit (baseline) PIC chips such as the 10F/12F5xx. All other PIC (16F, 16F1, 18F) and AVR.

10. **RAM or program memory.** A `Byte Pointer` addresses RAM. To read a `DATA` block in program memory, use a
    `Byte ProgMem Pointer` (build 1685) - see below. `Table` blocks are still read with `ReadTable`.

11. **A DATA block has no end marker.** Reading past its end reads the next DATA block. End text with a 0 (or
    another marker) yourself. A `Table` is different: `ReadTable` gives 0 past its end.

## ProgMem pointers (build 1685)

A ProgMem pointer reads a `DATA` block in program memory - text and tables that never change, kept out of RAM.

```
Dim TextPtr As Byte ProgMem Pointer          ' or Word ProgMem Pointer, for DATA ... As Word

TextPtr = @TitleText                         ' point at a DATA block
CharValue = *TextPtr++                       ' read, then move on one value
CharValue = TextPtr(9)                       ' the 10th value, the pointer does not move
Sub PrintText ( In MessagePtr As Byte ProgMem Pointer )   ' a parameter: pass TextPtr or @TitleText

DATA TitleText As Byte
    "ProgMem pointers"
    0                                        ' the end marker - a DATA block has none of its own
End DATA
```

**Why.** Text in a `String` variable takes its size plus one byte of RAM all the time. Demo 330 (18F16Q20 board)
prints its text through ProgMem pointers in 98 bytes of RAM; demo 331, the same program with `String` variables and
`ReadTable`, needs 241.

**What the compiler does for you.**

* `*Name` becomes a call to the system.h method `ProgMemRead` (`ProgMemReadWord` for a Word ProgMem Pointer).
* Moves follow each chip's DATA layout: on PIC18 and AVR a byte is one address and a word two; on PIC16 each byte
  or word takes one program word.
* On AVR a program label is a word address and the pointer holds a byte address. `@DataName` is converted wherever
  it meets a ProgMem pointer - assigned, passed, compared, or in a calculation - so the same code runs on every chip.
* The address is a Long on PIC18 and on AVR chips over 64 KB, a Word elsewhere.

**What it checks.** Each misuse is one error, at its own line:

| Misuse | Error |
|---|---|
| Set from anything but `@DataName` or a ProgMem pointer of the same type | `PointerProgMemNotData` / `PointerProgMemBadSource` |
| A ProgMem pointer parameter given anything else | `PointerProgMemBadArgument` |
| A Byte ProgMem Pointer and a `DATA ... As Word` block (or the other way round) | `PointerProgMemTypeMismatch` |
| `*Name = Value`, `*Name++ = Value`, `Name(Index) = Value` - program memory is read-only | `PointerProgMemReadOnly` |
| `Long ProgMem Pointer` | `PointerProgMemBadType` |

**Without a pointer.** The same system.h methods can be used with an address in an ordinary variable:
`ProgMemSetAddress Address, @DataName`, `ProgMemRead( Address )`, `ProgMemReadWord( Address )`,
`ProgMemReadNext Address, Value`, `ProgMemReadWordNext Address, Value`, `ProgMemSkip` and `ProgMemSkipWord`.
Nothing checks this use, so set the address with `ProgMemSetAddress`, which does the AVR conversion.

**Chips.** PIC18, PIC16 that can read their own program memory (16F1xxx, 16F18xxx, and older chips with `EEADRH`
or `PMADRH`), and AVR including the mega4809 and chips over 64 KB. Chips that cannot read their program memory
(16F84A, 16F628A, baseline PIC) give a compiler error when a ProgMem method is used.

The ProgMem tests and demos are in `TestSolutions\Change1685`.

## The tests in this folder

* `PtrCheckSelfTest` ... `PtrInterrupt` - the proof suite. Each ends with `TestResult` = 0x55 (pass) or 0xAA
  (fail); run in the MDB simulator on 18F46K22, 16F1829, 16F877A and mega328p, all passing.
* `PtrErr*`, `PtrGateOff` - `#SKIPTEST`: each must stop with its one error message.
* `Q20_SerialTerminal\` - the same tests for an 18F16Q20 that print every check on a serial terminal
  (9600 8N1, TX on RB7), numbered 010 to 090.
* `Demos\` - two demonstrations to show people: LED patterns played through a pointer (010), and pointers
  with strings and the HSer commands (020).
