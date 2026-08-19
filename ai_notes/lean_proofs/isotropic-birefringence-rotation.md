---
title: Isotropic cosmic birefringence rotation (Lean demo)
date: 2026-08-19
tags:
  - lean
  - cmb_birefringence
  - axion
  - demo
source: "lean/CosmoProofs/Birefringence.lean"
prerequisites:
  - "[[cosmic birefringence]]"
status: demo
aliases:
  - beta g phi
  - isotropic CB algebra
---

# Isotropic cosmic birefringence rotation

> **Lean:** `lean/CosmoProofs/Birefringence.lean`
> **Status:** demo — algebra of the *definition* of $\beta$. The QED / ALP origin of that formula is an input (Carroll 1998; vault note [[cosmic birefringence]]).

## Physics input (not proved here)

A homogeneous pseudoscalar $\phi$ coupled to photons as $\frac14 g_{\phi\gamma}\,\phi\, F\tilde F$ rotates linear polarization along a photon geodesic by an angle proportional to the change in $\phi$:

$$
\beta = \frac12 g_{\phi\gamma}\bigl(\phi(t_{\mathrm{obs}})-\phi(t_*)\bigr).
$$

Lean takes this as the **definition** of `beta gφγ φ_obs φ_star`.

## What Lean checks

**1. No rolling ⇒ no isotropic rotation** (`beta_of_constant`).

If $\phi(t_{\mathrm{obs}})=\phi(t_*)$, then $\Delta\phi=0$, so $\beta=0$.

**Proof.** $\tfrac12 g_{\phi\gamma}(\phi-\phi)=0$.

**2. Line-of-sight additivity** (`beta_add`).

Splitting the path at an intermediate time $t_m$,

$$
\beta(t_0,t_*)=\beta(t_0,t_m)+\beta(t_m,t_*).
$$

**Proof.** Telescoping difference:

$$
(\phi_0-\phi_*)=(\phi_0-\phi_m)+(\phi_m-\phi_*),
$$

then multiply by $\tfrac12 g_{\phi\gamma}$.

This is the trivial reason tomographic / two-epoch analyses can add rotation angles when $\phi$ is homogeneous.

**3. Sign of the coupling** (`beta_neg_coupling`).

$$
\beta[-g_{\phi\gamma}] = -\beta[g_{\phi\gamma}].
$$

**Proof.** Factor $-1$.

## What this demo is not

- Not Maxwell + ALP equations, not $\dot\phi$ from a potential, not $C_\ell^{EB}$.
- Not anisotropic $\beta(\hat n)$, dust $EB$, or calibration $\alpha$.
- A constant $\phi$ giving $\beta=0$ is a sanity check, not a constraint on $g_{\phi\gamma}$.

## Related

- [[cosmic birefringence]] — data, $\alpha$ vs $\beta$, anisotropic CB
- [[axion-fundamentals]]
- [[lean-proofs-index]]
