---
title: Standard Model refresher — a one-sitting map of the SM
date: 2026-08-18
tags:
  - standard_model
  - electroweak
  - qcd
  - draft
source: "[[SM_david_tong]]"
prerequisites:
  - "[[qcd-gtilde-total-derivative]]"
status: draft
aliases:
  - SM overview
  - SM cheat sheet
---

# Standard Model refresher — a one-sitting map of the SM

> 中文版: [[standard-model-refresher-zh]]

> **Goal:** refresh, in one sitting, the architecture of the Standard Model taken ~3 years ago — gauge group, content, Lagrangian, Higgs mechanism — with just enough math to remind how it fits together. A *map*, not a derivation; deep dives are linked, not done.
> **Source:** [[SM_david_tong]] — David Tong, *The Standard Model*, Cambridge Part III. Cited: §0 (intro), §5.1 (structure), §5.2 (EWSB), §3 (QCD), §6 (flavour), §7 (neutrinos).
> **Companion note:** [[qcd-gtilde-total-derivative]] covers the QCD $\theta$-term side this one only points at.

## In one paragraph

The SM is a **chiral gauge theory** with group $G = SU(3)_c \times SU(2)_L \times U(1)_Y$ acting on **three generations of fermions plus one Higgs doublet** $H$. The strong force is the unbroken $SU(3)$ (asymptotically free, confining); the weak and electromagnetic forces are $SU(2)\times U(1)$, spontaneously broken by the Higgs vev $v \approx 246$ GeV, leaving an unbroken $U(1)_{EM}$ (photon) plus massive $W^\pm, Z$. All fundamental particle masses come from that vev (plus the QCD scale $\Lambda_{\rm QCD}$ for hadrons). The Lagrangian is *determined by its symmetries*: "write down all marginal and relevant terms" that are Lorentz- and gauge-invariant (Tong §5.1.4) — and there aren't many. About 19 free parameters (Tong §0: "a couple of dozen"), every one measured except where noted.

## The gauge group (Tong eq. 5.1)

$$G = U(1)_Y \times SU(2) \times SU(3)$$

| factor | gauge bosons | role | status |
|---|---|---|---|
| $SU(3)_c$ | 8 gluons $G^a_\mu$ | strong force; rotates quark **color** | unbroken; confining, $\alpha_s(M_Z)\approx 0.12$ (Tong 5.69) |
| $SU(2)_L$ | 3 bosons $W^A_\mu$ | weak isospin; acts **only on left-handed** fermions (that's the $L$) | broken by Higgs |
| $U(1)_Y$ | 1 boson $B_\mu$ | **hypercharge — not electromagnetism**; $U(1)_{EM}$ emerges after EWSB (Tong 5.56) | broken (mixed into $Z$) |

- **Electric charge:** $Q = T_3 + \tfrac{Y}{2}$ (textbook convention; see the convention pitfall below).
- Couplings: $g_s$ (SU(3)), $g$ (SU(2)), $g'$ (U(1)).
- Why this exact product? Empirically, plus anomaly cancellation (below) severely constrains it; Tong §5.1.6 discusses how much of it is forced.

## The matter content (Tong eq. 5.2, one generation)

Written as $(R_{SU(2)}, R_{SU(3)})_{Y}$, textbook $Y$:

| field | content | representation | $Y$ |
|---|---|---|---|
| $Q_L = \begin{pmatrix}u_L\\ d_L\end{pmatrix}$ | quark doublet | $(2, 3)_{1/3}$ | $+\tfrac13$ |
| $u_R$ | | $(1, 3)_{4/3}$ | $+\tfrac43$ |
| $d_R$ | | $(1, 3)_{-2/3}$ | $-\tfrac23$ |
| $L_L = \begin{pmatrix}\nu_L\\ e_L\end{pmatrix}$ | lepton doublet | $(2, 1)_{-1}$ | $-1$ |
| $e_R$ | | $(1, 1)_{-2}$ | $-2$ |
| $H$ | Higgs doublet | $(2, 1)_{+1}$ | $+1$ |
| $\nu_R$ | *(not in the minimal SM)* | $(1,1)_0$ — a gauge singlet ("sterile") | 0 |

- **15 Weyl fermions per generation** counting color: $Q_L$ has $2\times 3 = 6$, plus $2 + 3 + 3 + 1$ (Tong §5.1); ×3 generations. Tong writes the whole theory in a Weyl basis — "right-handed" fields are independent left-handed fields (e.g. $u_R$); textbook courses instead use Dirac spinors + h.c. Same physics.
- **Only the left-handed fields sit in SU(2) doublets** — the chirality. That is why no gauge-invariant fermion mass terms exist before the Higgs: "all the fermions in the SM are *naturally* massless" (Tong §5.1.2).
- **Three generations**, flavour index $i = 1,2,3$ — "for reasons that remain mysterious" (Tong §5.1.3). The Yukawa hierarchies ($m_e \sim 0.5$ MeV $\ll m_b \sim 4$ GeV $\ll m_t \sim 173$ GeV; Tong Table 1) are among the SM's biggest unsolved puzzles ("a jigsaw puzzle", §0; §6 flavour).

## The Lagrangian (Tong §5.1.4, eq. 5.23)

$$\mathcal L_{SM} = \mathcal L_{gauge} + \mathcal L_{fermi} + \mathcal L_{Higgs} + \mathcal L_{Yuk}$$

- **Gauge kinetic terms** (eq. 5.24): $\mathcal L_{gauge} = -\tfrac14 B_{\mu\nu}B^{\mu\nu} - \tfrac12 \mathrm{Tr}\, W_{\mu\nu}W^{\mu\nu} - \tfrac12 \mathrm{Tr}\, G_{\mu\nu}G^{\mu\nu}$ (field strengths of the three factors; $G_{\mu\nu}$ is the QCD one in [[qcd-gtilde-total-derivative]]).
- **Fermion kinetic terms**: $\bar\psi i\gamma^\mu D_\mu \psi$ with the **covariant derivative**
$$D_\mu = \partial_\mu - i g_s G^a_\mu T^a - i g\, W^A_\mu \frac{\tau^A}{2} - i g'\,\frac{Y}{2}\, B_\mu$$
  (e.g. $D_\mu Q_L$ picks up all three couplings, Tong eq. 5.26).
- **Higgs**: $\mathcal L_{Higgs} = (D_\mu H)^\dagger(D^\mu H) - V(H)$, $V = -\mu^2 H^\dagger H + \lambda (H^\dagger H)^2$ (eq. 5.27); the potential's ground state has $H^\dagger H = v^2/2$ (eq. 5.42).
- **Yukawa terms** (eqs. 5.14–5.15, one generation):
$$\mathcal L_{Yuk} = -y_u\,\overline{Q}_L\,\widetilde H\, u_R - y_d\,\overline{Q}_L\, H\, d_R - y_e\,\overline{L}_L\, H\, e_R + \mathrm{h.c.}, \qquad \widetilde H \equiv i\sigma_2 H^* = \epsilon^{ab}H_b^\dagger$$
  $SU(2)$ is special: $2\otimes 2 = 3\oplus 1$ with the **pseudoreal** fundamental ($2 \cong \overline{2}$), so singlets can be formed two ways — with a dagger or with $\epsilon_{ab}$ (that's why $\widetilde H$ exists and why $u_R$ couples to $H^\dagger$ while $d_R$ couples to $H$).
- **Free parameters** live only here: $g_s, g, g'$, $v$, $\lambda$, and the Yukawa couplings (→ 12 fermion masses + CKM mixings after EWSB).

## Electroweak symmetry breaking (Tong §5.2)

- **The vev:** $\langle H\rangle = \frac{1}{\sqrt2}\begin{pmatrix}0\\ v\end{pmatrix}$ (eq. 5.42), with $v \approx 246$ GeV (Tong 5.53 quotes $\approx 250$; precisely $v = (\sqrt2\,G_F)^{-1/2} = 246.22$ GeV). $v$ is the **only dimensionful parameter** of the SM Lagrangian.
- **The Higgs mechanism:** expand $H = e^{i\xi^A T^A}\frac{1}{\sqrt2}\begin{pmatrix}0\\ v+h\end{pmatrix}$ (eq. 5.43): the three phases $\xi^A$ are **eaten** by $W^1, W^2, Z$ (unitary gauge), leaving one real scalar $h$ — the Higgs boson, $m_h = \sqrt{2\lambda}\,v \approx 125$ GeV (eq. 5.46; discovered at CERN in 2012, announced 2013).
- **Gauge-boson masses** (from $|D_\mu\langle H\rangle|^2$):
$$M_W = \frac{gv}{2} \approx 80.4\ \mathrm{GeV}\ (5.48), \qquad M_Z = \frac{v}{2}\sqrt{g^2+g'^2} \approx 91.2\ \mathrm{GeV}\ (5.51), \qquad M_\gamma = 0$$
  with the model prediction $M_W = M_Z\cos\theta_W < M_Z$ (eq. 5.52, observed).
- **The $Z$–photon mixing** (eqs. 5.49–5.50): $\cos\theta_W = \dfrac{g}{\sqrt{g^2+g'^2}}$,
$$Z_\mu = \cos\theta_W\, W^3_\mu - \sin\theta_W\, B_\mu, \qquad A_\mu = \sin\theta_W\, W^3_\mu + \cos\theta_W\, B_\mu$$
  The vev is invariant under the generator combination $Q = T_3 + Y/2$ — the **unbroken $U(1)_{EM}$** (Tong 5.59, in his convention): $U(1)_Y \times SU(2) \to U(1)_{EM}$ (eq. 5.56).
- **The electromagnetic coupling:** $e = g\sin\theta_W = g'\cos\theta_W$ (eq. 5.62), $\alpha = e^2/4\pi \approx 1/137$; $\sin^2\theta_W \approx 0.223$ (Tong 5.55, at $\mu = M_Z$). The $W^\pm = (W^1 \mp iW^2)/\sqrt2$ carry electric charge $\pm 1$ (eq. 5.65); $Z$, $h$ are neutral.
- **Fermion masses** (eq. 5.79): inserting the vev in the Yukawa terms gives
$$m_X = \frac{y_X v}{\sqrt2}, \qquad X = u, d, e\ \ (\nu\ \text{if}\ \nu_R\ \text{exists})$$
  — every fundamental fermion mass is $v$ times a dimensionless Yukawa coupling. (If $\nu_R$ doesn't exist, $\nu_L$ is a massless Weyl fermion in the minimal SM — but oscillations show neutrinos have mass; see "missing pieces".)

## The non-trivial facts (what makes the SM a *theory*)

1. **Anomaly cancellation is a consistency condition, and the content is locked by it** (Tong §5.1.1). A chiral gauge theory that fails its anomaly checks is simply inconsistent. The SM passes all of them:
   - $SU(3)^3$: left = right = 2 (count the $Q_L$ doublet as two) ✓ (eq. 5.6)
   - **Witten $SU(2)$ anomaly**: need an *even* number of SU(2) doublets — $3$ (from $Q_L$, counting color) $+ 1$ ($L_L$) = 4 ✓. "The theory doesn't make sense with $Q_L$ alone: we must also have $L_L$" — quarks and leptons are tied together.
   - $U(1)^3$: $-9/2 = -9/2$ ✓ (5.8); $SU(2)\times U(1)$: $3\times\frac16 - \frac12 = 0$ ✓ (5.10); $SU(3)\times U(1)$: $2\times\frac16 = \frac23 - \frac13$ ✓ (5.11); gravity ✓ (5.12).
   - Consequence: "the quarks, electron and neutrino are **unified by the need for mathematical consistency**… if you remove one of them, the delicate cancellations fail" (Tong §5.1.1). With the representation content fixed, the only anomaly-free hypercharge assignment is (up to rescaling) the one we inhabit → e.g. charge quantization: the proton's charge is *predicted* to be the electron's opposite.
2. **QCD: asymptotic freedom + confinement** (Tong §3, §5.2.2). One-loop beta function $b_0 = \frac{11}{3}N_c - \frac{2}{3}N_f - \frac{1}{6}N_s$ (eq. 5.67): $b_{strong} = 7 > 0$ → $\alpha_s$ decreases in the UV (perturbative at high energy) but the force grows in the IR → confinement + chiral symmetry breaking at $\Lambda_{\rm QCD}$. **The proton mass is mostly $\Lambda_{\rm QCD}$, not the Higgs**: "the claim that the Higgs is responsible for all mass is… a lie" (Tong §5.2.3). (Same QCD scale sets the axion mass → [[axion-fundamentals]].)
3. **The weak force is weak because of $M_W$, not because of $g$**: $\alpha_W = g^2/4\pi \approx 1/30$ is ~5× bigger than $\alpha$! Decay rates are small because $W/Z$ are heavy (Tong §5.2.2).
4. **Maximal parity violation:** $SU(2)_L$ acts only on LH fields → charged weak currents are V−A.
5. **What is *missing* from the SM** (its boundary — the starting points of current research):
   - **Neutrino masses** (minimal SM: none; real world: $m_\nu \neq 0$ — seesaw / dimension-5 operator; Tong §7).
   - **Gravity, dark matter, the baryon asymmetry** (electroweak instantons/sphalerons violate $B+L$ — 't Hooft & Witten anomalies, Tong §4.1, §4.3).
   - **The strong-CP angle $\theta$** — allowed by the Lagrangian's power counting, forbidden by experiment; solved (in the standard story) by the axion: [[qcd-gtilde-total-derivative]] → [[axion-fundamentals]].
   - **Flavour**: why 3 generations, why the Yukawa hierarchy (Tong §6).

## Cheat sheet

$$G = SU(3)_c \times SU(2)_L \times U(1)_Y, \qquad Q = T_3 + \tfrac{Y}{2}$$
$$\langle H\rangle = \frac{1}{\sqrt2}(0, v)^T,\quad v \approx 246\ \mathrm{GeV} \qquad U(1)_Y\times SU(2) \to U(1)_{EM}$$
$$M_W = \frac{gv}{2}\approx 80.4,\quad M_Z = \frac{v}{2}\sqrt{g^2+g'^2}\approx 91.2,\quad m_h = \sqrt{2\lambda}\,v\approx 125\ \ \ \ [\mathrm{GeV}]$$
$$e = g\sin\theta_W = g'\cos\theta_W,\quad \sin^2\theta_W \approx 0.223,\quad \alpha \approx 1/137 \qquad m_f = \frac{y_f v}{\sqrt2}$$
$$\mathcal L_{SM} = \underbrace{-\tfrac14 B^2 - \tfrac12\mathrm{Tr}\,W^2 - \tfrac12\mathrm{Tr}\,G^2}_{gauge} + \bar\psi i\gamma^\mu D_\mu \psi + |D H|^2 - V(H) - \left(y_u \bar Q_L \widetilde H u_R + y_d \bar Q_L H d_R + y_e \bar L_L H e_R + \mathrm{h.c.}\right)$$

## Pitfalls

> [!warning] Conventions & classic confusions
> - **Hypercharge:** this note uses the textbook $Q = T_3 + Y/2$ with $Y_{Q_L} = +\tfrac13$, $Y_H = +1$. **Tong's notes use $Q = T_3 + Y$** (his eqs. 5.59–5.60) with *half* the hypercharge values: $Y_{Q_L} = +\tfrac16$, $Y_{u_R} = +\tfrac23$, $Y_H = +\tfrac12$, and $D_\mu \supset -i g' Y B_\mu$. Same physics — check which book you're reading before comparing numbers.
> - **$v$ vs 174 GeV:** $v \approx 246$ GeV is the VEV parameter; $v/\sqrt2 \approx 174$ GeV is what sits in $\langle H\rangle$ and what some books quote as "the Higgs scale".
> - **"The Higgs gives us all our mass" — a lie** (Tong's words): only fundamental particles' masses; the proton/neutron mass is mostly $\Lambda_{\rm QCD}$.
> - **Weyl vs Dirac:** Tong's table has 15 Weyl fermions *per generation* (color counted); textbook courses list 4 Dirac fermions + 1 Weyl per generation. Don't "find a missing field".
> - **$\widetilde H$ vs $H^\dagger$:** $\widetilde H = i\sigma_2 H^*$ transforms as a doublet (pseudoreality of SU(2)); the $u_R$ Yukawa uses it.
> - **The SM couplings run but don't quite unify** at one loop (Tong §5.2.2 shows $\alpha_s$ and $\alpha_w$ converging); precise unification needs physics beyond the SM — do not cite a unification scale from the SM alone.
> - **$\theta$ vs $\bar\theta$** (strong CP): see [[qcd-gtilde-total-derivative]] — the Lagrangian above hides the $\theta G\tilde G$ term on purpose, because it is the one place the "write down all terms" game has a subtlety.

## Open questions

- Neutrino mass mechanism / existence of $\nu_R$ (Tong §7) — connects to the dimension-5 Weinberg operator.
- Flavour: the origin of the three generations and the Yukawa hierarchy (Tong §6); Wolfenstein parameterisation of the CKM.
- The origin and size of $v$ (hierarchy/naturalness); Higgs vacuum metastability at high scales (beyond Tong's scope — check).
- The strong-CP problem: fully covered in the vault → [[qcd-gtilde-total-derivative]], [[axion-fundamentals]].

## Related

- [[qcd-gtilde-total-derivative]] — the QCD field strength / $\theta$-term deep dive (companion note)
- [[axion-fundamentals]] — the strong-CP solution this SM hosts
- [[axion-cosmology-intro]]
- [[cosmic birefringence]] — downstream application (axion–photon coupling)
- [[SM_david_tong]] — §0, §3, §5, §6, §7
