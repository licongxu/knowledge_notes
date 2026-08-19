/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# Isotropic cosmic birefringence rotation

A homogeneous axion-like field coupled as \(\frac14 g_{\phi\gamma} \phi F\tilde F\)
rotates linear polarization by

\[
\beta = \tfrac12 g_{\phi\gamma}\bigl(\phi(t_{\mathrm{obs}})-\phi(t_*)\bigr)
\]

along a photon geodesic (Carroll 1998; see the vault note
`ai_notes/cmb_birefringence/cosmic-birefringence.md`).

This file records the two algebraic properties used all the time:
rotation vanishes if \(\phi\) does not roll, and \(\beta\) adds when the
line of sight is split into segments.
-/

noncomputable section

namespace CosmoProofs.Birefringence

/-- Isotropic birefringence angle from a homogeneous ALP. -/
def beta (gφγ φ_obs φ_star : ℝ) : ℝ :=
  gφγ / 2 * (φ_obs - φ_star)

/-- No rolling between emission and observation ⇒ no isotropic rotation. -/
lemma beta_of_constant (gφγ φ : ℝ) : beta gφγ φ φ = 0 := by
  simp [beta]

/-- Line-of-sight additivity: \(\beta(t_0,t_*)=\beta(t_0,t_m)+\beta(t_m,t_*)\). -/
lemma beta_add (gφγ φ_obs φ_mid φ_star : ℝ) :
    beta gφγ φ_obs φ_star = beta gφγ φ_obs φ_mid + beta gφγ φ_mid φ_star := by
  simp [beta]
  ring

/-- The observed angle flips sign if the coupling does. -/
lemma beta_neg_coupling (gφγ φ_obs φ_star : ℝ) :
    beta (-gφγ) φ_obs φ_star = - beta gφγ φ_obs φ_star := by
  simp [beta]
  ring

end CosmoProofs.Birefringence
