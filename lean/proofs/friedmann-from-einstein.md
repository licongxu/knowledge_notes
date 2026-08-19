---
title: Friedmann equations from Einstein + flat FLRW
date: 2026-08-19
tags:
  - lean
  - cosmology
  - flrw
  - general_relativity
source: "CosmoProofs/Gravity/FriedmannEq.lean"
prerequisites:
  - "[[lean-proofs-index]]"
status: draft
aliases:
  - Friedmann from Einstein
  - FLRW Ricci
---

# Friedmann equations from Einstein + flat FLRW

> **Lean:** `CosmoProofs/DiffGeom/`, `CosmoProofs/Gravity/FLRWMetric.lean`, `FLRWConnection.lean`, `FLRWCurvature.lean`, `FriedmannEq.lean`, `CosmoProofs/Relativity/EinsteinEquation.lean`
> **Check:** `lake build CosmoProofs` in `lean/`.

## What is assumed, what is proved

**Chart geometry (proved).** On $\mathbb{R}^{4}$ with coordinates $(t,x^i)$, the Levi-Civita formula

$$
\Gamma^{\rho}{}_{\mu\nu}=\tfrac12 g^{\rho\sigma}\bigl(\partial_{\mu}g_{\nu\sigma}+\partial_{\nu}g_{\mu\sigma}-\partial_{\sigma}g_{\mu\nu}\bigr)
$$

is torsion-free (`christoffel_symm`) and metric compatible (`leviCivita_compatible`: $\nabla_k g_{\mu\nu}=0$). Riemann, Ricci, and $G_{\mu\nu}=R_{\mu\nu}-\tfrac12 R g_{\mu\nu}$ are the coordinate polynomials in `DiffGeom.Curvature`. Palatini is the statement that linearized Riemann is the covariant curl of $\delta\Gamma$.

**Variational origin of $G_{\mu\nu}$ (algebraic, proved).** Once Palatini’s $\delta R_{\mu\nu}$ is a divergence, the bulk variation of $\sqrt{-g}(R-2\Lambda)$ has coefficient $G_{\mu\nu}+\Lambda g_{\mu\nu}$ (`DiffGeom.Hilbert`). The identification $\delta\sqrt{-g}=-\tfrac12\sqrt{-g}\,g_{\mu\nu}\delta g^{\mu\nu}$ is the standard Jacobi formula, recorded as the variation law used in that file — not re-derived from $\det g$.

**Field equation (definition).** $G_{\mu\nu}+\Lambda g_{\mu\nu}=8\pi G\,T_{\mu\nu}$ is the Euler–Lagrange equation of Einstein–Hilbert plus matter. A comoving perfect fluid has $T_{00}=\rho$ and $T_{ij}=p g_{ij}$.

**FLRW evaluation (proved).** For

$$
\mathrm{d}s^{2}=-\mathrm{d}t^{2}+a(t)^{2}\delta_{ij}\,\mathrm{d}x^{i}\mathrm{d}x^{j},
$$

the only nonzero Christoffels are $\Gamma^{0}{}_{ij}=a\dot a\,\delta_{ij}$ and $\Gamma^{i}{}_{0j}=H\delta^{i}{}_{j}$. Contracting Riemann gives

$$
R_{00}=-3\frac{\ddot a}{a},\qquad
R_{ij}=\Bigl(\frac{\ddot a}{a}+2H^{2}\Bigr)a^{2}\delta_{ij},\qquad
R=6\Bigl(\frac{\ddot a}{a}+H^{2}\Bigr),
$$

$$
G_{00}=3H^{2},\qquad
G_{ij}=-\bigl(2\ddot a/a+H^{2}\bigr)a^{2}\delta_{ij}.
$$

These are `ricci` / `einstein` of the FLRW `ConnectionField`, not hand-inserted textbook values.

**Friedmann (proved).** Einstein $00$ $\Leftrightarrow$ Friedmann I; spatial Einstein plus I $\Leftrightarrow$ Friedmann II:

$$
H^{2}=\frac{8\pi G}{3}\rho+\frac{\Lambda}{3},\qquad
\frac{\ddot a}{a}=-\frac{4\pi G}{3}(\rho+3p)+\frac{\Lambda}{3}.
$$

Critical density $\rho_c=3H_0^{2}/(8\pi G)$ is the $\rho$ that saturates I at $H=H_0$, $\Lambda=0$ (`friedmannI_of_rhoCrit`).

## Honesty

- This is a **coordinate** GR library on one chart, which is the standard cosmological computation. It is not an abstract Lorentzian-manifold API.
- $\delta\sqrt{-g}$ is the usual variation law, not a `Matrix.det` derivative theorem.
- Sub-horizon Poisson and the distributional spherical-Bessel closure remain **named hypotheses** in the lensing modules.

## Related

- [[flrw-continuity-scaling]] — I+II $\Rightarrow$ continuity $\Rightarrow$ $\rho a^{3(1+w)}$
- [[flat-lcdm-e2]] — algebraic $E^{2}(a)$ once the exponents are known
- [[lean-proofs-index]]
