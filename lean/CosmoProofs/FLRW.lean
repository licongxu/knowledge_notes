/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Tactic

/-!
# FLRW continuity equation ⇒ density scaling

In an FLRW background the homogeneous continuity equation for a barotropic fluid
with constant equation-of-state \(w\) is

\[
\dot\rho + 3 H (\rho + p) = 0, \qquad p = w\rho, \qquad H = \dot a / a.
\]

This file proves the standard integral: \(\rho\, a^{3(1+w)}\) is conserved.
Matter (\(w=0\), \(\rho a^3\)) and radiation (\(w=1/3\), \(\rho a^4\)) are
immediate special cases.

Assumptions are stated explicitly: \(a(t)>0\), and \(a,\rho\) are differentiable.
We do **not** derive the continuity equation from Einstein's equations — that is
an input.
-/

open scoped Real

namespace CosmoProofs.FLRW

/-- Hubble parameter \(H = \dot a / a\). -/
noncomputable def hubble (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  deriv a t / a t

/-- Constant-\(w\) barotropic pressure. -/
def pressure (w : ℝ) (ρ : ℝ → ℝ) (t : ℝ) : ℝ :=
  w * ρ t

/-- Homogeneous continuity equation at time `t`. -/
def Continuity (a ρ : ℝ → ℝ) (w t : ℝ) : Prop :=
  deriv ρ t + 3 * hubble a t * (ρ t + pressure w ρ t) = 0

/-- The combination that the continuity equation conserves. -/
noncomputable def conservedDensity (a ρ : ℝ → ℝ) (w t : ℝ) : ℝ :=
  ρ t * a t ^ (3 * (1 + w))

/-- Local form: continuity ⇒ derivative of \(\rho a^{3(1+w)}\) vanishes. -/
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
  -- Product rule: (ρ a^p)' = ρ' a^p + ρ (a^p)'
  have hprod :
      deriv (fun τ => ρ τ * a τ ^ p) t =
        deriv ρ t * a t ^ p + ρ t * deriv (fun τ => a τ ^ p) t :=
    deriv_fun_mul hρ hpow
  -- Power rule: (a^p)' = ȧ p a^{p-1}
  have hpow' :
      deriv (fun τ => a τ ^ p) t = deriv a t * p * a t ^ (p - 1) :=
    deriv_rpow_const ha (Or.inl ha0)
  -- Continuity rewritten as ρ' a + p ȧ ρ = 0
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
  -- Factor a^{p-1} out of the product-rule expression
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

/-- Global form: if continuity holds for all time, then \(\rho a^{3(1+w)}\) is
literally constant. -/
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

/-- Dust / CDM: \(w=0\) ⇒ \(\rho a^3\) is constant. -/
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

/-- Radiation: \(w=1/3\) ⇒ \(\rho a^4\) is constant. -/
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

/-- If \(a(t_0)=1\), conservation evaluates the usual \(\rho(t)=\rho_0 a(t)^{-3(1+w)}\). -/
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
  -- ρ t * a^p = ρ t₀  →  ρ t = ρ t₀ * a^{-p}
  have hmul := congrArg (fun x => x * a t ^ (-(3 * (1 + w)))) h
  -- (ρ t * a^p) * a^{-p} = ρ t₀ * a^{-p}
  rw [mul_assoc, ← Real.rpow_add (ha_pos t), add_neg_cancel, Real.rpow_zero, mul_one] at hmul
  exact hmul

end CosmoProofs.FLRW
