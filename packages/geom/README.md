# geom 1.0.0

Geometry and float helpers for the
[Mozhi](https://github.com/crossberry-in/mozhi)
**3.12.0 native scalar profile** (MZX 2.0 packages).

Part of [mz-lib](https://github.com/crossberry-in/mz-lib), the official
package library for the Mozhi `mz` 3.12.0 toolchain.

## Install

```sh
# from a registry release
mzpm install geom

# or build straight from source with the 3.12.0 toolchain
mz build src/geom.mz --format mzx --mode portable -o geom.mzx
mz verify geom.mzx
mz run geom.mzx
```

## Functions

Every function is prefixed `geom_`, takes Numbers and returns a Number.
Angles are radians unless the name says otherwise.

| Function | Description |
| --- | --- |
| `geom_pi()` | constant `3.141592653589793` (a function: the profile has no globals) |
| `geom_abs(x)` | absolute value |
| `geom_sqrt(x)` | square root via Newton iteration (`x < 0` yields `0`) |
| `geom_dist2(x1, y1, x2, y2)` | squared distance; exact for integer inputs |
| `geom_dist(x1, y1, x2, y2)` | Euclidean distance |
| `geom_hypot(a, b)` | hypotenuse of a right triangle |
| `geom_area_circle(r)` / `geom_circum_circle(r)` | circle area / circumference |
| `geom_area_rect(w, h)` / `geom_perim_rect(w, h)` | rectangle area / perimeter |
| `geom_area_tri(base, height)` | triangle area from base and height |
| `geom_area_heron(a, b, c)` | triangle area from sides (Heron; invalid triangles yield `0`) |
| `geom_volume_sphere(r)` / `geom_volume_box(w, h, d)` | volumes |
| `geom_slope(x1, y1, x2, y2)` | line slope (vertical lines yield `0`) |
| `geom_mid(a, b)` | midpoint coordinate on one axis |
| `geom_lerp(a, b, t)` | linear interpolation |
| `geom_avg2(a, b)` | arithmetic mean of two values |
| `geom_deg_to_rad(d)` / `geom_rad_to_deg(r)` | angle conversion |
| `geom_in_circle(cx, cy, r, x, y)` | `1` when the point is inside or on the circle |

## Selftest

The entry is a built-in test suite: running the file or its `.mzx`
artifact prints one `ok <check>` line per check and finishes with
`geom selftest done`. CI fails on any `fail` line. Float checks
compare against known values with an explicit tolerance.

## Notes

- The 3.12.0 native scalar profile has no imports, collections or string
  building; packages are single-file scalar modules by design.
- Integer-literal arithmetic truncates division, so float-returning helpers
  force float paths explicitly (`+ 0.0`); callers passing integers get
  correct float results.
- License: MIT.
