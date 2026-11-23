# Change 1679: GCBASIC's folder variables in #option IncludePath

`#option IncludePath` expands GCBASIC's folder variables in each folder before it is used:

- `%instdir%` - GCBASIC's own folder, the folder of the compiler (for example `C:\GCstudio\gcbasic`);
- `%GCSTUDIO_INSTALL_PATH%` - the folder above it (for example `C:\GCstudio`).

The names can be in capitals or lower case. So a library folder beside the compiler is named without a fixed path,
and the program builds on any install:

```
#option IncludePath "..\AdditionalLibraries;%instdir%\AdditionalLibraries"
```

These are the variables `use.ini` already uses (`ReplaceToolVariables`); they are GCBASIC's own, not Windows
environment variables. A folder not found is reported with the variable replaced.

## Test programs

Compile each with build 1679. The first three use `sd_card.h` from `<compiler folder>\AdditionalLibraries`.

| Program | Expected |
|---|---|
| `IncludePath_InstDir.gcb` | compiles; `"%instdir%\AdditionalLibraries"` finds `sd_card.h` and `sd_card_avr.h` |
| `IncludePath_InstDirCase.gcb` | compiles; `%INSTDIR%` in capitals, after a relative folder (`..\Change1661\lib1`): the same HEX as `IncludePath_InstDir.gcb` |
| `IncludePath_GCStudio.gcb` | compiles; `"%GCSTUDIO_INSTALL_PATH%\gcbasic\AdditionalLibraries"`: the same HEX as `IncludePath_InstDir.gcb` |
| `IncludePath_InstDirMissing.gcb` | the warning `#option IncludePath: folder not found: C:\GCstudio\gcbasic\NoSuchFolder` (the expanded path), and it compiles from `..\Change1661\lib1` |

Build 1678 reads the variable as part of a folder name: the first three stop with
`Cannot find ...\include\sd_card.h (searched: ...\Change1679\%instdir%\AdditionalLibraries; ...)`, and the last
warns about `...\Change1679\%instdir%\NoSuchFolder`.

Also checked (2026-11-22): the Change1661 tests and the SD programs that use `#option IncludePath` build to the same
HEX with build 1678 and build 1679; the 32-bit compiler gives the same HEX as the 64-bit one.
