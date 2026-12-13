# Change 1682: AVRDX ADC voltage-reference constants (`AD_REF_SOURCE`)

The AVRDX ADC library (`include\lowlevel\a-d.h`) gains full `AD_REF_SOURCE` support across all three
AVRDX ADC hardware designs, five new internal-reference constants, and clearer behaviour when a
reference cannot be honoured. Nothing about the classic ATmega/ATtiny or LGT paths changes other than a
new warning for AVRDX-only reference names.

## What changed

**Three AVRDX ADC hardware designs are all handled.** The library selects the design per chip:

| Design | Microcontrollers | Reference hardware |
|---|---|---|
| Type 1 | tinyAVR 0/1-series, megaAVR 0-series | `VREF_CTRLA` reference select + `ADC0_CTRLC` REFSEL |
| Type 2 | AVR DA / DB / DD | `VREF_ADC0REF` |
| Type 3 | tinyAVR 2-series (12-bit ADC) | `ADC0_CTRLC` reference + timebase, 12-bit result scaled to 0..1023 |

**Five new internal-reference constants** (the AVRDX fixed references):

| Constant | Voltage | Microcontrollers |
|---|---|---|
| `AD_REF_055` | 0.55 V | tinyAVR 0/1, megaAVR 0 |
| `AD_REF_110` | 1.1 V  | tinyAVR 0/1, megaAVR 0 |
| `AD_REF_150` | 1.5 V  | tinyAVR 0/1, megaAVR 0 |
| `AD_REF_250` | 2.5 V  | tinyAVR 0/1/2, megaAVR 0, AVR DA/DB/DD |
| `AD_REF_434` | 4.34 V | tinyAVR 0/1, megaAVR 0 |

The existing `AD_REF_1024` / `AD_REF_2048` / `AD_REF_4096` (LGT8F328P, AVR DA/DB/DD, tinyAVR 2-series),
`AD_REF_AVCC`, `AD_REF_AREF` and `AD_REF_256` are unchanged.

**Behaviour fixes:**

- `AD_REF_SOURCE` is compile-time on AVRDX (set once by `#define`), not run-time switchable as it is on
  classic ATmega/ATtiny.
- The AVRDX default reference is **VDD**. On AVR DA/DB/DD this replaces the previous behaviour of leaving
  the 1.024 V reset value of `VREF_ADC0REF` in place.
- `AD_REF_AREF` on a chip that has **no VREFA pin** no longer becomes a stray RAM variable; it now warns
  and uses VDD.
- A reference the selected chip does not provide warns and uses VDD, rather than emitting bad reference
  bits.
- An AVRDX-only reference name used on a **classic AVR** warns and uses VDD.
- 8-bit `ReadAD` and the type-3 12-bit scaling use a shift (`Rotate Right`), not a 16-bit divide, so the
  divide routine is not pulled in.

## Test programs

Compile and assemble each with build 1682. All nine compile **and assemble** (GCASM); the three
`ADC_Warning_*` programs each compile with exactly one expected warning (no `#SKIPTEST` is needed - none
of these are hard errors).

| Program | Expected |
|---|---|
| `ADC_Type1_tiny1614_AD_REF_250.gcb` | Type 1, 2.5 V internal reference. No warnings. |
| `ADC_Type1_mega4809_VDD_default.gcb` | Type 1, default reference (VDD). No warnings. |
| `ADC_Type2_avr128da28_AD_REF_2048.gcb` | Type 2, 2.048 V reference via `VREF_ADC0REF`. No warnings. |
| `ADC_Type2_avr64dd28_VDD_default.gcb` | Type 2, default reference now VDD (not the 1.024 V reset value). No warnings. |
| `ADC_Type3_tiny3226_AD_REF_4096.gcb` | Type 3, 4.096 V reference, 12-bit result scaled to 0..1023. No warnings. |
| `ADC_ReadAD_8bit_tiny3226.gcb` | 8-bit `ReadAD` on AVRDX; result is `ReadAD10 \ 4` by shift, no divide routine. No warnings. |
| `ADC_Warning_AREF_no_VREFA_tiny402.gcb` | `AD_REF_AREF` on a chip with no VREFA pin: one warning, VDD used. |
| `ADC_Warning_ref_not_on_chip_mega4809.gcb` | A reference the chip does not have (2.048 V on a type 1 chip): one warning, VDD used. |
| `ADC_Warning_AVRDX_ref_on_classic_mega328p.gcb` | An AVRDX-only reference name on a classic AVR: one warning, VDD used. |

## GCcode_Support

`install_GCcode_Support.cmd [GC Studio folder] [-WhatIf] [-Force]` (double-click; the folder defaults to
`C:\GCstudio`) adds the new ADC reference constants to GCcode's autocomplete (`IntelliSenseGCB.json`, and
the older `IntelliSense\GCBasic.json`) and to SynWrite's list with the F1 Help link (`gcbasic.acp`):

- the five new entries `AD_REF_055`, `AD_REF_110`, `AD_REF_150`, `AD_REF_250`, `AD_REF_434`;
- the full `AD_REF_*` value-constant list in `gcbasic.acp`, each with its `#define AD_REF_SOURCE ...`
  hint and its Help link;
- the `AD_REF_1024` description is corrected (it wrongly read "AD_REF_256 for ATMegas").

Syntax highlighting (`GCB.tmLanguage.json`) is **not** changed: the ADC reference *value* constants were
never highlighted (only `AD_REF_SOURCE` is), and this change keeps that.

Each file changed is backed up first (`.bak_<date>`). A file that already has the change is left alone;
running it again changes nothing (`-WhatIf` reports only, `-Force` replaces a file of another version
with this folder's copy). The three files in this folder are the edited copies, for reference. Verified
against copies of the files from before the change: the installer's result is byte-identical to these,
and a second run changes nothing.
