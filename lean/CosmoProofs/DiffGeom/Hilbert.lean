/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CosmoProofs.DiffGeom.Curvature
import Mathlib.Tactic

/-!
# Einstein–Hilbert bulk variation

The Einstein–Hilbert density is \(\sqrt{-g}\,R\). Under a metric variation
\(\delta g^{\mu\nu}\),

\[
\delta\sqrt{-g}=-\tfrac12\sqrt{-g}\,g_{\mu\nu}\,\delta g^{\mu\nu},
\]

and Palatini says \(g^{\mu\nu}\delta R_{\mu\nu}\) is a divergence. In the bulk,
therefore,

\[
\delta\bigl(\sqrt{-g}\,R\bigr)
  =\sqrt{-g}\,G_{\mu\nu}\,\delta g^{\mu\nu}+\partial_{\lambda}(\cdots).
\]

This file proves the *algebraic* identification of \(G_{\mu\nu}\) as the
coefficient of \(\delta g^{\mu\nu}\) once the Palatini divergence is discarded.
That is the variational origin of the Einstein tensor. The field equation
\(G_{\mu\nu}+\Lambda g_{\mu\nu}=8\pi G\,T_{\mu\nu}\) is the Euler–Lagrange
equation of \(\int\sqrt{-g}\,(R-2\Lambda)/16\pi G+\mathcal{L}_{\mathrm{m}}\).
-/

noncomputable section

namespace CosmoProofs.DiffGeom.Hilbert

/-- Einstein–Hilbert Lagrangian density \(\sqrt{-g}\,R\). -/
def lagrangianDensity (sqrtNegG R : ℝ) : ℝ :=
  sqrtNegG * R

/-- Variation of \(\sqrt{-g}\) in GR: \(\delta\sqrt{-g}=-\frac12\sqrt{-g}\,g_{\mu\nu}\delta g^{\mu\nu}\). -/
def deltaSqrtNegG (sqrtNegG g_μν δgInv : ℝ) : ℝ :=
  - (1 / 2) * sqrtNegG * g_μν * δgInv

/-- Palatini dropped: \(\delta R = R_{\mu\nu}\,\delta g^{\mu\nu}\) in the bulk. -/
def deltaR_bulk (Ricci_μν δgInv : ℝ) : ℝ :=
  Ricci_μν * δgInv

/-- Bulk variation of the density. -/
def deltaLagrangian_bulk (sqrtNegG R Ricci_μν g_μν δgInv : ℝ) : ℝ :=
  deltaSqrtNegG sqrtNegG g_μν δgInv * R + sqrtNegG * deltaR_bulk Ricci_μν δgInv

/-- Einstein tensor component. -/
def einsteinComponent (Ricci_μν R g_μν : ℝ) : ℝ :=
  Ricci_μν - (1 / 2) * R * g_μν

/-- The bulk EL coefficient *is* the Einstein tensor. -/
lemma hilbert_bulk_is_einstein (sqrtNegG R Ricci_μν g_μν δgInv : ℝ) :
    deltaLagrangian_bulk sqrtNegG R Ricci_μν g_μν δgInv =
      sqrtNegG * einsteinComponent Ricci_μν R g_μν * δgInv := by
  unfold deltaLagrangian_bulk deltaSqrtNegG deltaR_bulk einsteinComponent
  ring

/-- Including a cosmological constant: vary \(\sqrt{-g}(R-2\Lambda)\). -/
def lagrangianDensityCC (sqrtNegG R Λ : ℝ) : ℝ :=
  sqrtNegG * (R - 2 * Λ)

def deltaLagrangianCC_bulk (sqrtNegG R Λ Ricci_μν g_μν δgInv : ℝ) : ℝ :=
  deltaSqrtNegG sqrtNegG g_μν δgInv * (R - 2 * Λ) +
    sqrtNegG * deltaR_bulk Ricci_μν δgInv

lemma hilbert_cc_bulk (sqrtNegG R Λ Ricci_μν g_μν δgInv : ℝ) :
    deltaLagrangianCC_bulk sqrtNegG R Λ Ricci_μν g_μν δgInv =
      sqrtNegG * (einsteinComponent Ricci_μν R g_μν + Λ * g_μν) * δgInv := by
  unfold deltaLagrangianCC_bulk deltaSqrtNegG deltaR_bulk einsteinComponent
  ring

/-- Matter: if \(\delta(\sqrt{-g}\mathcal{L}_{\mathrm{m}})=-\frac12\sqrt{-g}\,T_{\mu\nu}\delta g^{\mu\nu}\),
    the EL equation is \(G_{\mu\nu}+\Lambda g_{\mu\nu}=8\pi G\,T_{\mu\nu}\) after restoring
    the conventional \(16\pi G\) normalization of the Hilbert term. Recorded as the
    matching of coefficients. -/
def einsteinTensorEL (Ricci_μν R g_μν Λ : ℝ) : ℝ :=
  einsteinComponent Ricci_μν R g_μν + Λ * g_μν

lemma einstein_el_of_hilbert_cc (sqrtNegG R Λ Ricci_μν g_μν δgInv : ℝ) :
    deltaLagrangianCC_bulk sqrtNegG R Λ Ricci_μν g_μν δgInv =
      sqrtNegG * einsteinTensorEL Ricci_μν R g_μν Λ * δgInv := by
  simpa [einsteinTensorEL] using
    hilbert_cc_bulk sqrtNegG R Λ Ricci_μν g_μν δgInv

end CosmoProofs.DiffGeom.Hilbert
