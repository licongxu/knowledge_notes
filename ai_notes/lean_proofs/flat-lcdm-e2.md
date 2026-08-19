---
title: Flat ΛCDM Hubble function E²(a) (Lean demo)
date: 2026-08-19
tags:
  - lean
  - cosmology
  - lcdm
  - demo
source: "lean/CosmoProofs/LCDM.lean"
prerequisites:
  - "[[flrw-continuity-scaling]]"
status: demo
aliases:
  - E2(a)
  - flat LCDM identities
---

# Flat ΛCDM Hubble function $E^2(a)$

> **Lean:** `lean/CosmoProofs/LCDM.lean`
> **Status:** demo — pure algebra once $E^2$ is *defined*. Lean is not deriving the Friedmann equation from the Einstein tensor.

## Setup (physics input)

Normalize $a_0=1$ today. For a flat FLRW universe with matter, radiation, and a cosmological constant, the first Friedmann equation can be written

$$
\frac{H(a)^2}{H_0^2} = E^2(a)
  := \Omega_m a^{-3} + \Omega_r a^{-4} + \Omega_\Lambda.
$$

The density parameters are defined so that this is true **at $a=1$** if and only if they sum to one (spatial flatness, no extra component):

$$
\Omega_m+\Omega_r+\Omega_\Lambda=1 \quad\Longleftrightarrow\quad E^2(1)=1.
$$

The exponents $-3$ and $-4$ are the scaling from [[flrw-continuity-scaling]] ($w=0$ and $w=1/3$); $\Omega_\Lambda$ is constant ($w=-1$). That scaling is **not re-proved** in this file.

## What Lean checks

**Definition** (`E2`):

$$
E^2(\Omega_m,\Omega_r,\Omega_\Lambda;a)
  = \Omega_m a^{-3}+\Omega_r a^{-4}+\Omega_\Lambda.
$$

**Today / closure** (`E2_today`, `E2_today_of_flat`).
For any real $\Omega_m,\Omega_r,\Omega_\Lambda$,

$$
E^2(1)=\Omega_m+\Omega_r+\Omega_\Lambda,
$$

because $1^{p}=1$. Hence if $\Omega_m+\Omega_r+\Omega_\Lambda=1$, then $E^2(1)=1$.

**Proof.** Substitute $a=1$ into the definition. Done.

**Limits.**

- Matter only (`E2_matter`): $\Omega_r=\Omega_\Lambda=0$ $\Rightarrow$ $E^2=\Omega_m a^{-3}$.
- de Sitter (`E2_lambda`): $\Omega_m=\Omega_r=0$ $\Rightarrow$ $E^2=\Omega_\Lambda$.

**Hubble today** (`H_eq_H0_today`). If the universe is flat in the sense above, then at $a=1$

$$
H_0^2\, E^2(1)=H_0^2,
$$

i.e. the parametrization is consistent with $H(a=1)=H_0$ (up to the conventional sign $H>0$).

`hubble_sq` is just unfolding the definition: $H_0^2 E^2(a)=H_0^2(\Omega_m a^{-3}+\cdots)$.

## What this demo is not

- Not Einstein's equations, curvature $k\neq 0$, or neutrinos as a separate $\Omega_\nu(a)$.
- Not a proof that $\Omega_i$ measured by Planck sum to 1 — that is data.
- Square roots $H=H_0\sqrt{E^2}$ need $E^2\ge 0$; this file never takes a square root.

## Related

- [[flrw-continuity-scaling]] — origin of the $a^{-3}$, $a^{-4}$ powers
- [[lean-proofs-index]]
