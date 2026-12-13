# Pointer demonstrations (build 1684)

Two demonstrations for the 18F16Q20 (the GCBASIC demo board). Both need `#define ENABLE1684` (already in the
files) and show their results on a serial terminal: 9600 baud, 8N1, TX on RB7.

| File | What it shows |
|---|---|
| 010_pointers_led_patterns_to_serial_terminal.gcb | Four LED patterns in four arrays, played by ONE routine that is given a pointer. A table of addresses picks the pattern. The switch on RA2 (weak pull-up on) moves to the next pattern. The terminal shows each pattern's address and the LEDs as `*` and `.`. Same file as demo 310 in the demo board folder. |
| 020_pointers_and_strings_to_serial_terminal.gcb | Strings through a Byte Pointer: the length in element 0, `HSerSend *TextPtr++`, one routine for any string, printing part of a string without a copy, changing a string in place, and why `HSerPrint *TextPtr` prints a number. |
| 021_strings_without_pointers_to_serial_terminal.gcb | The same six steps and the same terminal text as 020, done the usual way with string parameters, Len, Mid, Left and UCase - no pointers. Compile both and compare the resources. |

Expected terminal output of 020 (run in the MDB simulator, build 1684):

    Pointers and strings
    1  length of Greeting, read through the pointer: 14
    2  the characters, one by one: hello pointers
    3  PrintText @Greeting: hello pointers
       PrintText @Farewell: goodbye
    4  first 5 characters: hello
       characters 7 to 14: pointers
    5  after UpperInPlace @Greeting: HELLO POINTERS
    6  HSerPrint *TextPtr gives 103, HSerSend *TextPtr gives g
    Done

Resources, 020 against 021 (build 1684, 18F16Q20, from the compiler's summary):

| Demo | RAM | Program memory |
|---|---|---|
| 020 with pointers | 128 bytes | 808 words |
| 021 without pointers, Left/Mid/UCase sized to the longest needed | 144 bytes | 945 words |
| 021 without pointers, default string size (40) | 237 bytes | 945 words |
| Saved by pointers, against the sized 021 | 16 bytes (11%) | 137 words (14%) |

The extra RAM in 021 is the strings that Left, Mid and UCase return; 020 works in place. 021 sizes them with
`Dim Left As String * 5`, `Dim Mid As String * 8` and `Dim UCase As String * 14`, the longest it needs.

See also `..\Pointers_Primer.md` for an introduction to pointers.
