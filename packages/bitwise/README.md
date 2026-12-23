# bitwise 1.0.0

Bit operations for the
[Mozhi](https://github.com/crossberry-in/mozhi)
**3.12.0 native scalar profile** (MZX 2.0 packages).

Part of [mz-lib](https://github.com/crossberry-in/mz-lib), the official
package library for the Mozhi `mz` 3.12.0 toolchain.

## Install

```sh
# from a registry release
mzpm install bitwise

# or build straight from source with the 3.12.0 toolchain
mz build src/bitwise.mz --format mzx --mode portable -o bitwise.mzx
mz verify bitwise.mzx
mz run bitwise.mzx
```

## Conventions

The scalar profile has no `&`, `|`, `^`, `<<` or `>>` operators, so
every operation here is built from arithmetic (repeated halving /
doubling). All functions are prefixed `bit_`, take Numbers and
return Numbers. Inputs are treated as unsigned integers; negative
inputs are taken by magnitude.

## Functions

| Function | Description |
| --- | --- |
| `bit_and(a, b)` / `bit_or(a, b)` / `bit_xor(a, b)` | bitwise AND / OR / XOR |
| `bit_not(a, width)` | NOT within the low `width` bits |
| `bit_shl(a, k)` / `bit_shr(a, k)` | left / logical right shift (negative k reverses) |
| `bit_test(a, k)` / `bit_set(a, k)` / `bit_clear(a, k)` / `bit_toggle(a, k)` | single-bit test / set / clear / toggle |
| `bit_popcount(a)` / `bit_parity(a)` | set-bit count / its parity |
| `bit_lowest(a)` / `bit_highest(a)` / `bit_length(a)` | lowest set bit / highest set bit / bit length (−1 / 0 when `a == 0`) |
| `bit_reverse(a, width)` | reverse the low `width` bits |
| `bit_rotl(a, width, k)` / `bit_rotr(a, width, k)` | rotate within `width` bits |
| `bit_gray_encode(n)` / `bit_gray_decode(g)` | Gray code encode / decode |
| `bit_pow2(k)` / `bit_mask(k)` | 2^k / low-k-bits mask |
| `bit_is_pow2(a)` / `bit_next_pow2(a)` | power-of-two test / next power of two |

## Selftest

The entry is a built-in test suite: running the file or its `.mzx`
artifact prints one `ok <check>` line per check and finishes with
`bitwise selftest done`. Checks include `12 & 10 = 8`,
`popcount(255) = 8`, 8-bit rotations, and a Gray-code round-trip
over 0..31.

## Notes

- Keep values within `2^31` for exact integer behaviour.
- License: MIT.
