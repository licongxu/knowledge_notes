# CosmoProofs

Lean 4 formalizations of textbook GR + FLRW identities, checked by the Lean kernel.

Requires the Lean toolchain already wired into `cmbagent_env` (elan + Lean 4.33.0).

## Build

```bash
source ~/envs/cmbagent_env/bin/activate
cd ~/Study/PhD_notebook/cosmo-vault/lean
lake exe cache get
lake build
```

`lake build` exit code 0 means the proofs were accepted.

A single module:

```bash
lake build CosmoProofs.FLRW
```

## What is proved

**Differential geometry and GR**

- `CosmoProofs.DiffGeom.Connection`: Levi-Civita formula, torsion-free, metric compatibility $\nabla g=0$.
- `CosmoProofs.DiffGeom.Curvature`: coordinate Riemann, Ricci, Einstein tensor; Palatini as covariant curl of $\delta\Gamma$.
- `CosmoProofs.DiffGeom.Hilbert`: bulk variation of $\sqrt{-g}(R-2\Lambda)$ identifies $G_{\mu\nu}+\Lambda g_{\mu\nu}$.
- `CosmoProofs.Relativity.EinsteinEquation`: field equation and comoving perfect fluid.

**FLRW from that geometry**

- `CosmoProofs.Gravity.FLRWMetric` / `FLRWConnection` / `FLRWCurvature`: flat Cartesian FLRW metric, Christoffels, Ricci, $G_{\mu\nu}$.
- `CosmoProofs.Gravity.FriedmannEq`: Einstein $00$ and $ij$ $\Leftrightarrow$ Friedmann I and II; continuity $\dot\rho+3H(\rho+p)=0$ from I+II.
- `CosmoProofs.FLRW`: constant-$w$ integration, $\rho a^{3(1+w)}$ conserved.
- `CosmoProofs.LCDM`: algebraic identities for $E^{2}(a)=\Omega_m a^{-3}+\Omega_r a^{-4}+\Omega_\Lambda$.

**Analysis used in projections**

- `CosmoProofs.Analysis.SphericalBessel`: $j_n$, $y_n$, recurrence, $j_0'= -j_1$, Wronskian numerator, Limber index $\nu=\ell+1/2$.
- `CosmoProofs.Analysis.BesselLimber`: discrete closure kernel and contraction (the distributional integral identity stays a named hypothesis).

**Lensing pipeline**

- `CosmoProofs.LensingCross`: CMB lensing $\times$ galaxy shear, assembled from weak-field $\Gamma^i_{00}$, Born nested integral, Friedmann$\to$Poisson, $|\gamma_E|=|\kappa|$, Limber contraction, $\chi\to z$ Jacobian.

Named hypotheses (sub-horizon drop of Hubble drag; diagonal Bessel kernel) stay hypotheses. The coefficient algebra that produces $W_\kappa$ and $W_\gamma$ is checked.

## Human-readable proofs

Ordinary-language proofs live in `lean/proofs/` (paired with the `.lean` modules):

- [[friedmann-from-einstein]] ↔ `Gravity/FriedmannEq.lean` + `DiffGeom/`
- [[flrw-continuity-scaling]] ↔ `CosmoProofs/FLRW.lean`
- [[flat-lcdm-e2]] ↔ `CosmoProofs/LCDM.lean`
- [[cmb-galaxy-lensing-cross]] ↔ `CosmoProofs/LensingCross.lean`

Index: [[lean-proofs-index]].
