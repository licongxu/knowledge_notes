---
title: FLRW continuity ⇒ density scaling (Lean demo)
date: 2026-08-19
tags:
  - lean
  - cosmology
  - flrw
  - demo
source: "lean/CosmoProofs/FLRW.lean"
prerequisites:
  - "[[lean-proofs-index]]"
status: demo
aliases:
  - FLRW continuity scaling
  - rho a^{3(1+w)}
---

# FLRW continuity ⇒ density scaling

> **Lean:** `lean/CosmoProofs/FLRW.lean`
> **Status:** demo — a textbook identity, used to show the Lean workflow.
> **Input, not proved:** the continuity equation itself (in GR it comes from $\nabla_\mu T^{\mu\nu}=0$ in FLRW). What is proved is the *integral* of that ODE.

## Claim

Let $a(t)>0$ be a differentiable scale factor, $\rho(t)$ a differentiable energy density, and $w\in\mathbb{R}$ a **constant** equation of state with $p=w\rho$. Write $H=\dot a/a$. If the homogeneous continuity equation holds,

$$
\dot\rho + 3H(\rho+p)=0,
$$

then the combination $\rho\, a^{3(1+w)}$ is conserved:

$$
\frac{d}{dt}\Bigl(\rho(t)\, a(t)^{3(1+w)}\Bigr)=0.
$$

If this holds for all $t$, then for any $t_1,t_2$,

$$
\rho(t_1)\, a(t_1)^{3(1+w)} = \rho(t_2)\, a(t_2)^{3(1+w)}.
$$

If also $a(t_0)=1$, the usual evaluation follows:

$$
\rho(t)=\rho(t_0)\, a(t)^{-3(1+w)}.
$$

## Assumptions (explicit in Lean)

- $a(t)>0$ (so $H=\dot a/a$ and real powers $a^p$ are well-defined).
- $a$ and $\rho$ are differentiable (as maps $\mathbb{R}\to\mathbb{R}$).
- $w$ is constant in time.
- Continuity is **hypothesized**, not derived.

## Proof (local form)

Write $p_w:=3(1+w)$ for the exponent, and $Q(t):=\rho(t)\, a(t)^{p_w}$.

**1. Product rule and power rule.**

$$
\dot Q = \dot\rho\, a^{p_w} + \rho\cdot p_w\, a^{p_w-1}\,\dot a.
$$

Factor $a^{p_w-1}$ (using $a^{p_w}=a^{p_w-1}\cdot a$):

$$
\dot Q = a^{p_w-1}\bigl(\dot\rho\, a + p_w\,\dot a\,\rho\bigr).
$$

**2. Rewrite continuity.** Substitute $p=w\rho$ and $H=\dot a/a$:

$$
\dot\rho + 3\frac{\dot a}{a}(1+w)\rho=0
\quad\Longleftrightarrow\quad
\dot\rho + p_w\frac{\dot a}{a}\rho=0.
$$

Multiply through by $a\neq 0$:

$$
\dot\rho\, a + p_w\,\dot a\,\rho = 0.
$$

**3. Conclude.** The parenthesis in $\dot Q$ vanishes, so $\dot Q=0$.

That is lemma `deriv_conservedDensity_eq_zero`.

## Proof (global form)

If $\dot Q(t)=0$ for every $t$ and $Q$ is differentiable on $\mathbb{R}$, then $Q$ is a constant function: $Q(t_1)=Q(t_2)$. (Mean-value / “vanishing derivative ⇒ constant”.)

That is lemma `conservedDensity_const`.

## Corollaries

| fluid | $w$ | conserved | Lean lemma |
|---|---|---|---|
| dust / CDM | $0$ | $\rho a^3$ | `matter_rho_a3_const` |
| radiation | $1/3$ | $\rho a^4$ | `radiation_rho_a4_const` |
| general, $a(t_0)=1$ | $w$ | $\rho=\rho_0 a^{-3(1+w)}$ | `rho_of_scale_factor` |

The radiation case is only $3(1+1/3)=4$.

## What this demo is not

- Not a derivation of Friedmann equations.
- Not a statement about perturbations ($\delta\rho$, $k$-modes).
- Not valid if $w=w(t)$ unless you put $\dot w$ back into the ODE (we do not).

## Related

- [[flat-lcdm-e2]] — uses $\rho_m\propto a^{-3}$, $\rho_r\propto a^{-4}$ as the *exponents* in $E^2(a)$
- [[lean-proofs-index]]
