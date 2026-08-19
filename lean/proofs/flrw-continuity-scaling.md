---
title: Friedmann ⇒ continuity ⇒ density scaling
date: 2026-08-19
tags:
  - lean
  - cosmology
  - flrw
  - general_relativity
source: "CosmoProofs/FLRW.lean"
prerequisites:
  - "[[friedmann-from-einstein]]"
  - "[[lean-proofs-index]]"
status: draft
aliases:
  - FLRW continuity scaling
---

# Friedmann ⇒ continuity ⇒ density scaling

> **Lean:** `CosmoProofs/FLRW.lean`, `CosmoProofs/Gravity/FriedmannEq.lean`
> **Upstream:** the Friedmann equations themselves are theorems of Einstein + flat FLRW; see [[friedmann-from-einstein]].

## Claim

On a regular scale factor $a(t)>0$, Einstein’s equation with a comoving perfect fluid implies Friedmann I and II. Differentiating I and substituting II gives the homogeneous continuity equation

$$
\dot\rho + 3H(\rho+p)=0.
$$

For **constant** $w$ with $p=w\rho$, that ODE conserves $\rho\,a^{3(1+w)}$:

$$
\frac{d}{dt}\Bigl(\rho(t)\,a(t)^{3(1+w)}\Bigr)=0,
$$

hence $\rho(t_1)a(t_1)^{3(1+w)}=\rho(t_2)a(t_2)^{3(1+w)}$. If $a(t_0)=1$,

$$
\rho(t)=\rho(t_0)\,a(t)^{-3(1+w)}.
$$

Lean: `continuity_of_GR` (continuity from Friedmann I+II), then `deriv_conservedDensity_eq_zero` / `conservedDensity_const`.

## Continuity from Friedmann (not a postulate)

Write $H=\dot a/a$. Friedmann I and II are

$$
H^{2}=\frac{8\pi G}{3}\rho+\frac{\Lambda}{3},\qquad
\frac{\ddot a}{a}=-\frac{4\pi G}{3}(\rho+3p)+\frac{\Lambda}{3}.
$$

Differentiate I: $2H\dot H=(8\pi G/3)\dot\rho$. The kinematic identity $\ddot a/a=\dot H+H^{2}$ plus II gives $\dot H=-4\pi G(\rho+p)$. Substituting yields $\dot\rho+3H(\rho+p)=0$.

That is `Gravity.FriedmannEq.continuity_of_friedmann`.

## Density scaling (integral of the ODE)

Write $p_w:=3(1+w)$ and $Q(t):=\rho(t)\,a(t)^{p_w}$. Product and power rules:

$$
\dot Q=a^{p_w-1}\bigl(\dot\rho\,a+p_w\,\dot a\,\rho\bigr).
$$

Continuity with $p=w\rho$ is $\dot\rho+p_w(\dot a/a)\rho=0$; multiply by $a\neq 0$ and the parenthesis vanishes, so $\dot Q=0$. Vanishing derivative on $\mathbb{R}$ implies $Q$ is constant.

## Corollaries

- Dust / CDM ($w=0$): $\rho a^{3}$ conserved. `matter_rho_a3_const`
- Radiation ($w=1/3$): $\rho a^{4}$ conserved. `radiation_rho_a4_const`
- Normalized today: `rho_of_scale_factor`

## What this is not

- Not a statement about perturbations $\delta\rho$ or Fourier $k$ modes.
- Not valid for $w=w(t)$ unless $\dot w$ is restored in the ODE (it is not).
- Spatial curvature $k\neq 0$ is not in the current chart (flat Cartesian FLRW).

## Related

- [[friedmann-from-einstein]] — Einstein tensor of FLRW $\Rightarrow$ Friedmann I and II
- [[flat-lcdm-e2]] — uses the exponents $-3$ and $-4$ in $E^{2}(a)$
- [[lean-proofs-index]]
