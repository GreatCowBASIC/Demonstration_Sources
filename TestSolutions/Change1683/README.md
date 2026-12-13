# Change 1683: no "Variable SYNERR was not explicitly declared" after a syntax error

When an operator has a missing operand (for example `If * InputValue = 3`), the compiler reports
`Missing operand, before *` and puts the placeholder `SynErr` in place of the bad part of the expression so it can
read the rest of the line. With `#option explicit`, build 1682 then also reported
`Variable SYNERR was not explicitly declared` - a second error about a variable the program never used.

Build 1683 does not report the placeholder. The first error is unchanged, and the compile still fails.
A real variable called `SynErr` used without `Dim` is still reported when there is no other error.

## Test programs

| Program | Expected (build 1683) |
|---|---|
| `SynErr_NotReported.gcb` (`#SKIPTEST`) | one error: `Missing operand, before *` (build 1682 also gave the SYNERR error) |
| `SynErr_UserVariableStillReported.gcb` (`#SKIPTEST`) | `Variable SYNERR was not explicitly declared`, as build 1682 |
| `SynErr_DeclaredVariableCompiles.gcb` | compiles, no error or warning; the same asm as build 1682 |
