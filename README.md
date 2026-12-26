# Bands and transmission of 1D photonic superlattices

Find the band structure and transmission of a one-dimensional crystal made by overlaying two gratings of slightly different period.

![Output of the example](example.png)

## Background

Two gratings with periods a and aR/(R-1) repeat together only after R periods. The long supercell folds the bands and creates very flat ones, that is, slow light. The tool expands the permittivity and the field in plane waves and solves the resulting eigenvalue problem; a transfer matrix gives the transmission of a finite crystal.

## Requirements

- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.
- Everything else is in this repository.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

The example plots the supercell, its bands and the transmission of five supercells for R = 10.

## Files

| File | Content |
|---|---|
| `bands_pwe_1d.m` | Plane-wave-expansion bands of a 1D periodic multilayer. |
| `bloch_trace.m` | Half trace of the unit-cell transfer matrix at w = omega/c. |
| `example.png` | figure made by the example |
| `make_superlattice.m` | Unit cell of two overlaid 1D gratings (dual-period lattice). |
| `run_example.m` | example |
| `test_tool.m` | automatic checks |
| `transmission_1d.m` | Normal-incidence transmission of Np unit cells in air, w = omega/c. |

## Functions: inputs and outputs

```text
w = bands_pwe_1d(layers,k,nbands,N)
  BANDS_PWE_1D  Plane-wave-expansion bands of a 1D periodic multilayer.
     layers  [thickness, real index] of one unit cell
     k       Bloch wavenumbers; nbands bands returned; plane waves -N..N
     w       omega/c (same units as k), size nbands x numel(k)
     Solves (k+G)^2 E = (w/c)^2 eps(G-G') E with exact Fourier coefficients.

h = bloch_trace(layers,w)
  BLOCH_TRACE  Half trace of the unit-cell transfer matrix at w = omega/c.
     Exact dispersion: cos(k*L) = h.  |h| > 1 means a photonic band gap.

layers = make_superlattice(a,R,d1,d2,nslab,nb,op)
  MAKE_SUPERLATTICE  Unit cell of two overlaid 1D gratings (dual-period lattice).
     Grating 1: period a, slab width d1.  Grating 2: period a*R/(R-1), width d2.
     Both start at x = 0 and share the supercell length R*a (R integer >= 2).
     op = 'or'  : slab where either grating has a slab (merged lattice, LCOR)
          'and' : slab where both have a slab           (LCAN)
          'xor' : slab where exactly one has a slab     (LCXO)
          'first': grating 1 only (ordinary photonic crystal)
     layers = [thickness, index], one row per layer.

T = transmission_1d(layers,Np,w)
  TRANSMISSION_1D  Normal-incidence transmission of Np unit cells in air, w = omega/c.
```

## Checks

Every band obeys the exact Bloch relation cos(kL) = trace/2 of the transfer matrix within 2e-3, for all four ways of combining the gratings.

## Limits

Normal incidence, lossless materials without dispersion. Raise the number of plane waves for sharper contrast or longer cells.

## Origin

- Author: G. Alagappan
- Original codes: 2013-2016
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2013-2016; rewritten or packaged in December 2026.

## Please cite

If you use this code in your work, please cite:

- G. Alagappan and C. E. Png, "Doubly Resonant Optical Periodic Structure", Scientific Reports 6, 20590 (2016). https://doi.org/10.1038/srep20590
- G. Alagappan and C. E. Png, "Broadband Slow Light in One-Dimensional Logically Combined Photonic Crystals", Nanoscale 7, 1333 (2015). https://doi.org/10.1039/c4nr05810k
- G. Alagappan and C. E. Png, "Flat Bands of Optical Dielectric Beats", J. Opt. Soc. Am. A 35, 794 (2018). https://doi.org/10.1364/JOSAA.35.000794

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
