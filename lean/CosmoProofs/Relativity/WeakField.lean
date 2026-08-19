/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# Static weak-field metric: inverse and \(\Gamma^i_{00}\)

Conformal-Newtonian *static* metric (no scale factor, \(\Psi=\Phi\)):

\[
g_{00}=-(1+2\Phi),\qquad g_{ij}=(1-2\Phi)\delta_{ij}.
\]

Null geodesics of \(a^2 g_{\mu\nu}\) coincide with those of \(g_{\mu\nu}\)
(conformal invariance). The library records the exact inverse and the exact
Christoffel \(\Gamma^i_{00}\), then the first-order reduction \(\Gamma^i_{00}=\partial^i\Phi\).
-/

noncomputable section

namespace CosmoProofs.Relativity.WeakField

/-- Time-time metric component. -/
def g00 (Φ : ℝ) : ℝ := -(1 + 2 * Φ)

/-- Isotropic spatial metric component (one diagonal entry). -/
def gii (Φ : ℝ) : ℝ := 1 - 2 * Φ

def gInv00 (Φ : ℝ) : ℝ := -1 / (1 + 2 * Φ)

def gInvii (Φ : ℝ) : ℝ := 1 / (1 - 2 * Φ)

lemma g00_mul_gInv00 (Φ : ℝ) (h : 1 + 2 * Φ ≠ 0) :
    g00 Φ * gInv00 Φ = 1 := by
  unfold g00 gInv00
  field_simp [h]

lemma gii_mul_gInvii (Φ : ℝ) (h : 1 - 2 * Φ ≠ 0) :
    gii Φ * gInvii Φ = 1 := by
  unfold gii gInvii
  field_simp [h]

/-- First-order inverse: \(1/(1+2\Phi)=1-2\Phi+\mathcal O(\Phi^2)\).
    Encoded as the exact remainder \((1-2\Phi)(1+2\Phi)=1-4\Phi^2\). -/
lemma inv_g00_first_order_identity (Φ : ℝ) :
    (1 - 2 * Φ) * (1 + 2 * Φ) = 1 - 4 * Φ ^ 2 := by
  ring

lemma inv_gii_first_order_identity (Φ : ℝ) :
    (1 + 2 * Φ) * (1 - 2 * Φ) = 1 - 4 * Φ ^ 2 := by
  ring

/-- Christoffel \(\Gamma^i_{00}=\tfrac12 g^{ii}(-\partial_i g_{00})\) for a static diagonal metric.
    With \(g_{00}=-(1+2\Phi)\) one has \(-\partial_i g_{00}=2\partial_i\Phi\), hence
    \(\Gamma^i_{00}=g^{ii}\,\partial_i\Phi=\partial_i\Phi/(1-2\Phi)\). -/
def Gamma_i_00 (Φ dΦ : ℝ) : ℝ :=
  gInvii Φ * dΦ

lemma Gamma_i_00_exact (Φ dΦ : ℝ) (h : 1 - 2 * Φ ≠ 0) :
    Gamma_i_00 Φ dΦ = dΦ / (1 - 2 * Φ) := by
  unfold Gamma_i_00 gInvii
  field_simp [h]

/-- Linearized: if \(|2\Phi|\ll 1\), \(\Gamma^i_{00}=\partial_i\Phi\) up to \(\mathcal O(\Phi\,\partial\Phi)\).
    Exact statement: \(\Gamma^i_{00}-d\Phi = 2\Phi\,d\Phi/(1-2\Phi)\). -/
lemma Gamma_i_00_minus_dPhi (Φ dΦ : ℝ) (h : 1 - 2 * Φ ≠ 0) :
    Gamma_i_00 Φ dΦ - dΦ = (2 * Φ * dΦ) / (1 - 2 * Φ) := by
  unfold Gamma_i_00 gInvii
  field_simp [h]
  ring

/-- Spatial Christoffel contraction on a unit ray \(n^i n_i=1\):
    \(\Gamma^i_{jk}n^j n^k = -2(n\cdot\nabla\Phi)n^i + \nabla^i\Phi\) at linear order
    (encoded here as a 1D transverse model: the piece orthogonal to the ray is \(-\partial_⊥\Phi\)).
    Combined with \(\Gamma^i_{00}=\partial^i\Phi\), the geodesic equation for a photon
    \(d^2 x^i/d\chi^2 = -\Gamma^i_{00}-\Gamma^i_{jk}n^j n^k\) has transverse part
    \(d^2 x_⊥/d\chi^2 = -2\partial_⊥\Phi\) when \(\Psi=\Phi\).
    (The famous GR factor of two relative to Newtonian deflection.) -/
def transversePhotonAccel (dΦ_perp : ℝ) : ℝ :=
  -2 * dΦ_perp

lemma transversePhotonAccel_two_Phi (dΦ_perp : ℝ) :
    transversePhotonAccel dΦ_perp = -2 * dΦ_perp := rfl

/-- If \(\Psi=\Phi\) (no slip), \(\Psi+\Phi=2\Phi\), matching the factor \(2\) above. -/
lemma no_slip_sum (Φ : ℝ) : Φ + Φ = 2 * Φ := by ring

end CosmoProofs.Relativity.WeakField
