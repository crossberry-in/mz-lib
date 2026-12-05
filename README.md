# mz-lib

The official package library for the
[Mozhi](https://github.com/crossberry-in/mozhi) **3.12.0 native scalar
toolchain** — packages written in scalar Mozhi, built into verified
**MZX 2.0** artifacts (`.mzx`) by GitHub Actions and published as releases.

## Packages

| Package | Version | Description |
| --- | --- | --- |
| [`mathx`](packages/mathx/) | 1.0.0 | gcd/lcm, integer sqrt, fast integer and modular powers, digit functions, factorial, Fibonacci |
| [`primes`](packages/primes/) | 1.0.0 | primality, nth/next prime, counting, twins, Goldbach pairs, Lucas–Lehmer Mersenne testing |
| [`geom`](packages/geom/) | 1.0.0 | distances, circles, triangles (Heron), volumes, interpolation, degree/radian conversion |
| [`numfun`](packages/numfun/) | 1.0.0 | Collatz, happy/Armstrong/perfect numbers, divisor sums, 7-smooth checks, digital roots |

## Releases

Every `v*` tag triggers the release workflow
([release.yml](.github/workflows/release.yml)):

1. the Mozhi 3.12.0 toolchain is built from a **pinned upstream commit**
   (`MOZHI_SHA`) on Linux x86_64 **and** ARM64,
2. every package selftest runs against the real toolchain — source *and*
   built artifact (`mz check` → `mz run` → `mz build --format mzx` →
   `mz verify` → `mz run artifact`),
3. release assets `mathx-1.0.0.mzx`, `primes-1.0.0.mzx`, `geom-1.0.0.mzx`,
   `numfun-1.0.0.mzx` plus `checksums-sha256.txt` are published.

Verify before use:

```sh
sha256sum -c checksums-sha256.txt
mz verify mathx-1.0.0.mzx
mz run mathx-1.0.0.mzx        # built-in selftest prints ok/fail per check
```

`.mzx` files are MZX package 2.0 envelopes: one architecture-independent
scalar MIR artifact, bounded manifest, SHA-256 integrity. They need a
matching 3.12.0 native runtime (`mz run`), not a specific OS.

## Writing code against the packages

The 3.12.0 native scalar profile has **no imports yet** — packages are
single-file scalar modules whose functions are name-prefixed
(`mathx_gcd`, `primes_is_prime`, ...) so sources can be vendored together
into one project file. Copy the functions you need (or the whole file)
next to your entry, then build your app:

```sh
mz build app.mz --format mzx --mode portable -o app.mzx
mz verify app.mzx
mz run app.mzx
```

Registry serving through mzpm (manifests `mz.toml` are already in the
registry format) lands with the 3.12 dependency resolver.

## Local development

```sh
# build the toolchain from source (needs Rust)
git clone https://github.com/crossberry-in/mozhi mozhi-src
cd mozhi-src && cargo build --locked --release -p mozhi -p mozhi-engine

# test + build this library
cd ..
MZ=mozhi-src/target/release/mz bash scripts/test.sh
MZ=mozhi-src/target/release/mz bash scripts/build.sh dist
```

## License

MIT — see [LICENSE](LICENSE). Each package repeats the license in its
manifest and ships its own README.
