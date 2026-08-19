/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CosmoProofs.Gravity.FLRWMetric
import Mathlib.Tactic

/-!
# Levi-Civita connection of flat FLRW

Apply the coordinate Christoffel formula to `FLRWMetric`. The only nonzero
symbols are

\[
\Gamma^{0}{}_{ij}=a\dot a\,\delta_{ij},\qquad
\Gamma^{i}{}_{0j}=\Gamma^{i}{}_{j0}=H\,\delta^{i}{}_{j}.
\]
-/

open Finset BigOperators
open CosmoProofs.DiffGeom.Index
open CosmoProofs.DiffGeom.Connection
open CosmoProofs.Gravity.FLRWMetric

noncomputable section

namespace CosmoProofs.Gravity.FLRWConnection

variable (a : ℝ → ℝ)

def Gamma (t : ℝ) (ρ μ ν : Idx) : ℝ :=
  christoffel (chartMetric a t) ρ μ ν

lemma Gamma_eq (t : ℝ) (ρ μ ν : Idx) :
    Gamma a t ρ μ ν =
      (1 / 2) * ∑ σ : Idx, gInv a t ρ σ *
        (dg a t μ ν σ + dg a t ν μ σ - dg a t σ μ ν) :=
  rfl

lemma Gamma_of_diag (t : ℝ) (ρ μ ν : Idx) :
    Gamma a t ρ μ ν =
      (1 / 2) * gInv a t ρ ρ *
        (dg a t μ ν ρ + dg a t ν μ ρ - dg a t ρ μ ν) := by
  unfold Gamma
  apply christoffel_of_diag
  intro σ hs
  exact gInv_off a t hs.symm

/-- \(\Gamma^{0}{}_{00}=0\). -/
lemma Gamma_000 (t : ℝ) : Gamma a t time time time = 0 := by
  rw [Gamma_of_diag]
  simp [gInv_time_time, dg, time]

/-- \(\Gamma^{0}{}_{0i}=0\). -/
lemma Gamma_00i (t : ℝ) {i : Idx} (hi : i ≠ time) :
    Gamma a t time time i = 0 := by
  rw [Gamma_of_diag]
  simp [gInv_time_time, dg, time, hi]

lemma Gamma_0i0 (t : ℝ) {i : Idx} (hi : i ≠ time) :
    Gamma a t time i time = 0 := by
  rw [show Gamma a t time i time = Gamma a t time time i from
    christoffel_symm (chartMetric a t) (dgSymmetric_chart a t) time i time]
  exact Gamma_00i a t hi

/-- \(\Gamma^{0}{}_{ij}=a\dot a\,\delta_{ij}\) on space. -/
lemma Gamma_0ij (t : ℝ) (ha : DifferentiableAt ℝ a t) {i j : Idx}
    (hi : i ≠ time) (hj : j ≠ time) :
    Gamma a t time i j = a t * deriv a t * δ i j := by
  rw [Gamma_of_diag]
  simp only [gInv_time_time]
  by_cases hij : i = j
  · subst hij
    rw [dg_zero_spatial_dir a t hi, dg_space_time a t ha hi]
    simp [δ]
    ring
  · rw [dg_zero_time_comp a t (Or.inr (Or.inr hij))]
    rw [dg_zero_spatial_dir a t hi, dg_zero_spatial_dir a t hj]
    simp [δ, hij]

/-- \(\Gamma^{i}{}_{00}=0\). -/
lemma Gamma_i00 (t : ℝ) {i : Idx} (hi : i ≠ time) :
    Gamma a t i time time = 0 := by
  rw [Gamma_of_diag]
  simp [gInv, dg, hi, time]

/-- \(\Gamma^{i}{}_{0j}=H\delta^{i}{}_{j}\). -/
lemma Gamma_i0j (t : ℝ) (ha : DifferentiableAt ℝ a t) (ha0 : a t ≠ 0)
    {i j : Idx} (hi : i ≠ time) (_hj : j ≠ time) :
    Gamma a t i time j = hubble a t * δ i j := by
  rw [Gamma_of_diag, gInv_space_diag a t hi]
  by_cases hij : i = j
  · subst hij
    have hdg := dg_space_time a t ha hi
    have hz : dg a t i time i = 0 := by simp [dg, hi, time]
    unfold hubble
    simp [hdg, hz, δ]
    field_simp [ha0]
  · have h1 : dg a t time j i = 0 := by simp [dg, Ne.symm hij, time]
    have h2 : dg a t j time i = 0 := by simp [dg, time]
    have h3 : dg a t i time j = 0 := by simp [dg, time]
    simp [h1, h2, h3, δ, hij, hubble]

lemma Gamma_ij0 (t : ℝ) (ha : DifferentiableAt ℝ a t) (ha0 : a t ≠ 0)
    {i j : Idx} (hi : i ≠ time) (hj : j ≠ time) :
    Gamma a t i j time = hubble a t * δ i j := by
  rw [show Gamma a t i j time = Gamma a t i time j from
    christoffel_symm (chartMetric a t) (dgSymmetric_chart a t) i j time]
  exact Gamma_i0j a t ha ha0 hi hj

/-- Spatial \(\Gamma^{i}{}_{jk}=0\) (Cartesian, flat, homogeneous). -/
lemma Gamma_ijk (t : ℝ) {i j k : Idx}
    (hi : i ≠ time) (_hj : j ≠ time) (_hk : k ≠ time) :
    Gamma a t i j k = 0 := by
  rw [Gamma_of_diag, gInv_space_diag a t hi]
  rw [dg_zero_spatial_dir a t _hj, dg_zero_spatial_dir a t _hk, dg_zero_spatial_dir a t hi]
  ring

/-- Time derivative of a Christoffel, vanishing for spatial derivatives. -/
def dGamma (t : ℝ) (k ρ μ ν : Idx) : ℝ :=
  if k = time then deriv (fun τ => Gamma a τ ρ μ ν) t else 0

lemma dGamma_space (t : ℝ) {k : Idx} (hk : k ≠ time) (ρ μ ν : Idx) :
    dGamma a t k ρ μ ν = 0 := by
  unfold dGamma
  rw [if_neg hk]

lemma dGamma_time (t : ℝ) (ρ μ ν : Idx) :
    dGamma a t time ρ μ ν = deriv (fun τ => Gamma a τ ρ μ ν) t := by
  simp [dGamma]

/-- \(\Gamma^{\rho}{}_{00}=0\) for every \(\rho\). -/
lemma Gamma_rho_00 (t : ℝ) (ρ : Idx) : Gamma a t ρ time time = 0 := by
  by_cases hρ : ρ = time
  · subst hρ
    exact Gamma_000 a t
  · exact Gamma_i00 a t hρ

lemma Gamma_rho_00_fun (ρ : Idx) :
    (fun τ => Gamma a τ ρ time time) = fun _ => 0 :=
  funext fun τ => Gamma_rho_00 a τ ρ

lemma deriv_Gamma_rho_00 (t : ℝ) (ρ : Idx) :
    deriv (fun τ => Gamma a τ ρ time time) t = 0 := by
  rw [Gamma_rho_00_fun]
  simp

end CosmoProofs.Gravity.FLRWConnection
