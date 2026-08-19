---
title: Flat LCDM Hubble function E^2(a) (Lean demo)
date: 2026-08-19
tags:
  - lean
  - cosmology
  - lcdm
  - demo
source: "CosmoProofs/LCDM.lean"
prerequisites:
  - "[[flrw-continuity-scaling]]"
  - "[[friedmann-from-einstein]]"
status: demo
aliases:
  - E2(a)
  - flat LCDM identities
---

# Flat $\Lambda$CDM Hubble function $E^{2}(a)$

> **Lean:** `CosmoProofs/LCDM.lean`
> **Status:** algebraic identities for the *parametrization* of Friedmann I. The first Friedmann equation itself is proved from the Einstein tensor in [[friedmann-from-einstein]]; this file does not re-prove GR.

## Setup (physics input)

Normalize $a_{0} = 1$ today. For a flat FLRW universe with matter, radiation, and a cosmological constant, the first Friedmann equation can be written

$$
\frac{H(a)^{2}}{H_{0}^{2}} = E^{2}(a) = \Omega_{m}\, a^{-3} + \Omega_{r}\, a^{-4} + \Omega_{\Lambda}.
$$

The density parameters are defined so that this is true **at** $a = 1$ if and only if they sum to one (spatial flatness, no extra component):

$$
\Omega_{m} + \Omega_{r} + \Omega_{\Lambda} = 1 \iff E^{2}(1) = 1.
$$

The exponents $-3$ and $-4$ are the scaling from [[flrw-continuity-scaling]] ($w = 0$ and $w = 1/3$); $\Omega_{\Lambda}$ is constant ($w = -1$). That scaling is **not re-proved** in this file.

## What Lean checks

**Definition** (`E2`):

$$
E^{2}(\Omega_{m},\Omega_{r},\Omega_{\Lambda}; a) = \Omega_{m}\, a^{-3} + \Omega_{r}\, a^{-4} + \Omega_{\Lambda}.
$$

**Today / closure** (`E2_today`, `E2_today_of_flat`).
For any real $\Omega_{m}$, $\Omega_{r}$, $\Omega_{\Lambda}$,

$$
E^{2}(1) = \Omega_{m} + \Omega_{r} + \Omega_{\Lambda},
$$

because $1^{p} = 1$. Hence if $\Omega_{m} + \Omega_{r} + \Omega_{\Lambda} = 1$, then $E^{2}(1) = 1$.

**Proof.** Substitute $a = 1$ into the definition. Done.

**Limits.**

- Matter only (`E2_matter`): $\Omega_{r} = \Omega_{\Lambda} = 0$ implies $E^{2} = \Omega_{m}\, a^{-3}$.
- de Sitter (`E2_lambda`): $\Omega_{m} = \Omega_{r} = 0$ implies $E^{2} = \Omega_{\Lambda}$.

**Hubble today** (`H_eq_H0_today`). If the universe is flat in the sense above, then at $a = 1$

$$
H_{0}^{2}\, E^{2}(1) = H_{0}^{2},
$$

i.e. the parametrization is consistent with $H(a=1) = H_{0}$ (up to the conventional sign $H > 0$).

`hubble_sq` is just unfolding the definition:

$$
H_{0}^{2}\, E^{2}(a) = H_{0}^{2}\bigl(\Omega_{m}\, a^{-3} + \Omega_{r}\, a^{-4} + \Omega_{\Lambda}\bigr).
$$

## What this file is not

- Not a re-derivation of Einstein's equations (that is [[friedmann-from-einstein]]). Not $k \neq 0$, or neutrinos as a separate $\Omega_{\nu}(a)$.
- Not a proof that $\Omega_{i}$ measured by Planck sum to 1 — that is data.
- Square roots $H = H_{0}\sqrt{E^{2}}$ need $E^{2} \ge 0$; this file never takes a square root.

## Related

- [[friedmann-from-einstein]] — Friedmann I from the Einstein tensor
- [[flrw-continuity-scaling]] — origin of the $a^{-3}$, $a^{-4}$ powers
- [[lean-proofs-index]]
