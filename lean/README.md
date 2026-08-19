# CosmoProofs

Lean 4 formalizations of a few textbook FLRW identities, checked by the Lean kernel.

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

- `CosmoProofs.FLRW`: the FLRW continuity equation with constant \(w\) implies \(\rho\, a^{3(1+w)}\) is conserved. Matter (\(w=0\)) and radiation (\(w=1/3\)) are corollaries.
- `CosmoProofs.LCDM`: algebraic identities for the flat Friedmann function \(E^2(a)=\Omega_m a^{-3}+\Omega_r a^{-4}+\Omega_\Lambda\).
- `CosmoProofs.Birefringence`: isotropic cosmic-birefringence rotation \(\beta=\frac12 g_{\phi\gamma}\Delta\phi\) is additive along the line of sight and vanishes if \(\phi\) does not roll.

These are *identities given the usual background assumptions*, not a derivation of GR.

## Human-readable proofs

Obsidian notes in `ai_notes/lean_proofs/` (same maths, written as ordinary proofs):

- [[flrw-continuity-scaling]] ↔ `CosmoProofs/FLRW.lean`
- [[flat-lcdm-e2]] ↔ `CosmoProofs/LCDM.lean`
- [[isotropic-birefringence-rotation]] ↔ `CosmoProofs/Birefringence.lean`

Index: [[lean-proofs-index]].

