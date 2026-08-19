---
title: QCD refresher — $G\tilde G$ is a total derivative, and why that matters
date: 2026-08-18
tags:
  - standard_model
  - qcd
  - axion
  - draft
source: "[[SM_david_tong]]"
prerequisites:
  - "[[axion-cosmology-intro]]"
status: draft
aliases:
  - QCD G dual G total derivative
  - strong CP setup
  - Chern-Simons current in QCD
---

# QCD refresher — $G\tilde G$ is a total derivative, and why that matters

> 中文版: [[qcd-gtilde-total-derivative-zh]]

> **Goal:** fill in the QCD background that [[axion-fundamentals]] takes for granted — what the gluon field strength $G^a_{\mu\nu}$ and its dual $\tilde G^{a\mu\nu}$ are, why they form a total-derivative operator, and the conceptual crux: **why a "total derivative" is allowed in the Lagrangian and, in fact, carries physics.**
> **Source:** [[SM_david_tong]] §3.4 *The Theta Term* (pp. 139–145) and §4.2.1 *The Theta Term Revisited* (pp. 161–163).
> **Verified:** the identity $G\tilde G = 2\,\partial_\mu K^\mu$ below was checked **exactly** with sympy (all 4D components, structure constants kept symbolic — re-run with `python3 check-gtilde-identity.py` next to this note).

## Conventions (read this first)

- $\epsilon^{0123} = +1$; **no metric enters** the identities below (they are algebraic statements in the components $A^a_\mu$), so your $(-,+,+,+)$ vs $(+,-,-,-)$ habit does not affect them.
- $[T^a, T^b] = i f^{abc} T^c$, $\mathrm{Tr}(T^a T^b) = \tfrac12 \delta^{ab}$, $f^{123} = 1$ (Gell–Mann basis).
- $D_\mu = \partial_\mu + i g_s A^a_\mu T^a$, $[D_\mu, D_\nu] = i g_s G_{\mu\nu}$ (Peskin convention). If your reference uses $D_\mu = \partial_\mu - i g_s A_\mu$, the cubic terms below flip sign — the physics does not.

## Key ideas

- QCD = $SU(3)_c$ gauge theory: 8 gluons $A^a_\mu$ ($a = 1,\dots,8$, adjoint) + quarks in the fundamental (color triplet). For this topic the rest of the SM group $SU(2)_L \times U(1)_Y$ is irrelevant.
- $G^a_{\mu\nu}$ is the **curvature** (non-Abelian field strength) of the color connection; $\tilde G$ is its Hodge dual; $G\tilde G$ is the strong-force analogue of $\vec E \cdot \vec B$.
- **$G^a_{\mu\nu}\tilde G^{a\mu\nu}$ is a total derivative** $= 2\,\partial_\mu K^\mu$ (Chern–Simons current). Classically it changes nothing.
- **Quantum mechanically the boundary at spatial infinity is topologically non-trivial:** $\pi_3(SU(3)) = \mathbb{Z}$. The $\theta$-term survives as a sector weight $e^{i\theta n}$ — this is the whole strong-CP story.
- $\theta G\tilde G$ is the **unique CP-violating dimension-4 operator** in the QCD gluon sector (quark mass phases absorbed into $\bar\theta = \theta + \arg\det M_q$) → neutron EDM bound $|\bar\theta| \lesssim 10^{-10}$ → the **axion** makes $\theta$ a field. (→ [[axion-fundamentals]].)

## Minimal QCD setup

- Gauge field $A_\mu = A^a_\mu T^a$; covariant derivative $D_\mu = \partial_\mu + i g_s A_\mu$ acts on color.
- **Field strength** (curvature of the connection — the commutator of two covariant derivatives):
$$G_{\mu\nu} \equiv -\frac{i}{g_s}[D_\mu, D_\nu]\ \Rightarrow\ \boxed{\;G^a_{\mu\nu} = \partial_\mu A^a_\nu - \partial_\nu A^a_\mu - g_s f^{abc} A^b_\mu A^c_\nu\;}$$
  The last term is the **non-Abelian** piece: gluons carry color and self-interact (it produces the 3- and 4-gluon vertices — the reason the strong force is radically different from QED).
- Yang–Mills Lagrangian $\mathcal L_{YM} = -\tfrac14 G^a_{\mu\nu}G^{a\mu\nu}$; quarks add $\bar q(i\gamma^\mu D_\mu - m)q$.
- Abelian limit check: with $f^{abc} = 0$ this is just the usual $F_{\mu\nu} = \partial_\mu A_\nu - \partial_\nu A_\mu$.

## The dual and $G\tilde G$

$$\tilde G^{a\mu\nu} \equiv \frac12\,\epsilon^{\mu\nu\rho\sigma} G^a_{\rho\sigma} \qquad\Rightarrow\qquad G^a_{\mu\nu}\tilde G^{a\mu\nu} = \frac12\,\epsilon^{\mu\nu\rho\sigma} G^a_{\mu\nu} G^a_{\rho\sigma}$$

Properties (each one matters):

| property | why it matters |
|---|---|
| gauge invariant (built from $G$) | allowed term in a gauge theory |
| mass dimension 4 | "marginal" — allowed by power counting, runs like a coupling |
| CP-odd: $G\tilde G \sim \vec E\cdot\vec B$ (Tong eq. 3.106); $\vec E$ is P-odd, $\vec B$ P-even | the **only** CP-violating dim-4 gluonic operator ($G^2$ is its CP-even sibling) |
| total derivative (below) | classically invisible — the source of all subtlety |

## The total-derivative identity (verified exactly)

$$\boxed{\;G^a_{\mu\nu}\tilde G^{a\mu\nu} \;=\; 2\,\partial_\mu K^\mu, \qquad K^\mu = \epsilon^{\mu\nu\rho\sigma}\!\left(A^a_\nu\,\partial_\rho A^a_\sigma \;-\; \frac{g_s}{3}\,f^{abc}\,A^a_\nu A^b_\rho A^c_\sigma\right)\;}$$

$K^\mu$ is the **Chern–Simons current**. Two things to notice:

1. **$K^\mu$ is not gauge invariant** (only $G\tilde G$ is). Under a gauge transformation $K^\mu \to K^\mu + \partial_\mu(\cdots)$, and under a *large* gauge transformation $\int d^3x\,K^0$ jumps by an integer amount. That is not a defect — it is precisely the feature that makes $\theta$ physical (below).
2. **The non-trivial part is the 4-gluon piece:** the quartic term of $\tfrac12\epsilon\,G G$ contains $\epsilon^{\mu\nu\rho\sigma} f^{abc}f^{ade} A^b_\mu A^c_\nu A^d_\rho A^e_\sigma$, which vanishes **identically** — $\epsilon$ antisymmetrizes four fields while $f^{abc}f^{ade}$ (antisymmetric in $(b,c)$ and $(d,e)$) has no totally antisymmetric part once the **Jacobi identity** is used. The sympy check confirms `A^4 sector == 0` exactly. If your hand-expansion produces a leftover 4-gluon term, that is where the algebra went wrong.

### Derivation sketch (the algebra is index-chasing; the strategy is short)

Write $G^a_{\mu\nu} = X^a_{\mu\nu} - c^a_{\mu\nu}$ with $X = \partial A - \partial A$ and $c = g_s f^{abc} A^b A^c$, then expand $Q \equiv \tfrac12\epsilon^{\mu\nu\rho\sigma}G^a_{\mu\nu}G^a_{\rho\sigma}$:

- **Bilinear:** $\tfrac12\epsilon\,XX' = 2\,\epsilon^{\mu\nu\rho\sigma}\,\partial_\mu A^a_\nu\,\partial_\rho A^a_\sigma$ (all four sub-terms of $XX'$ equal each other by antisymmetry of $\epsilon$).
- **Mixed:** $-\,2\,g_s\,\epsilon^{\mu\nu\rho\sigma}\,\partial_\mu A^a_\nu\, f^{abc} A^b_\rho A^c_\sigma$.
- **Quartic:** $= 0$ (Jacobi + $\epsilon$ antisymmetry, above).

Now differentiate $K^\mu$: $\partial_\mu K^\mu = \epsilon^{\mu\nu\rho\sigma}\big[(\partial_\mu A^a_\nu)(\partial_\rho A^a_\sigma) - \tfrac{g_s}{3}f^{abc}\big((\partial_\mu A^a_\nu)A^b_\rho A^c_\sigma + A^a_\nu(\partial_\mu A^b_\rho)A^c_\sigma + A^a_\nu A^b_\rho(\partial_\mu A^c_\sigma)\big)\big]$ —

- the would-be second-derivative term $A^a_\nu\,\partial_\mu\partial_\rho A^a_\sigma$ **vanishes**: $\epsilon$ is antisymmetric in $(\mu,\rho)$, $\partial\partial$ symmetric;
- each of the three cubic terms equals the first one (cyclically permuting the slots $(\nu,\rho,\sigma)$ is an *even* permutation of three slots, so $\epsilon$ is unchanged), so the cubic part is $-g_s\,\epsilon^{\mu\nu\rho\sigma}\partial_\mu A^a_\nu f^{abc}A^b_\rho A^c_\sigma$.

Each piece of $\partial_\mu K^\mu$ is exactly **half** of the corresponding piece of $Q$ $\Rightarrow$ $Q = 2\,\partial_\mu K^\mu$. (Tong writes the same statement in matrix form, his eq. 3.109: $S_\theta = \frac{\theta g^2}{8\pi^2}\int d^4x\,\partial_\mu K^\mu$, $K^\mu = \epsilon^{\mu\nu\rho\sigma}\mathrm{Tr}\!\left(A_\nu\partial_\rho A_\sigma - \tfrac{2i}{3}A_\nu A_\rho A_\sigma\right)$ — same content; the different coefficient is the $\mathrm{Tr}(T^A T^B) = \tfrac12\delta^{AB}$ normalization, his eq. 3.4. ⚠ Don't mix the two books of factors.)

## Why a total derivative is "allowed" — the crux

**Layer 1 — classically, allowed = invisible.**
$\mathcal L \to \mathcal L + \partial_\mu J^\mu$ changes the action only by a boundary integral $\oint_{\partial M} d\Sigma_\mu J^\mu$; with fields fixed (or falling off) at the boundary, $\delta S_\theta = 0$ and the equations of motion are unchanged. So classically the $\theta$-term is unobservable, and one is tempted to drop it. (For an ordinary field with trivial configuration space, that is the *end* of the story — total derivatives are genuinely irrelevant. Gauge theory is the exception, because of the next layer.)

**Layer 2 — quantum mechanically, the boundary at spatial infinity is topologically non-trivial.**
The path integral sums over *all* gauge fields, not just small fluctuations around $A = 0$. Finite-action Euclidean configurations must approach a **pure gauge** at spatial infinity (Tong eq. 3.110):
$$A_\mu \xrightarrow{x\to\infty} \frac{i}{g_s}\,\Omega\,\partial_\mu\Omega^{-1}, \qquad \Omega(x): S^3_\infty \to SU(3)$$
Maps $S^3 \to SU(3)$ are classified by the homotopy group $\pi_3(SU(3)) = \mathbb{Z}$ (Tong eq. 3.112; intuition: $SU(2) \cong S^3$, and the winding of one 3-sphere into another cannot be unwound continuously). So gauge configurations fall into **disjoint topological sectors** labeled by an integer $n$ (the winding, Tong eq. 3.113).

For such a configuration the boundary term does *not* vanish:
$$S_\theta = \frac{\theta g_s^2}{16\pi^2}\left[\int_{S^3} d^3x\, K^0\right]_{t_i}^{t_f} = \theta\, n, \qquad n \in \mathbb Z \quad\text{(Tong eq. 3.114)}$$
so the path integral picks up the weight $e^{iS_\theta} = e^{i\theta n}$ — **$\theta$ weights different topological sectors with different phases**, and all observables in principle depend on it. $\theta$ is periodic, $\theta \in [0, 2\pi)$ (Tong eq. 3.115) — a genuine *angle*.

In one sentence: *a total derivative is "allowed" because the boundary term is a probe of the topology of gauge-field configuration space* — the fact that $\int K^0$ can only change by integer jumps is exactly what makes $\theta$ a physical parameter rather than a gauge artifact.

**Layer 3 — physical consequences.**

- **CP violation in the strong sector.** $G\tilde G \sim \vec E\cdot\vec B$ is P-odd (hence CP-odd): if $\bar\theta \neq 0$ the neutron gets an electric dipole moment. Experiment: $d_n < 10^{-26}$ e·cm (Tong eq. 3.108) $\Rightarrow |\bar\theta| \lesssim 10^{-10}$ (Tong eq. 3.105). ⚠ Tong's $10^{-26}$ is pre-2020; the current bound is ACME 2020, $|d_n| < 1.8\times 10^{-26}$ e·cm — check before quoting. **This is the strong-CP problem: $\bar\theta$ is a free dimensionless parameter with no symmetry forcing it small.**
- **Why this operator is the unique such term.** Dimension-4 gauge-invariant gluonic operators are exactly two: $G^2$ (CP-even) and $G\tilde G$ (CP-odd). Quark-mass phases are *not* independent: the axial anomaly shifts $\theta$ under chiral rotations, $U(1)_A:\ \theta \to \theta + 2N_f\alpha$ (Tong eq. 4.43), so the physical quantity is the invariant combination
$$\bar\theta = \theta + \arg\det M_q$$
(Tong §4.2.1, eqs. 4.45–4.46). "Setting $\theta = 0$" is a convention; "$\bar\theta \approx 0$" is physics. (Escape hatch that doesn't work: if $m_u = 0$, $\theta$ can be rotated away — but $m_u \neq 0$.)
- **Instantons** (weak-coupling saddle points, Tong §3.4.2): completing the square in the Euclidean action,
$$S_{YM} = \frac{1}{4g_s^2}\!\int d^4x\,\mathrm{Tr}(F_{\mu\nu} \mp \tilde F_{\mu\nu})^2 \;\mp\; \frac{1}{2g_s^2}\!\int d^4x\,\mathrm{Tr}\,F\tilde F \;\ge\; \frac{8\pi^2}{g_s^2}|n| \quad\text{(Tong 3.118)}$$
  is saturated by self-dual configurations $F_{\mu\nu} = \pm\tilde F_{\mu\nu}$ (Tong 3.119) — the **instantons**, localized lumps of topological charge. Their contribution to any observable comes with the factor
$$e^{-S_{\rm inst}} = e^{-8\pi^2|n|/g_s^2}\,e^{i\theta n} \quad\text{(Tong 3.120)}$$
  Note $e^{-8\pi^2/g_s^2}$ has a vanishing Taylor expansion in $g_s^2$: all $\theta$-dependence of observables is invisible to *any* order in perturbation theory. ("Non-perturbative" = non-perturbative *around the vacuum*; the perturbation theory itself is done around the instanton.)
- **The axion bridge.** The Peccei–Quinn mechanism promotes $\theta$ to a field: the PQ Goldstone boson $a$ (decay constant $f_a$) couples as
$$\mathcal L \supset \frac{g_s^2}{32\pi^2}\,\frac{a}{f_a}\,G^a_{\mu\nu}\tilde G^{a\mu\nu} \qquad\Longleftrightarrow\qquad \bar\theta_{\rm eff}(a) = \theta + \arg\det M_q + \frac{a}{f_a}$$
  i.e. the axion couples to the **topological charge density** — the same total-derivative operator, now dynamical. Instantons generate a potential whose minimum sits at $\bar\theta_{\rm eff} = 0$, so $a$ relaxes the strong-CP problem dynamically. All of that is in [[axion-fundamentals]]; this note is the missing QCD piece it assumed.

## Main equations (cheat sheet)

$$G^a_{\mu\nu} = \partial_\mu A^a_\nu - \partial_\nu A^a_\mu - g_s f^{abc}A^b_\mu A^c_\nu$$
$$\tilde G^{a\mu\nu} = \tfrac12\epsilon^{\mu\nu\rho\sigma}G^a_{\rho\sigma}, \qquad G^a_{\mu\nu}\tilde G^{a\mu\nu} = \tfrac12\epsilon^{\mu\nu\rho\sigma}G^a_{\mu\nu}G^a_{\rho\sigma} \sim \vec E\cdot\vec B \ \ (\text{CP-odd})$$
$$G^a_{\mu\nu}\tilde G^{a\mu\nu} = 2\,\partial_\mu K^\mu, \qquad K^\mu = \epsilon^{\mu\nu\rho\sigma}\!\left(A^a_\nu\partial_\rho A^a_\sigma - \frac{g_s}{3}f^{abc}A^a_\nu A^b_\rho A^c_\sigma\right)$$
$$\mathcal L_\theta = -\frac{g_s^2}{32\pi^2}\,\bar\theta\, G^a_{\mu\nu}\tilde G^{a\mu\nu}, \qquad \bar\theta = \theta + \arg\det M_q$$
$$n \equiv \frac{g_s^2}{32\pi^2}\int d^4x\, G^a_{\mu\nu}\tilde G^{a\mu\nu} \in \mathbb Z \quad(\pi_3(SU(3)) = \mathbb Z), \qquad S_\theta = \theta n,\qquad e^{-S_{\rm inst}} = e^{-8\pi^2|n|/g_s^2}e^{i\theta n}$$

## Pitfalls

> [!warning] Convention zoo — fix factors before you "find" a contradiction
> - **$32\pi^2$ vs $16\pi^2$ vs $8\pi^2$:** component $G^a G^a$ with $\tfrac12\delta^{ab}$ trace gives $32\pi^2$ (this note, [[axion-fundamentals]]); Tong's matrix form $\mathrm{Tr}\,GG^\star$ gives $16\pi^2$ in (3.104) and $8\pi^2$ for the $K$-form in (3.109). Same physics.
> - **The factor of 2** in $G\tilde G = 2\partial_\mu K^\mu$ comes from the $\tfrac12$ in the dual. Some references define $K$ with the factor absorbed, or define $\tilde G = \epsilon G$ (no $\tfrac12$) — then everything shifts.
> - **Sign of the cubic terms** in $G$ and $K$: fixed by your $D_\mu = \partial_\mu \pm i g_s A_\mu$ convention. Check one identity (e.g. the Abelian limit or the 3-gluon vertex) against your reference before comparing signs.
> - **Robust, convention-independent facts:** $n \in \mathbb Z$, $\bar\theta = \theta + \arg\det M_q$, sector weight $e^{i\theta n}$.
> - $K^\mu$ is **not** gauge invariant — never call it "the" invariant current; the gauge variation of $\int d^3x K^0$ *is* the physics.
> - **Don't drop the $\theta$-term because it's a total derivative** — that is exactly the mistake the strong-CP problem is built on (classically invisible, quantum mechanically decisive).
> - **Metric:** the identities here use no metric; if a reference writes them with raised/lowered $G$, check its $\epsilon_{0123}$ convention — the *content* (total derivative, integer $n$) is unchanged.
> - Instanton factor $e^{-8\pi^2/g^2}$: not a power series in $g^2$; no perturbative diagram can produce it.

## Open questions

- Re-derive Tong's winding formula (3.113) by hand — good exercise: embed an $SU(2)$ in $SU(3)$, take an explicit $\Omega(x) = \exp(i f(r)\,\hat x\cdot\vec\tau)$-type map, integrate $\frac{1}{24\pi^2}\int_{S^3_\infty} \mathrm{Tr}(\Omega^{-1}d\Omega)^3$.
- The precise $d_n \to \bar\theta$ conversion uses a lattice QCD number (nEDM per unit $\theta$); check the current value.
- Tong §6.4.3: the strong-CP problem is *tied to flavor* ($\bar\theta\approx 0$ once CKM phases are removed) — how exactly the PQ solution accommodates the 3 generations (see [[axion-fundamentals]], KSVZ/DFSZ).
- Lattice value of the topological susceptibility $\chi_{\rm top}$ (→ axion mass).

## Related

- [[standard-model-refresher]] — the broader SM this QCD corner sits in (gauge group, content, EWSB)
- [[axion-fundamentals]] — the strong-CP + Peccei–Quinn note this one supports
- [[axion-cosmology-intro]]
- [[cosmic birefringence]] — downstream: the axion–photon coupling $a\,F\tilde F$
- [[SM_david_tong]] — §3.4 (theta term), §4.2.1 (anomaly view), §6.4.3 (strong-CP + flavor)
