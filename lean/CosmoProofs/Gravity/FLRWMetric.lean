/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CosmoProofs.DiffGeom.Connection
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# Flat FLRW metric in Cartesian comoving coordinates

\[
\mathrm{d}s^{2}=-\mathrm{d}t^{2}+a(t)^{2}\delta_{ij}\,\mathrm{d}x^{i}\mathrm{d}x^{j}.
\]
-/

open Finset BigOperators
open CosmoProofs.DiffGeom.Index
open CosmoProofs.DiffGeom.Connection

noncomputable section

namespace CosmoProofs.Gravity.FLRWMetric

def hubble (a : ℝ → ℝ) (t : ℝ) : ℝ :=
  deriv a t / a t

lemma deriv_a_sq (a : ℝ → ℝ) (t : ℝ) (ha : DifferentiableAt ℝ a t) :
    deriv (fun τ => a τ ^ 2) t = 2 * a t * deriv a t := by
  have h : (fun τ => a τ ^ 2) = fun τ => a τ * a τ := by
    ext τ; ring
  rw [h, deriv_fun_mul ha ha]
  ring

lemma accel_eq_hubble_dot_plus_sq
    (a : ℝ → ℝ) (t : ℝ)
    (ha : DifferentiableAt ℝ a t)
    (ha' : DifferentiableAt ℝ (deriv a) t)
    (ha0 : a t ≠ 0) :
    deriv (deriv a) t / a t =
      deriv (hubble a) t + hubble a t ^ 2 := by
  unfold hubble
  rw [deriv_fun_div ha' ha ha0]
  field_simp [ha0]
  ring

def g (a : ℝ → ℝ) (t : ℝ) (μ ν : Idx) : ℝ :=
  if μ = time ∧ ν = time then (-1 : ℝ)
  else if μ = ν then a t ^ 2
  else 0

def gInv (a : ℝ → ℝ) (t : ℝ) (μ ν : Idx) : ℝ :=
  if μ = time ∧ ν = time then (-1 : ℝ)
  else if μ = ν then 1 / a t ^ 2
  else 0

lemma g_time_time (a : ℝ → ℝ) (t : ℝ) : g a t time time = -1 := by
  simp [g, time]

lemma g_space_diag (a : ℝ → ℝ) (t : ℝ) {i : Idx} (hi : i ≠ time) :
    g a t i i = a t ^ 2 := by
  unfold g
  rw [if_neg (hi ∘ And.left)]
  simp

lemma g_off (a : ℝ → ℝ) (t : ℝ) {μ ν : Idx} (h : μ ≠ ν) :
    g a t μ ν = 0 := by
  unfold g
  rw [if_neg (fun hp => h (hp.1.trans hp.2.symm)), if_neg h]

lemma gInv_time_time (a : ℝ → ℝ) (t : ℝ) : gInv a t time time = -1 := by
  simp [gInv, time]

lemma gInv_space_diag (a : ℝ → ℝ) (t : ℝ) {i : Idx} (hi : i ≠ time) :
    gInv a t i i = 1 / a t ^ 2 := by
  unfold gInv
  rw [if_neg (hi ∘ And.left)]
  simp

lemma gInv_off (a : ℝ → ℝ) (t : ℝ) {μ ν : Idx} (h : μ ≠ ν) :
    gInv a t μ ν = 0 := by
  unfold gInv
  rw [if_neg (fun hp => h (hp.1.trans hp.2.symm)), if_neg h]

lemma inverseLaw (a : ℝ → ℝ) (t : ℝ) (ha : a t ≠ 0) (ρ ν : Idx) :
    ∑ σ : Idx, gInv a t ρ σ * g a t σ ν = δ ρ ν := by
  rw [sum_eq_single (a := ρ)]
  · by_cases hρt : ρ = time
    · subst hρt
      by_cases hνt : ν = time
      · subst hνt
        simp [gInv_time_time, g_time_time, δ]
      · rw [gInv_time_time, g_off a t (Ne.symm hνt)]
        simp [δ, Ne.symm hνt]
    · by_cases hνρ : ν = ρ
      · subst hνρ
        rw [gInv_space_diag a t hρt, g_space_diag a t hρt]
        simp [δ, ha]
      · rw [gInv_space_diag a t hρt, g_off a t (Ne.symm hνρ)]
        simp [δ, Ne.symm hνρ]
  · intro σ _ hs
    rw [gInv_off a t (Ne.symm hs)]
    simp
  · intro hne
    exact (hne (mem_univ ρ)).elim

lemma metricSymmetric (a : ℝ → ℝ) (t : ℝ) (μ ν : Idx) :
    g a t μ ν = g a t ν μ := by
  unfold g
  aesop

lemma inverseSymmetric (a : ℝ → ℝ) (t : ℝ) (μ ν : Idx) :
    gInv a t μ ν = gInv a t ν μ := by
  unfold gInv
  aesop

def dg (a : ℝ → ℝ) (t : ℝ) (k μ ν : Idx) : ℝ :=
  if k = time ∧ μ = ν ∧ μ ≠ time then deriv (fun τ => a τ ^ 2) t else 0

lemma dg_space_time (a : ℝ → ℝ) (t : ℝ)
    (ha : DifferentiableAt ℝ a t) {i : Idx} (hi : i ≠ time) :
    dg a t time i i = 2 * a t * deriv a t := by
  unfold dg
  rw [if_pos ⟨rfl, rfl, hi⟩, deriv_a_sq a t ha]

lemma dg_zero_spatial_dir (a : ℝ → ℝ) (t : ℝ) {k μ ν : Idx} (hk : k ≠ time) :
    dg a t k μ ν = 0 := by
  unfold dg
  rw [if_neg (fun hp => hk hp.1)]

lemma dg_zero_time_comp (a : ℝ → ℝ) (t : ℝ) {μ ν : Idx}
    (h : μ = time ∨ ν = time ∨ μ ≠ ν) :
    dg a t time μ ν = 0 := by
  unfold dg
  rw [if_neg]
  rcases h with h | h | h
  · intro hp; exact hp.2.2 h
  · intro hp; exact hp.2.2 (h ▸ hp.2.1)
  · intro hp; exact h hp.2.1

def chartMetric (a : ℝ → ℝ) (t : ℝ) : ChartMetric where
  g := g a t
  gInv := gInv a t
  dg := dg a t

lemma dgSymmetric_chart (a : ℝ → ℝ) (t : ℝ) :
    dgSymmetric (chartMetric a t) := by
  intro k μ ν
  change dg a t k μ ν = dg a t k ν μ
  unfold dg
  by_cases hk : k = time
  · by_cases hμν : μ = ν
    · subst hμν
      rfl
    · simp [hk, hμν, eq_comm]
  · simp [hk]

lemma chartInverseLaw (a : ℝ → ℝ) (t : ℝ) (ha : a t ≠ 0) :
    CosmoProofs.DiffGeom.Connection.inverseLaw (chartMetric a t) :=
  inverseLaw a t ha

lemma chartMetricSymmetric (a : ℝ → ℝ) (t : ℝ) :
    CosmoProofs.DiffGeom.Connection.metricSymmetric (chartMetric a t) :=
  metricSymmetric a t

lemma chartInverseSymmetric (a : ℝ → ℝ) (t : ℝ) :
    CosmoProofs.DiffGeom.Connection.inverseSymmetric (chartMetric a t) :=
  inverseSymmetric a t

/-- Flat FLRW Levi-Civita is metric compatible. -/
lemma flrw_leviCivita_compatible (a : ℝ → ℝ) (t : ℝ) (ha : a t ≠ 0)
    (k μ ν : Idx) :
    covDerivMetric (chartMetric a t) k μ ν = 0 :=
  leviCivita_compatible (chartMetric a t)
    (chartInverseLaw a t ha) (chartMetricSymmetric a t)
    (chartInverseSymmetric a t) (dgSymmetric_chart a t) k μ ν

end CosmoProofs.Gravity.FLRWMetric
