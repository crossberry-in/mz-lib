# finance 1.0.0

Personal-finance math for the
[Mozhi](https://github.com/crossberry-in/mozhi)
**3.12.0 native scalar profile** (MZX 2.0 packages).

Part of [mz-lib](https://github.com/crossberry-in/mz-lib), the official
package library for the Mozhi `mz` 3.12.0 toolchain.

## Install

```sh
# from a registry release
mzpm install finance

# or build straight from source with the 3.12.0 toolchain
mz build src/finance.mz --format mzx --mode portable -o finance.mzx
mz verify finance.mzx
mz run finance.mzx
```

## Conventions

Every function is prefixed `fin_`, takes Numbers and returns a Number.
Rates are **decimals** per period (`0.05` means 5%) — except
`fin_rule72`, which takes a percent number (`8` means 8%). Period
counts (`periods`, `months`, `per_year`) are integers. Inputs outside
a function's documented domain yield the sentinel `0` (or `0.0`)
instead of trapping, matching the rest of mz-lib.

## Functions

| Function | Description |
| --- | --- |
| `fin_simple(p, r, t)` | simple interest `p * r * t` |
| `fin_fv(p, rate, periods)` | future value at a per-period rate |
| `fin_fv_nominal(p, annual, years, per_year)` | future value, nominal annual rate compounded `per_year`×/year |
| `fin_fv_continuous(p, annual, years)` | future value, continuous compounding |
| `fin_pv(fv, rate, periods)` | present value at a per-period rate |
| `fin_pv_nominal(fv, annual, years, per_year)` | present value under nominal compounding |
| `fin_pv_continuous(fv, annual, years)` | present value under continuous compounding |
| `fin_effective(nominal, per_year)` | effective annual rate of a nominal rate |
| `fin_nominal(effective, per_year)` | nominal rate for an effective annual rate |
| `fin_loan_payment(p, annual, months)` | fixed monthly amortising payment (0% splits evenly) |
| `fin_loan_balance(p, annual, elapsed, months)` | balance remaining after `elapsed` payments |
| `fin_total_interest(p, annual, months)` | total interest over the full loan term |
| `fin_nper(payment, p, annual)` | months to amortise at a fixed payment (0 if payment ≤ first month's interest) |
| `fin_roi(gain, cost)` / `fin_roi_pct(gain, cost)` | return on investment, as ratio / percent |
| `fin_cagr(begin, end, years)` | compound annual growth rate |
| `fin_rule72(annual_pct)` | doubling time in years (72 / pct) |
| `fin_discount_yield(price, face, years)` | annualised discount yield |
| `fin_growth_factor(rate, periods)` | `(1 + rate)^periods` |
| `fin_pow_int(base, e)` | integer power by squaring (negative exponents invert) |
| `fin_pow_real(x, y)` | real power via `exp(y * ln(x))`, `x > 0` |
| `fin_exp(x)` / `fin_ln(x)` / `fin_sqrt(x)` / `fin_abs(x)` | self-contained transcendentals used above |

## Selftest

The entry is a built-in test suite: running the file or its `.mzx`
artifact prints one `ok <check>` line per check and finishes with
`finance selftest done`. CI fails on any `fail` line. Float checks
compare against known values with an explicit tolerance.

## Notes

- The 3.12.0 native scalar profile has no imports, collections or string
  building; packages are single-file scalar modules by design. `fin_exp`
  and `fin_ln` are implemented from scratch (argument halving + Taylor;
  square-root reduction + atanh series) since the profile offers no
  transcendentals.
- Integer-literal arithmetic truncates division, so float-returning
  helpers force float paths explicitly (`+ 0.0`).
- License: MIT.
