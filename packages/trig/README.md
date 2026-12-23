# trig 1.0.0

Trigonometry for the
[Mozhi](https://github.com/crossberry-in/mozhi)
**3.12.0 native scalar profile** (MZX 2.0 packages).

Part of [mz-lib](https://github.com/crossberry-in/mz-lib), the official
package library for the Mozhi `mz` 3.12.0 toolchain.

## Install

```sh
# from a registry release
mzpm install trig

# or build straight from source with the 3.12.0 toolchain
mz build src/trig.mz --format mzx --mode portable -o trig.mzx
mz verify trig.mzx
mz run trig.mzx
```

## Conventions

Every function is prefixed `tg_`, takes Numbers and returns a Number.
Angles are **radians** unless the name says otherwise (`_deg`).
`tg_sin`/`tg_cos` share one range-reduced Taylor core, so the
fundamental identity `sin²x + cos²x = 1` holds to ~1e-9 even for
large arguments. Inverses are Newton iterations over that core,
which keeps them mutually consistent by construction.

## Functions

| Function | Description |
| --- | --- |
| `tg_sin(x)` / `tg_cos(x)` / `tg_tan(x)` | sine, cosine, tangent (radians) |
| `tg_cot(x)` / `tg_csc(x)` / `tg_sec(x)` | cotangent, cosecant, secant |
| `tg_sin_deg(d)` / `tg_cos_deg(d)` / `tg_tan_deg(d)` | degree forms |
| `tg_deg2rad(d)` / `tg_rad2deg(r)` | conversions |
| `tg_asin(y)` / `tg_acos(y)` / `tg_atan(y)` | inverses (Newton, inputs clamped to domain) |
| `tg_atan2(y, x)` | two-argument arctangent in (−π, π] |
| `tg_hypot(a, b)` | overflow-safe √(a²+b²) |
| `tg_law_cosines(a, b, c)` | third side from two sides and included angle |
| `tg_angle_opposite(a, b, c)` | angle opposite side `a` from the three sides |
| `tg_pi()` | π |
| `tg_sqrt(x)` / `tg_abs(x)` | numeric helpers |

## Selftest

The entry is a built-in test suite: running the file or its `.mzx`
artifact prints one `ok <check>` line per check and finishes with
`trig selftest done`. Float checks compare against known values
(sin π/6 = 0.5, atan2 quadrants, 3-4-5 law of cosines) with explicit
tolerances.

## Notes

- `tg_tan` near odd multiples of π/2 returns a very large finite
  value rather than trapping — test results near singularities with
  wide tolerances.
- License: MIT.
