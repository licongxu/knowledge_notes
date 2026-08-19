---
title: Axion fundamentals — strong-CP, Peccei–Quinn, SSB & string axions
date: 2026-08-18
tags:
  - axion
  - particle_physics
  - string_theory
  - draft
source: "[[axion_cosmology_review]]"
prerequisites:
  - "[[axion-cosmology-intro]]"
  - "[[qcd-gtilde-total-derivative]]"
status: draft
aliases:
  - Strong-CP & Peccei-Quinn
  - PQ mechanism
  - QCD axion basics
---

# Axion fundamentals — strong-CP, Peccei–Quinn, SSB & string axions

> 中文版: [[axion-fundamentals-zh]]

> **Goal:** explain, at your current level, the four things referenced in [[axion-cosmology-intro]] — the strong-CP problem, the Peccei–Quinn (PQ) solution, how spontaneous symmetry breaking produces the axion, and what a string axion is — with the key equations.
> **Source:** [[axion_cosmology_review]] §2 (Models) + standard QCD-axion physics.
> **Prereq level:** vague SSB assumed; no string theory assumed.

> [!note] Reading level
> A *map*, not a derivation. Each mechanism is reduced to its physical idea + one or two equations. **⚠** marks a number to check against a reference before relying on it.

## Key ideas

- There is a **strong-CP problem**: QCD allows a CP-violating term controlled by $\bar\theta$, with no reason for it to be small — yet experiment forces $\bar\theta \lesssim 10^{-10}$.
- **Peccei–Quinn (1977)** solves it by making $\theta$ a *dynamical field* $a$ whose potential (from the QCD anomaly) bottoms out at $\bar\theta=0$.
- Making $\theta$ dynamical needs a **new global $U(1)$, $U(1)_{PQ}$**, that is **spontaneously broken** → its (pseudo-)Goldstone boson is the **axion**.
- Because $U(1)_{PQ}$ is only *approximately* a symmetry (broken by the anomaly), the axion is a **pseudo-Goldstone boson** with a small mass $m_a$.
- **Generalize:** drop the strong-CP motive → a generic light pseudoscalar with free $(m_a, f_a)$ = an **ALP**. String theory supplies a *landscape* of such fields.

## The strong-CP problem (the setup)

- QCD's gluon field strength $G^a_{\mu\nu}$ and its dual $\tilde G^{a\mu\nu}=\tfrac12\epsilon^{\mu\nu\rho\sigma}G^a_{\rho\sigma}$ let you form a total-derivative term:
$$\mathcal L_\theta = -\frac{g_s^2}{32\pi^2}\,\bar\theta\, G^a_{\mu\nu}\tilde G^{a\mu\nu}.$$
- $\bar\theta$ is physical — it mixes with the phase of the quark-mass matrix, $\bar\theta = \theta + \arg\det M_q$ — and it violates **P and CP**.
- It predicts a neutron electric dipole moment; experiment gives $|\bar\theta|\lesssim 10^{-10}$. **⚠ check the exact nEDM bound.**
- **The problem:** $\bar\theta$ is a dimensionless constant with no symmetry forcing it small; $\mathcal O(1)$ is "natural," so why is it $<10^{-10}$?

## The Peccei–Quinn solution

- **Idea:** let $\theta$ *relax* to zero. Add a global $U(1)_{PQ}$ acting on a scalar $\Phi$:
$$\Phi \to e^{i\alpha/f_a}\Phi, \qquad \Phi = \frac{f_a}{\sqrt2}\,e^{i a/f_a}.$$
- $U(1)_{PQ}$ is **anomalous under QCD**: the divergence of its current carries the topological density (schematic),
$$\partial_\mu j^\mu_{PQ}\;\propto\; m_a^2 f_a^2\,\sin(a/f_a)\;+\;\frac{g_s^2}{32\pi^2}\,G\tilde G.$$
- The PQ phase rotation acts as a **shift** on $a$ ($a\to a+c\,f_a$), so the *effective* CP-violating combination becomes field-dependent:
$$\bar\theta_{\rm eff}(a) = \theta + \arg\det M_q + \frac{a}{f_a}.$$
- QCD instantons generate a potential $V(a)$ whose minimum sits at $\bar\theta_{\rm eff}=0$ ⇒ $a$ **dynamically drives** $\bar\theta_{\rm eff}\to 0$. **Strong-CP is solved** at the price of one new light particle.

## SSB → the axion (your SSB refresher)

- Take a complex scalar with a **Mexican-hat** potential $V(|\Phi|)=-\mu^2|\Phi|^2+\lambda|\Phi|^4$, invariant under a *global* phase rotation $U(1)$.
- The vacuum $\langle\Phi\rangle=f_a/\sqrt2$ **picks one phase**, breaking the $U(1)$ spontaneously.
- Write $\Phi=\tfrac{f_a+a}{\sqrt2}\,e^{i\eta/f_a}$: the radial direction is a heavy scalar; the **angular direction $\eta$ is a massless Goldstone boson** (one massless mode per broken *global* generator).
- An *exact* global symmetry leaves that Goldstone massless. Here the symmetry is broken explicitly (by the anomaly), so it gains a **small mass** → a **pseudo-Goldstone boson** = the axion. **That is the whole "axion" in one sentence.**

## Three flavors (1-param → 2-param → landscape)

- **QCD axion — 1 parameter $f_a$.** Strong-CP fixes the physics; QCD sets the mass:
$$V_{\rm QCD}(a)\simeq m_a^2 f_a^2\big(1-\cos(a/f_a)\big), \qquad m_a f_a = \sqrt{\chi_{\rm top}} \simeq m_\pi f_\pi\,\frac{\sqrt{m_u m_d}}{m_u+m_d}$$
$$\Rightarrow\; m_a \simeq (5\text{–}6)\times10^{-6}\,\mathrm{eV}\left(\frac{10^{12}\,\mathrm{GeV}}{f_a}\right).$$
  Prototype Lagrangians: **PQWW** (minimal), **KSVZ**, **DFSZ** (the latter two differ in the axion–photon coupling via the heavy quarks' color/charge).
- **ALP — 2 parameters $(m_a, f_a)$.** Remove the strong-CP origin: a light pseudoscalar with an *independent* small mass and photon coupling; only $f_a$ sets the interaction strength.
- **String axion — a landscape.** Curl up 6 of the 10 string dimensions on a tiny internal space. The fields describing that space are **moduli** (scalars = size & shape) and **axions** (pseudoscalars, from integrating the antisymmetric string 2-form $B_2$ over the internal space's 2-cycles). A generic compactification has **many** (tens to hundreds) of these, each a light ALP with its own $(m_a,f_a)$.

## Derivation: the QCD axion mass (brief)

- QCD vacuum energy near the CP angle: $E_{\rm vac}(\bar\theta)=E(0)+\tfrac12\chi_{\rm top}\,\bar\theta^2+\cdots$, where $\chi_{\rm top}\equiv\left.\partial^2_{\bar\theta}E_{\rm vac}\right|_0$ is the **topological susceptibility**.
- The axion shifts the angle, $\bar\theta\to\bar\theta+a/f_a$; setting the bare $\theta=0$ gives the axion potential $V(a)=\tfrac12\chi_{\rm top}(a/f_a)^2=\tfrac12\frac{\chi_{\rm top}}{f_a^2}\,a^2$.
- Read off the quadratic coefficient: $m_a^2=\chi_{\rm top}/f_a^2\;\Rightarrow\;\boxed{\,m_a f_a=\sqrt{\chi_{\rm top}}\,}$.
- **ChPT (2-flavor):** $\chi_{\rm top}\simeq m_\pi^2 f_\pi^2\,\dfrac{m_u m_d}{(m_u+m_d)^2}\;\Rightarrow\;m_a f_a\simeq m_\pi f_\pi\,\dfrac{\sqrt{m_u m_d}}{m_u+m_d}\approx(5\text{–}6)\times10^{15}\,\mathrm{eV}^2$.
- ⚠ 2-flavor *chiral-limit* result — the 3-flavor / lattice value fixes the precise number. Note $\chi_{\rm top}\to0$ as $m_{u,d}\to0$ (axion massless in the chiral limit), consistent with it being a *pseudo*-Goldstone.

## Main equations (cheat sheet)

$$\mathcal L_\theta=-\frac{g_s^2}{32\pi^2}\bar\theta\,G\tilde G,\qquad \bar\theta=\theta+\arg\det M_q$$
$$\bar\theta_{\rm eff}(a)=\theta+\arg\det M_q+\frac{a}{f_a}\;\to\;0\quad(\text{axion relaxes to }\bar\theta_{\rm eff}=0)$$
$$m_a f_a=\sqrt{\chi_{\rm top}}\simeq m_\pi f_\pi\,\frac{\sqrt{m_u m_d}}{m_u+m_d}$$

## Physical interpretation

- The axion *is* the would-be Goldstone of PQ breaking; its small mass is the anomaly "leaking" in. Light but not massless.
- **Why the ULA window must be an ALP, not the QCD axion:** $m_a\propto f_a^{-1}$ gives $m_a\sim10^{-5}$ eV only at $f_a\sim10^{12}$–$10^{13}$ GeV. Pushing $f_a$ to $10^{18}$+ GeV (needed for $m_a\lesssim10^{-18}$ eV) is beyond the Planck scale, and the QCD potential no longer sets $m_a$. So the ultralight fields in $10^{-33}\!\lesssim m_a\!\lesssim\!10^{-18}$ eV are **ALPs** with an independent mass — exactly why the ALP is 2-parameter. (Ties back to [[axion-cosmology-intro]].)
- The *same* anomaly structure that gives strong-CP relief also couples $a$ to photons — the reason axions/ALPs are CMB-probeable.

## Forward link: the axion–photon coupling

$$\mathcal L\supset -\frac14\,g_{a\gamma}\,a\,F_{\mu\nu}\tilde F^{\mu\nu}=g_{a\gamma}\,a\,\vec E\!\cdot\!\vec B,$$
with $g_{a\gamma}\sim \dfrac{\alpha}{2\pi f_a}\times(\text{charge factor})$ (model-dependent). **This is the coupling that drives [[cosmic birefringence]]** — a time/spatially varying $a$ rotates CMB polarization. Covered in Marsh §9.9 and [[birefringence_p18]].

## Open questions

- 3-flavor correction to $\chi_{\rm top}$ (strange-quark contribution) and the precise lattice value.
- KSVZ vs DFSZ: how the heavy-quark charges change $g_{a\gamma}$.
- Why are the string axions *light* — what sets/stabilizes the moduli masses?

## Pitfalls

- **Pseudo- vs. Goldstone:** the axion is *pseudo* (small mass from the anomaly), not an exact massless Goldstone.
- **Don't extend** $m_a\propto f_a^{-1}$ into the ULA regime — different mass source (see interpretation).
- **$f_a$ vs $a$:** $f_a$ is a *scale* (VEV, sets couplings); $a$ (or Marsh's $\phi$) is the *field*.

## Related

- [[qcd-gtilde-total-derivative]] — the QCD background this note assumes (field strength, dual, $G\tilde G$ total derivative, $\theta$-term & topology)
- [[axion-cosmology-intro]] — the intro this note supports
- [[cosmic birefringence]] — the downstream CMB application
- [[string theory axions]] — the rigorous string-theory side
- [[EFT of large-scale structure]]
