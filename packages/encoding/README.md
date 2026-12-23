# encoding 1.0.0

Numeric base conversion for the
[Mozhi](https://github.com/crossberry-in/mozhi)
**3.12.0 native scalar profile** (MZX 2.0 packages).

Part of [mz-lib](https://github.com/crossberry-in/mz-lib), the official
package library for the Mozhi `mz` 3.12.0 toolchain.

## Install

```sh
# from a registry release
mzpm install encoding

# or build straight from source with the 3.12.0 toolchain
mz build src/encoding.mz --format mzx --mode portable -o encoding.mzx
mz verify encoding.mzx
mz run encoding.mzx
```

## Conventions

Every function is prefixed `enc_`, takes Numbers and returns a Number.
Bases range over **2..36**; digit values run `0-9` then `a-z`
(`10..35`), matching the alphanumeric char-code helpers
(`enc_digit_value` / `enc_digit_code`).

Because the scalar profile has no strings or arrays, a base-`b`
representation is **packed** into one Number: each digit occupies
one decimal slot for bases ≤ 10 (binary `1011` packs to `1011`) or
two decimal slots for larger bases (hex `FF`, digits 15/15, packs
to `1515`). Leading zero digits are not preserved (`0x0A` and
`0xA` pack identically).

Negative values pack their magnitude with a leading sign, mirroring
`enc_from_base`. Invalid inputs (base out of range, digit ≥ base)
yield the sentinel `-1`.

## Functions

| Function | Description |
| --- | --- |
| `enc_to_base(n, base)` | integer → packed base-`base` digits |
| `enc_from_base(packed, base)` | packed digits → integer |
| `enc_convert(packed, from_base, to_base)` | packed → packed across bases |
| `enc_digits(n, base)` | number of base-`base` digits |
| `enc_digit_at(n, base, i)` | digit at position `i` (0 = most significant) |
| `enc_digital_root(n, base)` | repeated digit sum down to one digit |
| `enc_palindrome(n, base)` | 1 when the representation is palindromic |
| `enc_digit_value(code)` / `enc_digit_code(v)` | char code ↔ digit value (0–35) |
| `enc_pack(d0, d1, d2, d3)` / `enc_units(packed)` | pack 4 decimal digits / read units slot |

## Selftest

The entry is a built-in test suite: running the file or its `.mzx`
artifact prints one `ok <check>` line per check and finishes with
`encoding selftest done`. Checks include hex/binary anchors
(`255₁₀ = 1515₁₆`), cross-base round-trips, digital roots and
palindromes.

## Notes

- Packed slots are 2 decimal digits wide, so representations of
  more than ~7–8 digits (in low bases) exceed comfortable integer
  ranges; the digit-by-digit helpers (`enc_digit_at`,
  `enc_digital_root`) work for any size.
- License: MIT.
