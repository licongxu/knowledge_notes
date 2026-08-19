---
title: Lean proof demos — index
date: 2026-08-19
tags:
  - lean
  - cosmology
  - demo
  - draft
source: "lean/ (CosmoProofs)"
prerequisites: []
status: demo
aliases:
  - CosmoProofs
  - Lean cosmology demos
  - lean-proofs-index
---

# Lean proof demos — index

> **Lean code lives in** `lean/` (a Lake project, not study notes).
> **Human-readable maths lives here.** Each note is the proof the corresponding `.lean` file checks.
> These cosmology examples are **demos** of the workflow. Later work can be heavier; the kernel check is the same: `lake build` exit 0.

## Layout

| human-readable proof | Lean module | what is actually checked |
|---|---|---|
| [[flrw-continuity-scaling]] | `lean/CosmoProofs/FLRW.lean` | continuity $+\,w$ constant $\Rightarrow$ $\rho a^{3(1+w)}$ conserved |
| [[flat-lcdm-e2]] | `lean/CosmoProofs/LCDM.lean` | algebra of $E^2(a)$ and $\Omega$ closure at $a=1$ |
| [[isotropic-birefringence-rotation]] | `lean/CosmoProofs/Birefringence.lean` | algebra of $\beta=\tfrac12 g_{\phi\gamma}\Delta\phi$ |

## How to check the Lean

```bash
source ~/envs/cmbagent_env/bin/activate
cd lean
lake exe cache get    # first time
lake build
```

## What Lean is (and is not) doing

- Lean checks that **the steps written in the `.lean` file follow from the stated hypotheses**.
- It does **not** check that the hypotheses are true in nature, or that they follow from GR / QED unless those are also formalized.
- In these demos, Einstein's equations and the Carroll rotation formula are **inputs**.

## Related

- [[cosmic birefringence]]
- [[axion-cosmology-intro]]
