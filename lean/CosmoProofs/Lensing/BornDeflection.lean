/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Tactic

/-!
# Born deflection: nested integral ⇒ \((\chi_s-\chi)\) weight

Geodesic \(d^2 x_⊥/d\chi^2=-S(\chi)\), observer at \(\chi=0\) with \(x_⊥(0)=0\) and
\(\frac{dx_⊥}{d\chi}(0)=\theta\), integrates to
\(x_⊥(\chi_s)=\theta\chi_s-\int_0^{\chi_s}(\chi_s-\chi)S(\chi)\,d\chi\).
That nested-integral identity is FTC + integration by parts.
-/

open MeasureTheory
open intervalIntegral
open Set

noncomputable section

namespace CosmoProofs.Lensing.BornDeflection

variable (f F : ℝ → ℝ)

/-- \(\int_0^{\chi_s} F=\int_0^{\chi_s}(\chi_s-x)F'\) when \(F'=f\) and \(F(0)=0\). -/
lemma integral_F_eq_integral_weight_f {χs : ℝ}
    (hder : ∀ x ∈ uIcc 0 χs, HasDerivAt F (f x) x)
    (hF0 : F 0 = 0)
    (hfC : Continuous f)
    (_hFC : Continuous F) :
    ∫ x in 0..χs, F x = ∫ x in 0..χs, (χs - x) * f x := by
  have hf : IntervalIntegrable f volume 0 χs := hfC.intervalIntegrable _ _
  have hid : ∀ x ∈ uIcc 0 χs, HasDerivAt (fun t : ℝ => t) (1 : ℝ) x :=
    fun x _ => hasDerivAt_id x
  have h1 : IntervalIntegrable (fun _ : ℝ => (1 : ℝ)) volume 0 χs :=
    intervalIntegrable_const
  have ibp :=
    integral_mul_deriv_eq_deriv_mul (u := F) (u' := f)
      (v := fun t : ℝ => t) (v' := fun _ => (1 : ℝ)) hder hid hf h1
  have hFint : ∫ x in 0..χs, F x = F χs * χs - ∫ x in 0..χs, f x * x := by
    simpa [mul_one, hF0] using ibp
  have hFTC : ∫ x in 0..χs, f x = F χs := by
    have h := integral_eq_sub_of_hasDerivAt (fun x hx => hder x hx) hf
    simpa [hF0] using h
  have hx : IntervalIntegrable (fun x : ℝ => x) volume 0 χs :=
    continuous_id.intervalIntegrable _ _
  have hxf : IntervalIntegrable (fun x => x * f x) volume 0 χs :=
    hx.mul_continuousOn hfC.continuousOn
  have hχsf : IntervalIntegrable (fun x => χs * f x) volume 0 χs :=
    hf.const_mul χs
  have hswap : ∫ x in 0..χs, f x * x = ∫ x in 0..χs, x * f x :=
    integral_congr fun x _ => mul_comm (f x) x
  have hdiff :
      ∫ x in 0..χs, (χs * f x - x * f x) = ∫ x in 0..χs, (χs - x) * f x :=
    integral_congr fun x _ => by ring
  calc
    ∫ x in 0..χs, F x
        = F χs * χs - ∫ x in 0..χs, f x * x := hFint
    _ = (∫ x in 0..χs, f x) * χs - ∫ x in 0..χs, x * f x := by
          rw [hFTC, hswap]
    _ = (∫ x in 0..χs, χs * f x) - ∫ x in 0..χs, x * f x := by
          rw [mul_comm, ← intervalIntegral.integral_const_mul χs f]
    _ = ∫ x in 0..χs, (χs * f x - x * f x) := by
          rw [← intervalIntegral.integral_sub hχsf hxf]
    _ = ∫ x in 0..χs, (χs - x) * f x := hdiff

/-- Dividing by the source distance: \(\beta=\theta-I/\chi_s\). -/
lemma reduced_deflection (χs θ I : ℝ) (hχs : χs ≠ 0) :
    (θ * χs - I) / χs = θ - I / χs := by
  field_simp [hχs]

/-- The factor \((\chi_s-\chi)/\chi_s\) after dividing the nested integral by \(\chi_s\). -/
lemma weight_after_divide (χs χ : ℝ) (hχs : χs ≠ 0) :
    (χs - χ) / χs = 1 - χ / χs := by
  field_simp [hχs]

end CosmoProofs.Lensing.BornDeflection
