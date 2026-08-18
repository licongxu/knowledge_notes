---
title: Cosmic birefringence — state of the field (2026-08) + project map
date: 2026-08-18
tags:
  - cmb_birefringence
  - cmb
  - axion
  - parity_violation
  - draft
source: "[[birefringence_p18]] [[birefringence_tomographic]] [[anisotropic_birefringence_Bmodes]] [[polarized_cmb_physics]] [[axion_cosmology_review]] + arXiv SOTA sweep 2024-2026-08"
prerequisites:
  - "[[CMB polarization]]"
  - "[[axion-fundamentals]]"
  - "[[qcd-gtilde-total-derivative]]"
status: draft
aliases:
  - cosmic birefringence
  - CB
---

# Cosmic birefringence (CB)

> A time-varying pseudoscalar $\phi$ coupled to photons via $-\frac{g}{4}\phi\,F_{\mu\nu}\tilde F^{\mu\nu}$ rotates the CMB polarization by an angle $\beta$. In parity-even $\Lambda$CDM the odd-parity spectra $C_\ell^{EB}, C_\ell^{TB}$ vanish; CB (or a miscalibration $\alpha$) turns them on. Planck 2018 saw a ~3σ excess; **Aug 2026: ACT+Planck joint analysis claims** $\beta=0.277^\circ\pm0.057^\circ$ **at 4.8σ** — a same-sign excess across Planck/ACT, but systematics (dust $EB$, angle calibration) not yet fully audited. Anisotropic CB: not detected, $A_{CB}\lesssim10^{-4}$. Live question: if real, is $\phi$ dark energy, dark matter, EDE, or defects?
>
> **Sources:** [[birefringence_p18]] (M&K 2021), [[birefringence_tomographic]] (Nakatsuka+ 2022), [[anisotropic_birefringence_Bmodes]] (Lonappan+ 2025), [[polarized_cmb_physics]] (Komatsu review), [[axion_cosmology_review]] §9.9 (Marsh); arXiv IDs inline (2024-2026-08 sweep; 2026 measurements verified against abstracts).

## 1. State of the field

### Isotropic $\beta$ (2026-08)

| dataset | $\beta$ (deg) | sig. | note |
|---|---|---|---|
| WMAP 2009 | $\alpha+\beta=-0.36\pm1.24$ | — | needs ground calibration to split $\alpha,\beta$ |
| Planck 2013 | $0.31\pm0.05$ (stat) | ~2σ stat | $\sigma_{\rm syst}(\alpha)=0.28^\circ$ dominated |
| POLARBEAR | $-0.61\pm0.22$ | ~2.8σ | opposite sign (quoted in [[birefringence_p18]]) |
| **Planck 2018 PR3** ([[birefringence_p18]]) | $0.35\pm0.14$ | 2.4σ | joint $\alpha_\nu(\nu)+\beta$ fit, CMB+foreground |
| Planck 2018 (arXiv:2201.07682) | $\approx0.3$ | ~3σ | the "3σ hint" |
| Planck PR4 (arXiv:2507.22109) | $0.32\pm0.12$ | 2.7σ | field-level hybrid E-B ILC |
| Planck PR4 (arXiv:2507.16714) | $0.30\pm0.05$ | — | no scale dependence $\beta(\ell)$ |
| **ACT DR6** (arXiv:2509.13654) | $0.215\pm0.074$ | 2.9σ | independent, same sign |
| SPIDER+Planck+ACT (arXiv:2510.25489) | $\alpha+\beta$ | ~7σ | total effective rotation |
| **ACT+Planck** (arXiv:2608.06480) | $0.277\pm0.057$ | **4.8σ** | 3.5σ dust-excluded; $\beta=0$ needs dust model *and* priors to fail |

### Anisotropic $\beta(\hat n)$ — null

| analysis | limit |
|---|---|
| POLARBEAR 4-pt (arXiv:2001.10465); Planck (arXiv:2401.11973, 2502.07654) | consistent with 0 |
| SPTpol exact, no thin-LSS (TN24, arXiv:2404.13771) | thin-LSS **overestimates** $C_\ell^{BB}$ ~10× ($\ell\lesssim10$), 2× ($\ell\gtrsim100$) |
| 4-exp combo ([[anisotropic_birefringence_Bmodes]]) | $A_{CB}<1.0\times10^{-4}$ (95%); best-fit $0.42^{+0.40}_{-0.34}\times10^{-4}$ |
| **SPT-3G** (arXiv:2510.07928) | $A_{CB}<1.2\times10^{-4}$; $<0.53\times10^{-4}$ w/ lensing priors |
| BICEP/Keck XXI (arXiv:2603.06812) | first $\beta(\ell)$-step limits, $g=0.11\pm0.37$ (68%) |
| delensing (arXiv:2503.04708) | +30% before anisotropic fits |

### Forecasts

| experiment | status | CB sensitivity |
|---|---|---|
| BICEP/Keck | BK18 analyzed | on-sky $\sim0.078^\circ$ (arXiv:2410.12089, 2510.13032) |
| ACT | DR6 | $0.074^\circ$ (68%) |
| Simons Observatory | first light 2024 | calibr. to $0.10^\circ$ (arXiv:2606.11300); high-$\ell$ EB shape |
| **LiteBIRD** | launch ~2032 ⚠ | $0.3^\circ$ at **5-13σ** (total ~0.02°; arXiv:2503.22322); reionization bump |
| CMB-S4 | first light ~2027 | $\sim1\,\mu$K-arcmin; $m_\phi$ determined **independent** of $\alpha$ |
| AliCPT-1 | ⚠ | $0.09^\circ$ (1 yr) $\to$ $0.026^\circ$ (4 yr) (arXiv:2510.21221) |

**Bottom line (2026):** signal at ~5σ by authors' count; the systematics audit is the near-term question; anisotropic CB + cross-correlations + mass tomography are the clean new-result territory.

## 2. Physics

### 2.1 Coupling → rotation

$$\omega_\pm = k\left(1\mp\frac{g}{2k}\dot\phi\right)\ \ \text{(WKB)}\qquad\Rightarrow\qquad \beta = \frac{g}{2}\int_{t_{\rm LSS}}^{t_0}dt\,\dot\phi = \frac{g}{2}\big[\phi(t_0)-\phi(t_{\rm LSS})\big]$$

- **Total derivative:** $g\phi F\tilde F = g\,\partial_\mu(\phi K^\mu_{\rm EM})$ — a constant $\phi$ does nothing; only $\dot\phi$ or $\nabla\phi$ matters. Same logic as $G\tilde G$ in QCD → [[qcd-gtilde-total-derivative]].
- **Frequency independence** discriminates the mechanism:

| $\beta(k)$ | mechanism |
|---|---|
| const | CS coupling of a pseudoscalar (or gyromagnetic DM in a B-field — a mimic) |
| $\propto\nu^{-2}$ | Faraday rotation (IGM/primordial B-fields) |
| $\propto k^n$, $n=1,2$ | Lorentz/CPT violation (quantum gravity); Planck limits $n$ |

- **Conventions:** $\beta>0$ = clockwise (CMB PA convention); factors differ between $g/2$ (Nakatsuka), $\alpha/2f$ (Komatsu), $g$ (Marsh) — state yours. $g_{a\gamma}\sim\frac{\alpha}{2\pi f_a}\times$(charge factor) → [[axion-fundamentals]].

### 2.2 Isotropic rotation: parity-odd spectra

$$C_\ell^{EB} = \tfrac12\sin(4\beta)\big(\tilde C_\ell^{EE}-\tilde C_\ell^{BB}\big),\qquad C_\ell^{EE} = \cos^2 2\beta\ \tilde C_\ell^{EE}+\sin^2 2\beta\ \tilde C_\ell^{BB}$$

- $C_\ell^{EB}, C_\ell^{TB}$ are **odd-parity** — vanish in any parity-even model; clean new-physics channels (dust can in principle make parity-violating spectra: arXiv:2408.06214).
- Rotation makes $EB$ only if $\tilde C_\ell^{EE}\neq\tilde C_\ell^{BB}$ (E-dominated scalar polarization at recombination → $EB$ is the workhorse; reionization is $TE$-dominated → $TB$).
- **Washout:** if $\beta$ oscillates inside the LSS thickness the line-of-sight integral cancels → significant CB only for $m\lesssim3H_{\rm dec}\approx10^{-28}$ eV (Marsh §9.9).
- **Calibration vs physics:** the instrumental angle error $\alpha$ is indistinguishable from isotropic $\beta$ in $C_\ell^{EB}$ alone. Break it with (1) frequency dependence (foregrounds see $\alpha_\nu$ only — [[birefringence_p18]]), (2) $\ell$-shape (tomography, §4), (3) field-level maps (arXiv:2507.22109).

### 2.3 Anisotropic rotation: B-modes from E-modes

$$C_\ell^{BB}\big|_{CB} = 4\sum_{\ell'L}\frac{(2\ell'+1)(2L+1)}{4\pi}
\begin{pmatrix}\ell & L & \ell'\\ 4 & 0 & -2\end{pmatrix}^{2}
C_{\ell'L}^{EE}\,C_L^{\alpha\alpha},\qquad
p_{\ell L\ell'}=\tfrac{1-(-1)^{\ell+L+\ell'}}{2}\ (\text{odd-parity sectors only})$$

- Rotation map $\alpha(\eta,\hat n)=-\frac{g}{2}\delta\phi(\eta,\chi\hat n)$; $C_L^{\alpha\alpha}\simeq2\pi A_{CB}/[L(L+1)]$, $A_{CB}\equiv(\frac{g}{2})^2(\frac{H_I}{2\pi})^2[\frac{k^2}{(2\pi)^2}P_\phi]$ ⚠ pivot convention: check TN24.
- Use the **exact** (no-thin-LSS) spectrum (TN24, arXiv:2404.13771; code `biref-aniso-bb`, analysis `github.com/antolonappan/bbCAB`); joint MAP reconstruction of birefringence+lensing+reionization emerging (arXiv:2503.03682).

### 2.4 Sources & mass window

| source | $m_\phi$ / character | signature |
|---|---|---|
| DE-like ULA | $\lesssim10^{-33}$ eV | $\beta$ from reionization **and** recombination; bump max at $m\sim10^{-32}$; $|\Delta\beta|<1.4\times10^{-2}$ rad (Marsh, ⚠ units) |
| DM-like ULA | $10^{-32}$-$10^{-30}$ eV | reduced/reshaped low-$\ell$; **washout** for $m\gtrsim10^{-28}$ eV; non-linear clustering incompatible with static signal (arXiv:2408.08063) |
| High-mass ALP | $\gtrsim10^{-28}$ eV | oscillates during recombination → high-$\ell$ peak **shift** ($D_A/r_s$), sign flip ([[birefringence_tomographic]]) |
| Axion/ALP EDE | early evolving | CB **and** $H_0$ tension (arXiv:2408.09521, 2601.13624, 2605.24341) |
| Domain walls/defects | topological | isotropic + anisotropic; GW bg (arXiv:2312.14104, 2503.18417, 2605.11065) |
| Multi-field axiverse | many | superposition relaxes washout (arXiv:2306.16355, 2512.21888) |
| Oscillating ALP, asymmetric $V$ | recomb. oscillation | large $EB$ despite DM-like mass (arXiv:2407.14162) |

## 3. Systematics & degeneracies

- **Dust EB:** the 4.8σ claim = joint likelihood with a dust-EB model + instrumental priors; dust-excluded still 3.5σ (arXiv:2608.06480). Independent: Planck PR4 field-level 2.7σ "robust to foregrounds".
- **Calibration:** ground-based $\alpha$ priors from optics models; Planck $\sigma_{\rm syst}=0.28^\circ$ (old dominant term); BICEP3 on-sky $0.078^\circ$; SO-SAT cross-calibration $0.10^\circ$.
- **Branch ambiguity:** $C_\ell^{EB}$ fixes $\sin4\beta$, $C_\ell^{EE}$ fixes $\cos^2 2\beta$ → $\beta$ only modulo $\pi/2$ + sign from CMB $EB$ alone; broken partially by $TB$, anisotropic CB, $\ell$-shape (arXiv:2405.15538). **State your branch.**
- **Don't average** 0.35/0.32/0.30/0.277° — different releases/masks/priors; needs a joint likelihood.

## 4. Tomography: DE or DM? ([[birefringence_tomographic]], arXiv:2203.08560)

Two visibility peaks (recombination $z\approx1090$, reionization $z\approx7$) → the $\ell$-shape of $C_\ell^{EB}$ encodes *when* $\phi$ evolved:

$$C_\ell^{EB}=\tfrac12\Big[\sin4\beta_{\rm rec}\,\tilde C_\ell^{E_{\rm rec}E_{\rm rec}}+\sin4\beta_{\rm rei}\,\tilde C_\ell^{E_{\rm rei}E_{\rm rei}}+\sin2(\beta_{\rm rei}+\beta_{\rm rec})\,\tilde C_\ell^{E_{\rm rei}E_{\rm rec}}\Big]$$

$$\beta_\ell^{(\rm eff)}=\tfrac14\arcsin\!\Big(\frac{2x_\ell}{1+x_\ell}\frac{C_\ell^{EB}}{C_\ell^{EE}}\Big),\quad x_\ell=\frac{\ell}{2(1+\ell)};\qquad \text{low }\ell\to\text{ reionization},\ \ \text{high }\ell\to\text{ recombination}$$

- Even $\beta_{\rm rei}=0$ leaves a small bump (3rd term, often overlooked).
- **Critical masses:** $m_\phi\gtrsim10^{-32}$ eV → bump/high-$\ell$ ratio changes; $m_\phi\gtrsim10^{-28}$ eV → peak shift + sign flip.
- **Forecasts:** LiteBIRD: lower bound $m_\phi\lesssim10^{-28}$ eV from shape, ~independent of $\alpha$ prior; confirmed bump **rules out DE**. SO/CMB-S4: upper bounds; CMB-S4 determines $m_\phi$ precisely, independent of $\alpha$. Satellite+ground complementary.
- 2026: SBI verdict with current data (arXiv:2602.12019). Limits: $\Omega_\phi h^2\lesssim0.006$ (not in Friedmann), fixed cosmology, single homogeneous field, no lensing of $C_\ell^{EB}$, no anisotropy in the Boltzmann.

## 5. If $\beta\approx0.3^\circ$ is real

Scale: $\beta\approx5\times10^{-3}$ rad → $g\,\Delta\phi\sim10^{-2}$ → for $g_{a\gamma}\sim\alpha/2\pi f_a$: $f_a\ll10^{13}$-10$^{14}$ GeV unless radian misalignment. CB bound $\sim$ same as DM-abundance bound from temperature (Marsh §9.9), same $(f_a,m_a)$ region as LSS.

| model | status |
|---|---|
| DE-like single field | hardest: must evolve reionization→today, subdominant, no washout (arXiv:2408.08063); option: $w\neq-1$ dynamical axion (arXiv:2503.18924) |
| EDE + $H_0$ tension | active stress-testing (arXiv:2408.09521, 2601.13624, 2605.24341); CB can also mimic/relieve BAO-CMB tension (arXiv:2506.22999) |
| Domain walls | isotropic+anisotropic; swampland discriminator (arXiv:2503.18417, 2607.27318) |
| Exotic | 3-form (arXiv:2608.05296), vacuum interfaces (arXiv:2605.11065), CP-violating matter coupling (arXiv:2311.03536) |
| Null | 4.8σ is a claim, not a confirmed effect; "unresolved systematics" (authors' words) |

## 6. Project ideas (feasibility → impact)

| # | idea | data / tools | why now |
|---|---|---|---|
| 1 | **Systematics audit of 4.8σ**: dust-$EB$ templates (arXiv:2408.06214), $\alpha$ priors, map vs harmonic space (arXiv:2502.07654), $n\pi/2$ branch | Planck PR4 NPIPE + ACT DR6; NaMaster/CAMB/emcee | at threshold, every $\sigma$ matters; clean confirm/rule-out paper |
| 2 | **Tomography verdict with 2025-26 data**: bump/high-$\ell$ ratio, $m_\phi$ in $10^{-32}$-10$^{-28}$ eV, SBI DE-vs-DM (template arXiv:2602.12019) | same + modified CLASS (Boltzmann+$\phi$ EoM) | 2022 forecast, data improved 2-3×; verdict not yet done on current data |
| 3 | **Anisotropic CB × cross-correlations**: CMB×LSS (arXiv:2407.02144), CMB×quasars (arXiv:2509.22273), CNN beyond 2-pt (arXiv:2411.05002) | NPIPE + DESI/Quaia; `biref-aniso-bb` | theory template only finished 2024-25; greenfield |
| 4 | **Scale-dependent rotation** / early parity violation (follow-up to BK XXI, arXiv:2603.06812) | BK18/BK24 + ACT DR6 + Planck PR4 | 6 months old, no follow-ups |
| 5 | **Non-CMB cross-probes**: radio tomography of $\beta(z)$ (arXiv:2504.06709, 2607.02664, 2402.18568), 21cm, $\gamma$-ray polarization | RFC/CLASS, radio surveys, Fermi-LAT ⚠ re-derive limits | if signal real, the *redshift* of rotation is decisive; CMB alone can't give it |
| 6 | **Next-gen forecasting**: simultaneous isotropic+anisotropic (arXiv:2607.17500) + tomography; LiteBIRD systematics budget (5-13σ spread is systematic-dominated) | LiteBIRD/SO/S4 specs | directly useful to collaborations |

Entry route: **1 → 2 → 3/4**; keep 5/6 as collaborations.

## 7. Cheat sheet

$$G_\beta:\quad \beta=\frac{g}{2}\big[\phi(t_0)-\phi(t_{\rm LSS})\big]\,,\qquad C_\ell^{EB}=\tfrac12\sin4\beta\,(\tilde C_\ell^{EE}-\tilde C_\ell^{BB})$$
$$C_\ell^{BB}\big|_{CB}=4\sum_{\ell'L}\frac{(2\ell'+1)(2L+1)}{4\pi}\begin{pmatrix}\ell&L&\ell'\\4&0&-2\end{pmatrix}^{2}C_{\ell'L}^{EE}C_L^{\alpha\alpha}\,,\qquad C_L^{\alpha\alpha}\simeq\frac{2\pi A_{CB}}{L(L+1)}$$
$$m_\phi\gtrsim10^{-32}\,{\rm eV}:\ \text{bump shape}\qquad m_\phi\gtrsim10^{-28}\,{\rm eV}:\ \text{peak shift/sign flip (washout }m\gtrsim3H_{\rm dec})$$
$$\beta_\ell^{(\rm eff)}=\tfrac14\arcsin\!\Big(\frac{2x_\ell}{1+x_\ell}\frac{C_\ell^{EB}}{C_\ell^{EE}}\Big)\,,\qquad x_\ell=\frac{\ell}{2(1+\ell)}$$
$$\text{2026-08: }\ \beta=0.277^\circ\pm0.057^\circ\ (4.8\sigma)\,,\quad A_{CB}\lesssim10^{-4}\ (95\%)\,,\quad \text{LiteBIRD: }0.3^\circ\text{ at }5\text{--}13\sigma$$

## 8. Pitfalls

> [!warning] Conventions & confusions
> - $\alpha$ (instrumental) vs $\beta$ (physical): exactly degenerate in isotropic $C_\ell^{EB}$; the 4.8σ number includes a dust model + calibration priors.
> - $n\pi/2$ branch: state which branch (all current analyses assume ~0.3°).
> - Sign/factor zoo: $\beta>0$ clockwise; $g/2$ vs $\alpha/2f$ vs $g$; Marsh's $|\Delta\beta|<1.4\times10^{-2}$ is in **radians** (⚠ re-verify).
> - Thin-LSS anisotropic forecasts (pre-2024) overestimate ~10× at large $\ell$ — suspect.
> - Washout ($m\lesssim10^{-28}$ eV window) is a probe selection effect, not a model prediction.
> - $EB$ needs $\tilde C^{EE}\neq\tilde C^{BB}$; $TB$ (reionization) and $EB$ (recombination) probe different epochs.
> - Faraday mimic ($\nu^{-2}$): model it explicitly in multi-frequency work.
> - Don't average different releases; $\beta\neq\bar\theta$ (no strong-CP import — only the total-derivative structural parallel).

## 9. Open questions

- Real signal or residual systematics? (project 1)
- DE, DM, EDE, or defects? What does the bump measure now? (project 2)
- Anisotropic CB at $10^{-4}$ level — SPTpol-only ~2σ vs null combos?
- Which $n\pi/2$ branch; can LiteBIRD/S4 close it via $TB$+shape?
- CB + $H_0$: is EDE favored with DESI BAO + SN (arXiv:2601.13624)?

## 10. Reading map & tools

**Order:** [[polarized_cmb_physics]] (physics, ~1 h) → [[birefringence_p18]] (extraction, ~1 h) → [[birefringence_tomographic]] (interpretation, half day) → [[anisotropic_birefringence_Bmodes]] (anisotropic, half day) → SOTA: 2509.13654, 2608.06480, 2510.07928, 2603.06812, 2404.13771, 2405.15538, 2509.22273, 2503.22322. Vault prereqs: [[axion-fundamentals]], [[axion-cosmology-intro]], [[qcd-gtilde-total-derivative]].

**Data:** Planck PR4 NPIPE, ACT DR6, SPT-3G, BICEP/Keck XVIII/XXI, Quaia, DESI. **Codes:** `biref-aniso-bb` (`github.com/antolonappan/bbCAB`), modified CLASS, CAMB, NaMaster, QuickPol, emcee.

## Related

- [[axion-fundamentals]] — the $g_{a\gamma}F\tilde F$ coupling this note probes
- [[axion-cosmology-intro]] — ULA mass window, misalignment, washout
- [[qcd-gtilde-total-derivative]] — why a total-derivative operator can be physical
- [[standard-model-refresher]] — parity violation context
