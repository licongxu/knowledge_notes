/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

/-!
# Flat Friedmann function \(E^2(a)\)

With \(a_0=1\), the first Friedmann equation for a flat universe of matter,
radiation, and a cosmological constant is equivalent to

\[
\frac{H(a)^2}{H_0^2} = E^2(a)
  := \Omega_m a^{-3} + \Omega_r a^{-4} + \Omega_\Lambda,
\]

and the closure relation \(\Omega_m+\Omega_r+\Omega_\Lambda=1\) is exactly
\(E^2(1)=1\). These lemmas are algebraic identities, not a derivation of GR.
-/

namespace CosmoProofs.LCDM

/-- Dimensionless Hubble function squared, \(a_0=1\). -/
noncomputable def E2 (Ωm Ωr ΩΛ a : ℝ) : ℝ :=
  Ωm * a ^ (-(3 : ℝ)) + Ωr * a ^ (-(4 : ℝ)) + ΩΛ

/-- Closure \(\Omega_m+\Omega_r+\Omega_\Lambda=1\) iff \(E^2(1)=1\). -/
lemma E2_today (Ωm Ωr ΩΛ : ℝ) :
    E2 Ωm Ωr ΩΛ 1 = Ωm + Ωr + ΩΛ := by
  simp [E2]

lemma E2_today_of_flat (Ωm Ωr ΩΛ : ℝ) (h : Ωm + Ωr + ΩΛ = 1) :
    E2 Ωm Ωr ΩΛ 1 = 1 := by
  simpa [E2_today] using h

/-- Matter-dominated limit: \(\Omega_r=\Omega_\Lambda=0\) ⇒ \(E^2=\Omega_m a^{-3}\). -/
lemma E2_matter (Ωm a : ℝ) :
    E2 Ωm 0 0 a = Ωm * a ^ (-(3 : ℝ)) := by
  simp [E2]

/-- Vacuum-dominated (de Sitter) limit: \(E^2=\Omega_\Lambda\). -/
lemma E2_lambda (ΩΛ a : ℝ) :
    E2 0 0 ΩΛ a = ΩΛ := by
  simp [E2]

/-- \(H(a)^2 = H_0^2 E^2(a)\) is the content of the first Friedmann equation
once \(E^2\) is defined as above. Recorded as an algebraic rewrite. -/
lemma hubble_sq (H0 Ωm Ωr ΩΛ a : ℝ) :
    H0 ^ 2 * E2 Ωm Ωr ΩΛ a =
      H0 ^ 2 * (Ωm * a ^ (-(3 : ℝ)) + Ωr * a ^ (-(4 : ℝ)) + ΩΛ) := rfl

/-- If the universe is flat and we are at \(a=1\), \(H=H_0\). -/
lemma H_eq_H0_today (H0 Ωm Ωr ΩΛ : ℝ) (hflat : Ωm + Ωr + ΩΛ = 1) :
    H0 ^ 2 * E2 Ωm Ωr ΩΛ 1 = H0 ^ 2 := by
  rw [E2_today_of_flat Ωm Ωr ΩΛ hflat, mul_one]

end CosmoProofs.LCDM
