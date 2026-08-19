/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CosmoProofs.Gravity.FLRWCurvature
import CosmoProofs.Relativity.EinsteinEquation
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# Friedmann equations from Einstein + FLRW

Einstein equation \(G_{\mu\nu}+\Lambda g_{\mu\nu}=8\pi G\,T_{\mu\nu}\) on the
flat FLRW Einstein tensor of `FLRWCurvature`, with a comoving perfect fluid,
is equivalent to

\[
H^{2}=\frac{8\pi G}{3}\rho+\frac{\Lambda}{3},
\qquad
\frac{\ddot a}{a}=-\frac{4\pi G}{3}(\rho+3p)+\frac{\Lambda}{3}.
\]

Differentiating the first and substituting the second yields the continuity
equation \(\dot\rho+3H(\rho+p)=0\).
-/

open CosmoProofs.DiffGeom.Index
open CosmoProofs.Gravity.FLRWMetric
open CosmoProofs.Gravity.FLRWCurvature
open CosmoProofs.Relativity.EinsteinEquation

noncomputable section

namespace CosmoProofs.Gravity.FriedmannEq

variable (a : ℝ → ℝ)

/-- First Friedmann equation (flat). -/
def FriedmannI (Gnewton Λ ρ : ℝ) (t : ℝ) : Prop :=
  hubble a t ^ 2 = (8 * Real.pi * Gnewton / 3) * ρ + Λ / 3

/-- Acceleration equation. -/
def FriedmannII (Gnewton Λ ρ p : ℝ) (t : ℝ) : Prop :=
  deriv (deriv a) t / a t =
    - (4 * Real.pi * Gnewton / 3) * (ρ + 3 * p) + Λ / 3

/-- Einstein \(00\) with a perfect fluid \(\Leftrightarrow\) Friedmann I. -/
lemma friedmannI_of_einstein00
    (h : Regular a) (Gnewton Λ ρ : ℝ) (t : ℝ)
    (hE : einstein00 a h t + Λ * g a t time time =
      8 * Real.pi * Gnewton * ρ) :
    FriedmannI a Gnewton Λ ρ t := by
  unfold FriedmannI
  rw [einstein00_eq_three_H_sq a h t, g_time_time] at hE
  linarith

/-- Spatial Einstein + Friedmann I \(\Leftrightarrow\) Friedmann II. -/
lemma friedmannII_of_einsteinSpace
    (h : Regular a) (Gnewton Λ ρ p : ℝ) (t : ℝ)
    (hI : FriedmannI a Gnewton Λ ρ t)
    {i : Idx} (hi : i ≠ time)
    (hE : einsteinSpace a h t i i + Λ * g a t i i =
      8 * Real.pi * Gnewton * (p * g a t i i)) :
    FriedmannII a Gnewton Λ ρ p t := by
  unfold FriedmannII
  have ha0 := h.ne_zero t
  have ha2 : a t ^ 2 ≠ 0 := pow_ne_zero 2 ha0
  rw [einsteinSpace_eq a h t hi hi, g_space_diag a t hi, δ_self] at hE
  have hE' :
      (-(2 * deriv (deriv a) t / a t + hubble a t ^ 2) + Λ) * a t ^ 2 =
        (8 * Real.pi * Gnewton * p) * a t ^ 2 := by
    linarith
  have hred := mul_right_cancel₀ ha2 hE'
  have hI' : hubble a t ^ 2 = (8 * Real.pi * Gnewton / 3) * ρ + Λ / 3 := hI
  have h2 : (2 : ℝ) ≠ 0 := by norm_num
  have hstep :
      deriv (deriv a) t / a t =
        (Λ - 8 * Real.pi * Gnewton * p - hubble a t ^ 2) / 2 := by
    apply mul_left_cancel₀ h2
    field_simp [h2, ha0] at hred ⊢
    linarith
  rw [hstep, hI']
  field_simp
  ring

/-- Continuity from Friedmann I (as an identity of functions) and Friedmann II. -/
lemma continuity_of_friedmann
    (h : Regular a) (Gnewton Λ : ℝ) (ρ p : ℝ → ℝ)
    (hG : Gnewton ≠ 0)
    (hρ : Differentiable ℝ ρ)
    (hI : ∀ t, FriedmannI a Gnewton Λ (ρ t) t)
    (hII : ∀ t, FriedmannII a Gnewton Λ (ρ t) (p t) t)
    (t : ℝ) :
    deriv ρ t + 3 * hubble a t * (ρ t + p t) = 0 := by
  have hπ : Real.pi ≠ 0 := Real.pi_pos.ne'
  have h3 : (3 : ℝ) ≠ 0 := by norm_num
  have hHdiff : Differentiable ℝ (hubble a) := by
    intro τ
    exact (h.2.1 τ).div (h.1 τ) (h.ne_zero τ)
  have hfun :
      (fun τ => hubble a τ ^ 2) =
        fun τ => (8 * Real.pi * Gnewton / 3) * ρ τ + Λ / 3 :=
    funext fun τ => hI τ
  have hdot : deriv (fun τ => hubble a τ ^ 2) t =
      deriv (fun τ => (8 * Real.pi * Gnewton / 3) * ρ τ + Λ / 3) t := by
    rw [hfun]
  have lhs : deriv (fun τ => hubble a τ ^ 2) t =
      2 * hubble a t * deriv (hubble a) t := by
    have hmul := deriv_fun_mul (hHdiff t) (hHdiff t)
    have hpow :
        deriv (fun τ => hubble a τ * hubble a τ) t =
          deriv (hubble a) t * hubble a t + hubble a t * deriv (hubble a) t :=
      hmul
    have hsq : (fun τ => hubble a τ ^ 2) = fun τ => hubble a τ * hubble a τ := by
      ext τ; ring
    rw [hsq, hpow]
    ring
  have rhs : deriv (fun τ => (8 * Real.pi * Gnewton / 3) * ρ τ + Λ / 3) t =
      (8 * Real.pi * Gnewton / 3) * deriv ρ t := by
    have hmul : DifferentiableAt ℝ (fun τ => (8 * Real.pi * Gnewton / 3) * ρ τ) t :=
      (hρ t).const_mul _
    have hconst : DifferentiableAt ℝ (fun _ : ℝ => Λ / 3) t := differentiableAt_const _
    rw [deriv_fun_add hmul hconst]
    simp [deriv_const]
  have h2H : 2 * hubble a t * deriv (hubble a) t =
      (8 * Real.pi * Gnewton / 3) * deriv ρ t := by
    rw [← lhs, hdot, rhs]
  have hHdot : deriv (hubble a) t = -4 * Real.pi * Gnewton * (ρ t + p t) := by
    have hkin := hubble_dot_plus_sq a h t
    have hIt := hI t
    have hIIt := hII t
    dsimp [FriedmannI, FriedmannII] at hIt hIIt
    have hdiff :
        deriv (deriv a) t / a t - hubble a t ^ 2 =
          -4 * Real.pi * Gnewton * (ρ t + p t) := by
      rw [hIIt, hIt]
      ring
    linarith
  have : 2 * hubble a t * (-4 * Real.pi * Gnewton * (ρ t + p t)) =
      (8 * Real.pi * Gnewton / 3) * deriv ρ t := by
    rw [← h2H, hHdot]
  field_simp [hG, hπ, h3] at this
  linarith

end CosmoProofs.Gravity.FriedmannEq
