/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CosmoProofs.Gravity.FriedmannEq
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Tactic

/-!
# Continuity and density scaling, from the Friedmann equations

`Gravity.FriedmannEq.continuity_of_friedmann` is the GR result: Einstein + FLRW
⇒ Friedmann I and II ⇒ \(\dot\rho+3H(\rho+p)=0\).

This file integrates that ODE for constant \(w\): \(\rho a^{3(1+w)}\) is conserved.
-/

open scoped Real
open CosmoProofs.Gravity.FLRWMetric
open CosmoProofs.Gravity.FLRWCurvature
open CosmoProofs.Gravity.FriedmannEq

namespace CosmoProofs.FLRW

/-- Constant-\(w\) barotropic pressure. -/
def pressure (w : ℝ) (ρ : ℝ → ℝ) (t : ℝ) : ℝ :=
  w * ρ t

/-- Homogeneous continuity equation at time `t`. -/
def Continuity (a ρ : ℝ → ℝ) (w t : ℝ) : Prop :=
  deriv ρ t + 3 * hubble a t * (ρ t + pressure w ρ t) = 0

/-- Continuity is a theorem of Friedmann I+II, not an extra postulate. -/
lemma continuity_of_GR
    (a : ℝ → ℝ) (h : Regular a) (Gnewton Λ : ℝ) (ρ : ℝ → ℝ) (w : ℝ)
    (hG : Gnewton ≠ 0)
    (hρ : Differentiable ℝ ρ)
    (hI : ∀ t, FriedmannI a Gnewton Λ (ρ t) t)
    (hII : ∀ t, FriedmannII a Gnewton Λ (ρ t) (pressure w ρ t) t)
    (t : ℝ) :
    Continuity a ρ w t :=
  continuity_of_friedmann a h Gnewton Λ ρ (pressure w ρ) hG hρ hI hII t

/-- The combination that the continuity equation conserves. -/
noncomputable def conservedDensity (a ρ : ℝ → ℝ) (w t : ℝ) : ℝ :=
  ρ t * a t ^ (3 * (1 + w))

lemma deriv_conservedDensity_eq_zero
    (a ρ : ℝ → ℝ) (w t : ℝ)
    (ha_pos : 0 < a t)
    (ha : DifferentiableAt ℝ a t)
    (hρ : DifferentiableAt ℝ ρ t)
    (hcont : Continuity a ρ w t) :
    deriv (fun τ => conservedDensity a ρ w τ) t = 0 := by
  set p := (3 : ℝ) * (1 + w)
  have ha0 : a t ≠ 0 := ha_pos.ne'
  have hpow : DifferentiableAt ℝ (fun τ => a τ ^ p) t :=
    ha.rpow_const (Or.inl ha0)
  have hprod :
      deriv (fun τ => ρ τ * a τ ^ p) t =
        deriv ρ t * a t ^ p + ρ t * deriv (fun τ => a τ ^ p) t :=
    deriv_fun_mul hρ hpow
  have hpow' :
      deriv (fun τ => a τ ^ p) t = deriv a t * p * a t ^ (p - 1) :=
    deriv_rpow_const ha (Or.inl ha0)
  have hcont' : deriv ρ t * a t + p * deriv a t * ρ t = 0 := by
    have h := hcont
    dsimp [Continuity, hubble, pressure] at h
    have h' : deriv ρ t + p * (deriv a t / a t) * ρ t = 0 := by
      convert h using 1
      simp [p]
      ring
    have hmul :
        (deriv ρ t + p * (deriv a t / a t) * ρ t) * a t = 0 := by
      simp [h']
    have hrewrite :
        (deriv ρ t + p * (deriv a t / a t) * ρ t) * a t =
          deriv ρ t * a t + p * deriv a t * ρ t := by
      field_simp [ha0]
    rw [← hrewrite, hmul]
  calc
    deriv (fun τ => conservedDensity a ρ w τ) t
        = deriv (fun τ => ρ τ * a τ ^ p) t := rfl
    _ = deriv ρ t * a t ^ p + ρ t * (deriv a t * p * a t ^ (p - 1)) := by
          rw [hprod, hpow']
    _ = a t ^ (p - 1) * (deriv ρ t * a t + p * deriv a t * ρ t) := by
          have hsplit : a t ^ p = a t ^ (p - 1) * a t := by
            rw [← Real.rpow_add_one ha0, sub_add_cancel]
          rw [hsplit]
          ring
    _ = a t ^ (p - 1) * 0 := by rw [hcont']
    _ = 0 := by ring

lemma conservedDensity_const
    (a ρ : ℝ → ℝ) (w : ℝ)
    (ha_pos : ∀ t, 0 < a t)
    (ha : Differentiable ℝ a)
    (hρ : Differentiable ℝ ρ)
    (hcont : ∀ t, Continuity a ρ w t)
    (t₁ t₂ : ℝ) :
    conservedDensity a ρ w t₁ = conservedDensity a ρ w t₂ := by
  apply is_const_of_deriv_eq_zero
  · intro t
    exact (hρ t).mul ((ha t).rpow_const (Or.inl (ha_pos t).ne'))
  · intro t
    exact deriv_conservedDensity_eq_zero a ρ w t (ha_pos t) (ha t) (hρ t) (hcont t)

lemma matter_rho_a3_const
    (a ρ : ℝ → ℝ)
    (ha_pos : ∀ t, 0 < a t)
    (ha : Differentiable ℝ a)
    (hρ : Differentiable ℝ ρ)
    (hcont : ∀ t, Continuity a ρ 0 t)
    (t₁ t₂ : ℝ) :
    ρ t₁ * a t₁ ^ (3 : ℝ) = ρ t₂ * a t₂ ^ (3 : ℝ) := by
  simpa [conservedDensity] using
    conservedDensity_const a ρ 0 ha_pos ha hρ hcont t₁ t₂

lemma radiation_rho_a4_const
    (a ρ : ℝ → ℝ)
    (ha_pos : ∀ t, 0 < a t)
    (ha : Differentiable ℝ a)
    (hρ : Differentiable ℝ ρ)
    (hcont : ∀ t, Continuity a ρ (1 / 3) t)
    (t₁ t₂ : ℝ) :
    ρ t₁ * a t₁ ^ (4 : ℝ) = ρ t₂ * a t₂ ^ (4 : ℝ) := by
  have h := conservedDensity_const a ρ (1 / 3) ha_pos ha hρ hcont t₁ t₂
  unfold conservedDensity at h
  have hw : (3 : ℝ) * (1 + (1 / 3 : ℝ)) = 4 := by norm_num
  rw [hw] at h
  exact h

lemma rho_of_scale_factor
    (a ρ : ℝ → ℝ) (w t₀ t : ℝ)
    (ha_pos : ∀ τ, 0 < a τ)
    (ha : Differentiable ℝ a)
    (hρ : Differentiable ℝ ρ)
    (hcont : ∀ τ, Continuity a ρ w τ)
    (ha0 : a t₀ = 1) :
    ρ t = ρ t₀ * a t ^ (-(3 * (1 + w))) := by
  have h := conservedDensity_const a ρ w ha_pos ha hρ hcont t t₀
  dsimp [conservedDensity] at h
  have h1 : a t₀ ^ (3 * (1 + w)) = 1 := by
    rw [ha0, Real.one_rpow]
  rw [h1, mul_one] at h
  have hmul := congrArg (fun x => x * a t ^ (-(3 * (1 + w)))) h
  rw [mul_assoc, ← Real.rpow_add (ha_pos t), add_neg_cancel, Real.rpow_zero, mul_one] at hmul
  exact hmul

end CosmoProofs.FLRW
