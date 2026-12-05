# numfun 1.0.0

Number-theory and recreational math for the
[Mozhi](https://github.com/crossberry-in/mozhi)
**3.12.0 native scalar profile** (MZX 2.0 packages).

Part of [mz-lib](https://github.com/crossberry-in/mz-lib), the official
package library for the Mozhi `mz` 3.12.0 toolchain.

## Install

```sh
# from a registry release
mzpm install numfun

# or build straight from source with the 3.12.0 toolchain
mz build src/numfun.mz --format mzx --mode portable -o numfun.mzx
mz verify numfun.mzx
mz run numfun.mzx
```

## Functions

Every function is prefixed `numfun_`, takes Numbers and returns a Number.

| Function | Description |
| --- | --- |
| `numfun_abs(n)` | absolute value |
| `numfun_collatz_len(n)` | steps for `n` to reach `1` under Collatz rules |
| `numfun_collatz_peak(n)` | largest value seen on the trajectory |
| `numfun_digit_square_sum(n)` | sum of squares of decimal digits |
| `numfun_is_happy(n)` | `1` when iterating digit-square-sums reaches `1` |
| `numfun_is_armstrong(n)` | `1` when `n` equals its digits each raised to the digit count |
| `numfun_divisor_sum(n)` | sum of all divisors including `n` (sigma) |
| `numfun_divisor_count(n)` | number of divisors |
| `numfun_is_perfect(n)` | `1` when proper divisor sum equals `n` (`6`, `28`, `496`, ...) |
| `numfun_is_abundant(n)` / `numfun_is_deficient(n)` | proper divisor sum above / below `n` |
| `numfun_is_7_smooth(n)` | `1` when the largest prime factor of `n` is at most `7` |
| `numfun_digital_root(n)` | repeated digit sum down to a single digit |

## Selftest

The entry is a built-in test suite: running the file or its `.mzx`
artifact prints one `ok <check>` line per check and finishes with
`numfun selftest done`. CI fails on any `fail` line.

```text
ok collatz_len
ok collatz_peak
...
numfun selftest done
```

## Notes

- The 3.12.0 native scalar profile has no imports, collections or string
  building; packages are single-file scalar modules by design.
- `numfun_divisor_sum` uses the sqrt-bound divisor pair technique, so it is
  fast enough for 64-bit inputs.
- License: MIT.
