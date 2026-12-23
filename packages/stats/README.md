# stats 1.0.0

Scalar statistics for the
[Mozhi](https://github.com/crossberry-in/mozhi)
**3.12.0 native scalar profile** (MZX 2.0 packages).

Part of [mz-lib](https://github.com/crossberry-in/mz-lib), the official
package library for the Mozhi `mz` 3.12.0 toolchain.

## Install

```sh
# from a registry release
mzpm install stats

# or build straight from source with the 3.12.0 toolchain
mz build src/stats.mz --format mzx --mode portable -o stats.mzx
mz verify stats.mzx
mz run stats.mzx
```

## Conventions

Every function is prefixed `st_`, takes Numbers and returns a Number.
Variances use the **population divisor** (n). Because the scalar
profile has no arrays, sample statistics take a fixed small number
of values (two or three) — for larger samples use `st_sma(sum, n)`,
`st_ema(prev, new, alpha)` and `st_wmean2` incrementally.

- `st_mean_const`, `st_sma` and friends guard against `n <= 0`
  (return the sentinel `0.0`).
- `st_mode3` returns `0.0` both for "no mode" and a legitimate mode
  of 0 — use `st_mode3_count` to disambiguate.
- `st_geomean2` returns `0.0` for negative inputs.

## Functions

| Function | Description |
| --- | --- |
| `st_mean(a, b)`, `st_midrange2(a, b)` | arithmetic mean / midrange of two values |
| `st_geomean2(a, b)`, `st_harmean2(a, b)` | geometric / harmonic mean of two values |
| `st_median3(a, b, c)` | median of three values |
| `st_mode3(a, b, c)` / `st_mode3_count(a, b, c)` | mode of three values / its occurrence count |
| `st_range3(a, b, c)` | max − min of three values |
| `st_var3(a, b, c)` / `st_sd3(a, b, c)` | population variance / sd of three values |
| `st_rms2(a, b)` | root mean square of two values |
| `st_wmean2(a, wa, b, wb)` / `st_wvar2(a, wa, b, wb)` | weighted mean / population variance |
| `st_ema(prev, new, alpha)` | exponential moving average step |
| `st_sma(sum, n)` | simple mean from a running sum |
| `st_avg_growth(r1, r2)` | average of two growth-rate estimates |
| `st_zscore(x, mean, sd)`, `st_cv(sd, mean)` | z-score; coefficient of variation |
| `st_stderr(sd, n)` / `st_sd_mean(sd, n)` | standard error of a mean |
| `st_chebyshev(k)` | Chebyshev bound `1/k²` (clamped to 1) |
| `st_var_sum3(a, b, c)` | variance of a sum of independents |
| `st_gauss_pdf(x, mean, sd)` | Gaussian density |
| `st_norm_cdf(z)` | standard normal CDF (Abramowitz–Stegun 26.2.17, abs error < 7.5e-8) |
| `st_sinh(x)` / `st_cosh(x)` | hyperbolic sine/cosine via `st_exp` |
| `st_exp(x)` / `st_ln(x)` / `st_sqrt(x)` / `st_abs(x)` | self-contained numeric helpers |

## Selftest

The entry is a built-in test suite: running the file or its `.mzx`
artifact prints one `ok <check>` line per check and finishes with
`stats selftest done`. Float checks use explicit tolerances against
known values (e.g. Φ(1.96) ≈ 0.9750021).

## Notes

- `st_exp`/`st_ln` are implemented from scratch (the profile has no
  transcendentals); see the `finance` package for the same approach.
- License: MIT.
