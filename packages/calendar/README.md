# calendar 1.0.0

Calendar and date arithmetic for the
[Mozhi](https://github.com/crossberry-in/mozhi)
**3.12.0 native scalar profile** (MZX 2.0 packages).

Part of [mz-lib](https://github.com/crossberry-in/mz-lib), the official
package library for the Mozhi `mz` 3.12.0 toolchain. This fills the
Dates & Time category: the core `std/datetime` module is a stub, so
all calendrical math lives here, computed from scratch.

## Install

```sh
# from a registry release
mzpm install calendar

# or build straight from source with the 3.12.0 toolchain
mz build src/calendar.mz --format mzx --mode portable -o calendar.mzx
mz verify calendar.mzx
mz run calendar.mzx
```

## Conventions

Every function is prefixed `cal_`, takes Numbers and returns a Number.
Dates are proleptic Gregorian with **1-based months** (1 = January)
and 1-based days. Weekdays are `0 = Monday .. 6 = Sunday`.

Functions that return a shifted date encode it as
`year*10000 + month*100 + day` (2024-01-15 → `20240115`) — the
scalar profile has no tuples or records. Invalid inputs yield
documented sentinels (`0` or `-1`) instead of trapping.

## Functions

| Function | Description |
| --- | --- |
| `cal_is_leap(year)` | Gregorian leap-year test |
| `cal_days_in_month(year, month)` / `cal_days_in_year(year)` | lengths (month 0 when invalid) |
| `cal_valid(year, month, day)` | real-date test |
| `cal_to_serial(year, month, day)` | days since 1970-01-01 (negative before); `-1` when invalid |
| `cal_weekday(year, month, day)` | `0 = Monday .. 6 = Sunday`; `-1` when invalid |
| `cal_is_weekend(year, month, day)` | 1 on Saturday/Sunday |
| `cal_day_of_year(year, month, day)` | 1-based day of year |
| `cal_diff_days(y1, m1, d1, y2, m2, d2)` | signed days between two dates |
| `cal_add_days(year, month, day, n)` | date shifted by `n` days, encoded `yyyymmdd` |
| `cal_add_months(year, month, day, n)` | shifted by `n` months, day clamped to month end |
| `cal_add_years(year, month, day, n)` | shifted by `n` years (Feb 29 → Feb 28) |
| `cal_nth_weekday(year, month, n, w)` | day-of-month of the n-th weekday `w` (0 if none) |
| `cal_last_weekday(year, month, w)` | day-of-month of the last weekday `w` |
| `cal_week_of_month(year, month, day)` | occurrence index of the date's weekday in its month |
| `cal_business_days(y1, m1, d1, y2, m2, d2)` | Mon–Fri count, inclusive of both ends |
| `cal_iso_year(year, month, day)` / `cal_iso_week(year, month, day)` | ISO-8601 week date |

## Selftest

The entry is a built-in test suite: running the file or its `.mzx`
artifact prints one `ok <check>` line per check and finishes with
`calendar selftest done`. Known anchors include 1970-01-01 serial 0
(Thursday), 2024-01-01 serial 19723 (Monday), 2024 has 262 business
days, and 2021-01-01 falling in ISO week 2020-W53.

## Notes

- Serial conversion uses the 400/100/4-year Gregorian cycle
  (146097 days per cycle) with explicit floor division, so dates
  before 1970 work correctly.
- License: MIT.
