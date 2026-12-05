# mathx 1.0.0

Extended math utilities for the [Mozhi](https://github.com/crossberry-in/mozhi)
**3.12.0 native scalar profile** (MZX 2.0 packages).

Part of [mz-lib](https://github.com/crossberry-in/mz-lib), the official
package library for the Mozhi `mz` 3.12.0 toolchain.

## Install

```sh
# from a registry release
mzpm install mathx

# or build straight from source with the 3.12.0 toolchain
mz build src/mathx.mz --format mzx --mode portable -o mathx.mzx
mz verify mathx.mzx
mz run mathx.mzx
```

## Functions

Every function is prefixed `mathx_`, takes Numbers and returns a Number.

| Function | Description |
| --- | --- |
| `mathx_abs(x)` | absolute value |
| `mathx_max2(a, b)` / `mathx_min2(a, b)` | larger / smaller of two values |
| `mathx_sign(x)` | `-1`, `0` or `1` |
| `mathx_clamp(x, lo, hi)` | clamp into the inclusive range |
| `mathx_gcd(a, b)` | greatest common divisor (Euclid) |
| `mathx_lcm(a, b)` | least common multiple |
| `mathx_isqrt(n)` | `floor(sqrt(n))`, exact for every 64-bit input (binary search) |
| `mathx_is_perfect_square(n)` | `1` when `n` is a perfect square |
| `mathx_ipow(base, exp)` | fast integer power, `exp >= 0`; overflow promotes to float |
| `mathx_mulmod(a, b, m)` | `(a * b) % m` without overflow (`m < 2^62`) |
| `mathx_mod_pow(base, exp, mod)` | modular exponentiation |
| `mathx_digit_count(n)` | decimal digit count of `\|n\|` |
| `mathx_digit_sum(n)` / `mathx_digit_product(n)` | digit sum / product of `\|n\|` |
| `mathx_reverse_digits(n)` | decimal reversal of `\|n\|` |
| `mathx_is_palindrome_number(n)` | `1` when `\|n\|` reads the same both ways |
| `mathx_factorial(n)` | `n!` (`n < 0` yields `0`) |
| `mathx_fib(n)` | iterative Fibonacci, `fib(0) = 0` |
| `mathx_triangular(n)` | `1 + 2 + ... + n` |

## Selftest

The entry is a built-in test suite: running the file or its `.mzx`
artifact prints one `ok <check>` line per check and finishes with
`mathx selftest done`. CI fails on any `fail` line.

```text
ok abs
ok max2
...
mathx selftest done
```

## Notes

- The 3.12.0 native scalar profile has no imports, collections or string
  building; packages are single-file scalar modules by design.
- Integer arithmetic is exact 64-bit; overflow promotes to float, so
  `mathx_factorial` is exact through `20!`.
- License: MIT.
