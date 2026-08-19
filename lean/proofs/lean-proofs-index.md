---
title: Lean proof demos — index
date: 2026-08-19
tags:
  - lean
  - cosmology
  - demo
  - draft
source: "lean/CosmoProofs"
prerequisites: []
status: demo
aliases:
  - CosmoProofs
  - Lean cosmology demos
  - lean-proofs-index
---

# Lean proof demos — index

> Lean modules are in `lean/CosmoProofs/`. These notes (same folder tree: `lean/proofs/`) are the ordinary-language proofs those files check.
> Cosmology examples are **demos**. Later work can be heavier; the kernel check is the same: `lake build` exit 0.

## Layout

- [[friedmann-from-einstein]] ↔ `Gravity/FriedmannEq.lean` + `DiffGeom/` — Levi-Civita, FLRW Ricci/Einstein tensor, Friedmann I and II.
- [[flrw-continuity-scaling]] ↔ `CosmoProofs/FLRW.lean` — Friedmann I+II $\Rightarrow$ continuity $\Rightarrow$ $\rho\, a^{3(1+w)}$ conserved.
- [[flat-lcdm-e2]] ↔ `CosmoProofs/LCDM.lean` — algebra of $E^{2}(a)$ and $\Omega$ closure at $a = 1$.
- [[cmb-galaxy-lensing-cross]] ↔ `CosmoProofs/LensingCross.lean` — CMB$\times$galaxy lensing from the Newtonian-gauge metric through $W_{\kappa}$, $W_{\gamma}$ and the Limber $\chi\to z$ Jacobian.

Library used by that check (no external physics package):

- `CosmoProofs/DiffGeom/` — chart metric, Christoffel, Riemann/Ricci/$G_{\mu\nu}$, Hilbert bulk variation
- `CosmoProofs/Relativity/EinsteinEquation.lean` — $G+\Lambda g=8\pi G T$, perfect fluid
- `CosmoProofs/Relativity/WeakField.lean` — inverse metric, $\Gamma^{i}_{00}$, GR factor of two
- `CosmoProofs/Lensing/BornDeflection.lean` — nested integral $\Rightarrow(\chi_{s}-\chi)$
- `CosmoProofs/Gravity/FriedmannPoisson.lean` — $4\pi G\rho_{m0}=\tfrac32\Omega_{m}H_{0}^{2}$; Einstein $00$ $\Rightarrow$ Poisson under a named sub-horizon hypothesis
- `CosmoProofs/Lensing/Distortion.lean` — $\kappa=\tfrac12\nabla^{2}\psi$ and $|\gamma_{E}|=|\kappa|$
- `CosmoProofs/Lensing/Limber.lean` — diagonal-kernel contraction $\Rightarrow\int\mathrm{d}\chi/\chi^{2}\,W_{X}W_{Y}P$
- `CosmoProofs/Analysis/SphericalBessel.lean` — $j_n$, $y_n$, recurrence, Rayleigh $j_1=-j_0'$, Wronskian numerator

## How to check the Lean

```bash
source ~/envs/cmbagent_env/bin/activate
cd lean
lake exe cache get    # first time
lake build
```

## What Lean is (and is not) doing

- Lean checks that **the steps written in the `.lean` file follow from the stated hypotheses**.
- It does **not** check that the hypotheses are true in nature.
- Named approximations (sub-horizon Poisson, diagonal Limber kernel) stay hypotheses. Metric inverse, Born nested-integral, Friedmann$\to$Poisson coefficient, $|\gamma_{E}|=|\kappa|$, and the $\chi\to z$ Jacobian are identities in the in-repo library.
- Continuity is no longer an extra postulate: it is a theorem of Friedmann I+II, which are theorems of Einstein + flat FLRW.

## Related

- [[axion-cosmology-intro]]
