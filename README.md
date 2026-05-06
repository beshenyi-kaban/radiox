# radiox

Plane-parallel atmospheric radiative transfer in modern Fortran (2008).

`radiox` is a research-grade library for computing top-of-atmosphere and
in-atmosphere radiances and irradiances over the solar (0.2–4 μm) and
thermal-infrared (4–50 μm) spectral regions. It is intended as a building
block for satellite retrieval forward models (TIR sounders, UV/VIS/NIR
imagers) and for line-by-line / correlated-k radiative-transfer studies.

## Capabilities

* Layered, plane-parallel atmosphere (up to 200 layers).
* Discrete-ordinate solver (`DISORT`-style) with even number of streams
  (`Nstr = 4, 8, 16, 32`), δ-M truncation and IMS single-scatter correction.
* Source terms:
    * Solar beam (with sphericity correction near the horizon).
    * Thermal Planck source (per-layer linear-in-τ source).
* Optical-property providers:
    * Rayleigh scattering with King depolarisation correction.
    * Mie aerosol (log-normal size distribution, complex refractive index).
    * Line-by-line gas absorption (HITRAN-2020 compatible Voigt lines)
      and 16-point correlated-k tables.
* Surface BRDFs: Lambertian, Rahman–Pinty–Verstraete, Cox–Munk ocean.
* Brightness-temperature inversion of the Planck function (Newton).

## Build

```sh
make            # gfortran ≥ 11
make tests      # unit tests
make examples   # example drivers
```

Or with CMake:

```sh
cmake -S . -B build && cmake --build build -j
```

## License

BSD-3-Clause.
