# primes 1.0.0

Prime number utilities for the [Mozhi](https://github.com/crossberry-in/mozhi)
**3.12.0 native scalar profile** (MZX 2.0 packages).

Part of [mz-lib](https://github.com/crossberry-in/mz-lib), the official
package library for the Mozhi `mz` 3.12.0 toolchain.

## Install

```sh
# from a registry release
mzpm install primes

# or build straight from source with the 3.12.0 toolchain
mz build src/primes.mz --format mzx --mode portable -o primes.mzx
mz verify primes.mzx
mz run primes.mzx
```

## Functions

Every function is prefixed `primes_`, takes Numbers and returns a Number.

| Function | Description |
| --- | --- |
| `primes_is_prime(n)` | `1` when `n` is prime (6k±1 wheel trial division) |
| `primes_next_prime(n)` | smallest prime strictly greater than `n` |
| `primes_nth_prime(n)` | 1-indexed nth prime; `primes_nth_prime(100) == 541` |
| `primes_count_below(n)` | number of primes strictly below `n` |
| `primes_sum_below(n)` | sum of primes strictly below `n` |
| `primes_twin_pairs_below(n)` | twin prime pairs with both members below `n` |
| `primes_goldbach_pair(n)` | smallest prime `p` with `p` and `n - p` prime (even `n > 2`) |
| `primes_mulmod(a, b, m)` | overflow-free `(a * b) % m` for `m < 2^62` |
| `primes_lucas_lehmer(p)` | `1` when `2^p - 1` is prime (Mersenne test, prime `p` in `2..59`) |
| `primes_mersenne_count(max_p)` | count of Mersenne prime exponents in `[2, max_p]` |

## Selftest

The entry is a built-in test suite: running the file or its `.mzx`
artifact prints one `ok <check>` line per check and finishes with
`primes selftest done`. CI fails on any `fail` line.

```text
ok is_prime
ok next_prime
...
primes selftest done
```

## Notes

- The 3.12.0 native scalar profile has no imports, collections or string
  building; packages are single-file scalar modules by design.
- `primes_lucas_lehmer` uses the shift-add `mulmod` so Mersenne numbers up to
  `2^59 - 1` are tested exactly in 64-bit arithmetic.
- License: MIT.
