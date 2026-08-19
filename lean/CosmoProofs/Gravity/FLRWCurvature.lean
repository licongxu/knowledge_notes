/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CosmoProofs.DiffGeom.Curvature
import CosmoProofs.Gravity.FLRWConnection
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# Ricci and Einstein tensor of flat FLRW

The connection of `FLRWConnection` is packed as a `ConnectionField`. Ricci is
the coordinate contraction of Riemann (`DiffGeom.Curvature.ricci`), not a
hand-inserted textbook formula. The Einstein tensor is
\(G_{\mu\nu}=R_{\mu\nu}-\tfrac12 R\,g_{\mu\nu}\). Evaluating the \(00\) and
spatial components yields

\[
R_{00}=-3\frac{\ddot a}{a},\qquad
R_{ij}=\Bigl(\frac{\ddot a}{a}+2H^{2}\Bigr)a^{2}\delta_{ij},\qquad
R=6\Bigl(\frac{\ddot a}{a}+H^{2}\Bigr),
\]

\[
G_{00}=3H^{2},\qquad
G_{ij}=-\bigl(2\ddot a/a+H^{2}\bigr)a^{2}\delta_{ij}.
\]
-/

open Finset BigOperators
open CosmoProofs.DiffGeom.Index
open CosmoProofs.DiffGeom.Connection
open CosmoProofs.DiffGeom.Curvature
open CosmoProofs.Gravity.FLRWMetric
open CosmoProofs.Gravity.FLRWConnection

noncomputable section

namespace CosmoProofs.Gravity.FLRWCurvature

variable (a : ℝ → ℝ)

/-- Global regularity used to differentiate Christoffel identities. -/
def Regular (a : ℝ → ℝ) : Prop :=
  Differentiable ℝ a ∧ Differentiable ℝ (deriv a) ∧ ∀ t, 0 < a t

lemma Regular.ne_zero {a : ℝ → ℝ} (h : Regular a) (t : ℝ) : a t ≠ 0 :=
  (h.2.2 t).ne'

lemma Regular.diffAt {a : ℝ → ℝ} (h : Regular a) (t : ℝ) : DifferentiableAt ℝ a t :=
  h.1 t

/-- FLRW Levi-Civita connection as a `ConnectionField` at time `t`. -/
def flrwField (t : ℝ) : ConnectionField where
  Gamma := Gamma a t
  dGamma := dGamma a t

lemma flrwField_Gamma (t : ℝ) (ρ μ ν : Idx) :
    (flrwField a t).Gamma ρ μ ν = Gamma a t ρ μ ν :=
  rfl

lemma flrwField_dGamma (t : ℝ) (k ρ μ ν : Idx) :
    (flrwField a t).dGamma k ρ μ ν = dGamma a t k ρ μ ν :=
  rfl

lemma Gamma_i0i_eq_hubble (h : Regular a) (t : ℝ) {i : Idx} (hi : i ≠ time) :
    Gamma a t i time i = hubble a t := by
  have := Gamma_i0j a t (h.diffAt t) (h.ne_zero t) hi hi
  simpa [δ_self] using this

lemma Gamma_ii0_eq_hubble (h : Regular a) (t : ℝ) {i : Idx} (hi : i ≠ time) :
    Gamma a t i i time = hubble a t := by
  have := Gamma_ij0 a t (h.diffAt t) (h.ne_zero t) hi hi
  simpa [δ_self] using this

lemma Gamma_i0i_fun (h : Regular a) {i : Idx} (hi : i ≠ time) :
    (fun τ => Gamma a τ i time i) = hubble a :=
  funext fun τ => Gamma_i0i_eq_hubble a h τ hi

lemma Gamma_ii0_fun (h : Regular a) {i : Idx} (hi : i ≠ time) :
    (fun τ => Gamma a τ i i time) = hubble a :=
  funext fun τ => Gamma_ii0_eq_hubble a h τ hi

lemma deriv_Gamma_0ij (h : Regular a) (t : ℝ) {i j : Idx}
    (hi : i ≠ time) (hj : j ≠ time) :
    deriv (fun τ => Gamma a τ time i j) t =
      (deriv a t ^ 2 + a t * deriv (deriv a) t) * δ i j := by
  by_cases hij : i = j
  · subst hij
    have heq : (fun τ => Gamma a τ time i i) = fun τ => a τ * deriv a τ := by
      funext τ
      simpa [δ_self] using Gamma_0ij a τ (h.diffAt τ) hi hi
    rw [heq, δ_self, mul_one]
    simpa [pow_two] using deriv_fun_mul (h.diffAt t) (h.2.1 t)
  · have heq : (fun τ => Gamma a τ time i j) = fun _ => 0 := by
      funext τ
      simpa [δ_of_ne hij] using Gamma_0ij a τ (h.diffAt τ) hi hj
    rw [heq, δ_of_ne hij, mul_zero]
    simp

lemma deriv_Gamma_ii0 (h : Regular a) (t : ℝ) {i : Idx} (hi : i ≠ time) :
    deriv (fun τ => Gamma a τ i i time) t = deriv (hubble a) t := by
  simpa [Gamma_ii0_fun a h hi]

/-- \(\sum_{i,j\in\mathrm{space}} H\delta_{ij}H\delta_{ji}=3H^{2}\). -/
lemma sum_space_hubble_sq (H : ℝ) :
    ∑ i ∈ space, ∑ j ∈ space, (H * δ i j) * (H * δ j i) = 3 * H ^ 2 := by
  have inner : ∀ i ∈ space, ∑ j ∈ space, (H * δ i j) * (H * δ j i) = H ^ 2 := by
    intro i hi
    rw [sum_eq_single i]
    · simp [δ_self]
      ring
    · intro j _ hij
      simp [δ_of_ne hij]
    · intro hne
      exact (hne hi).elim
  rw [sum_congr rfl inner, sum_const, nsmul_eq_mul, card_space]
  ring

lemma christoffel_quad_00_space (h : Regular a) (t : ℝ) :
    ∑ i ∈ space, ∑ j ∈ space, Gamma a t i time j * Gamma a t j time i =
      3 * hubble a t ^ 2 := by
  have hfun :
      ∑ i ∈ space, ∑ j ∈ space, Gamma a t i time j * Gamma a t j time i =
        ∑ i ∈ space, ∑ j ∈ space,
          (hubble a t * δ i j) * (hubble a t * δ j i) := by
    apply sum_congr rfl
    intro i hi
    apply sum_congr rfl
    intro j hj
    rw [Gamma_i0j a t (h.diffAt t) (h.ne_zero t) (mem_space.mp hi) (mem_space.mp hj),
      Gamma_i0j a t (h.diffAt t) (h.ne_zero t) (mem_space.mp hj) (mem_space.mp hi)]
  rw [hfun, sum_space_hubble_sq]

/-- Quadratic Christoffel piece of \(R_{00}\), summed over all four indices. -/
lemma christoffel_quad_00 (h : Regular a) (t : ℝ) :
    ∑ ρ : Idx, ∑ k : Idx, Gamma a t ρ time k * Gamma a t k ρ time =
      3 * hubble a t ^ 2 := by
  rw [sum_univ_eq_time_add_space]
  have htime :
      ∑ k : Idx, Gamma a t time time k * Gamma a t k time time = 0 := by
    apply sum_eq_zero
    intro k _
    rw [Gamma_rho_00 a t k, mul_zero]
  rw [htime, zero_add]
  have inner :
      ∀ i ∈ space, ∑ k : Idx, Gamma a t i time k * Gamma a t k i time =
        ∑ j ∈ space, Gamma a t i time j * Gamma a t j time i := by
    intro i hi
    rw [sum_univ_eq_time_add_space]
    have h0 : Gamma a t i time time * Gamma a t time i time = 0 := by
      rw [Gamma_i00 a t (mem_space.mp hi), zero_mul]
    rw [h0, zero_add]
    apply sum_congr rfl
    intro j _
    congr 1
    exact christoffel_symm (chartMetric a t) (dgSymmetric_chart a t) j i time
  rw [sum_congr rfl inner]
  simpa using christoffel_quad_00_space a h t

lemma christoffel_trace_quad_00 (t : ℝ) :
    ∑ ρ : Idx, ∑ k : Idx, Gamma a t ρ ρ k * Gamma a t k time time = 0 := by
  apply sum_eq_zero
  intro ρ _
  apply sum_eq_zero
  intro k _
  rw [Gamma_rho_00 a t k, mul_zero]

lemma sum_dGamma_rho_Gamma00 (t : ℝ) :
    ∑ ρ : Idx, dGamma a t ρ ρ time time = 0 := by
  rw [sum_univ_eq_time_add_space]
  have h0 : dGamma a t time time time time = 0 := by
    rw [dGamma_time, deriv_Gamma_rho_00]
  have hs : ∑ i ∈ space, dGamma a t i i time time = 0 := by
    apply sum_eq_zero
    intro i hi
    exact @dGamma_space a t i (mem_space.mp hi) i time time
  rw [h0, hs, zero_add]

lemma sum_dGamma_time_trace0 (h : Regular a) (t : ℝ) :
    ∑ ρ : Idx, dGamma a t time ρ ρ time = 3 * deriv (hubble a) t := by
  rw [sum_univ_eq_time_add_space]
  have h0 : dGamma a t time time time time = 0 := by
    rw [dGamma_time, deriv_Gamma_rho_00]
  have hs :
      ∑ i ∈ space, dGamma a t time i i time = 3 * deriv (hubble a) t := by
    have hf : ∀ i ∈ space, dGamma a t time i i time = deriv (hubble a) t := by
      intro i hi
      rw [dGamma_time, deriv_Gamma_ii0 a h t (mem_space.mp hi)]
    rw [sum_congr rfl hf, sum_const, nsmul_eq_mul, card_space]
    norm_cast
  rw [h0, zero_add, hs]

/-- \(\dot H+H^{2}=\ddot a/a\). -/
lemma hubble_dot_plus_sq (h : Regular a) (t : ℝ) :
    deriv (hubble a) t + hubble a t ^ 2 = deriv (deriv a) t / a t :=
  (accel_eq_hubble_dot_plus_sq a t (h.diffAt t) (h.2.1 t) (h.ne_zero t)).symm

lemma ricci00_eq (h : Regular a) (t : ℝ) :
    ricci (flrwField a t) time time =
      -3 * (deriv (hubble a) t + hubble a t ^ 2) := by
  rw [ricci_eq_expanded]
  unfold ricciExpanded
  simp only [flrwField_Gamma, flrwField_dGamma]
  rw [sum_dGamma_rho_Gamma00, sum_dGamma_time_trace0 a h t,
    christoffel_trace_quad_00, christoffel_quad_00 a h t]
  ring

lemma ricci00_accel (h : Regular a) (t : ℝ) :
    ricci (flrwField a t) time time = -3 * (deriv (deriv a) t / a t) := by
  rw [ricci00_eq a h t, hubble_dot_plus_sq a h t]

/-- Named alias used by `FriedmannEq`. -/
def ricci00 (_h : Regular a) (t : ℝ) : ℝ :=
  ricci (flrwField a t) time time

lemma ricci00_def (_h : Regular a) (t : ℝ) :
    ricci00 a _h t = ricci (flrwField a t) time time :=
  rfl

/-! ## Spatial Ricci \(R_{ij}\) -/

lemma Gamma_trace0_sum (h : Regular a) (t : ℝ) :
    ∑ ρ : Idx, Gamma a t ρ ρ time = 3 * hubble a t := by
  rw [sum_univ_eq_time_add_space, Gamma_000]
  have hs : ∑ i ∈ space, Gamma a t i i time = 3 * hubble a t := by
    have hf : ∀ i ∈ space, Gamma a t i i time = hubble a t := by
      intro i hi
      exact Gamma_ii0_eq_hubble a h t (mem_space.mp hi)
    rw [sum_congr rfl hf, sum_const, nsmul_eq_mul, card_space]
    norm_cast
  rw [zero_add, hs]

lemma Gamma_trace_space (t : ℝ) {k : Idx} (hk : k ≠ time) :
    ∑ ρ : Idx, Gamma a t ρ ρ k = 0 := by
  rw [sum_univ_eq_time_add_space]
  have h0 : Gamma a t time time k = 0 := Gamma_00i a t hk
  have hs : ∑ i ∈ space, Gamma a t i i k = 0 := by
    apply sum_eq_zero
    intro i hi
    exact Gamma_ijk a t (mem_space.mp hi) (mem_space.mp hi) hk
  rw [h0, hs, zero_add]

lemma dGamma_spatial_dir (t : ℝ) {j : Idx} (hj : j ≠ time) (ρ μ ν : Idx) :
    dGamma a t j ρ μ ν = 0 :=
  dGamma_space a t hj ρ μ ν

lemma sum_dGamma_rho_spatial (h : Regular a) (t : ℝ) {i j : Idx}
    (hi : i ≠ time) (hj : j ≠ time) :
    ∑ ρ : Idx, dGamma a t ρ ρ j i =
      (deriv a t ^ 2 + a t * deriv (deriv a) t) * δ j i := by
  rw [sum_univ_eq_time_add_space]
  have hs : ∑ k ∈ space, dGamma a t k k j i = 0 := by
    apply sum_eq_zero
    intro k hk
    exact @dGamma_space a t k (mem_space.mp hk) k j i
  rw [dGamma_time, deriv_Gamma_0ij a h t hj hi, hs, add_zero]

lemma sum_dGamma_j_trace (t : ℝ) {i j : Idx} (hj : j ≠ time) :
    ∑ ρ : Idx, dGamma a t j ρ ρ i = 0 := by
  apply sum_eq_zero
  intro ρ _
  exact dGamma_spatial_dir a t hj ρ ρ i

lemma christoffel_trace_quad_space (h : Regular a) (t : ℝ) {i j : Idx}
    (hi : i ≠ time) (hj : j ≠ time) :
    ∑ ρ : Idx, ∑ k : Idx, Gamma a t ρ ρ k * Gamma a t k j i =
      3 * deriv a t ^ 2 * δ j i := by
  have hk :
      ∑ k : Idx, (∑ ρ : Idx, Gamma a t ρ ρ k) * Gamma a t k j i =
        (3 * hubble a t) * Gamma a t time j i := by
    rw [sum_univ_eq_time_add_space]
    have hsp : ∑ k ∈ space, (∑ ρ : Idx, Gamma a t ρ ρ k) * Gamma a t k j i = 0 := by
      apply sum_eq_zero
      intro k hk
      rw [Gamma_trace_space a t (mem_space.mp hk), zero_mul]
    rw [Gamma_trace0_sum a h t, hsp, add_zero]
  have hswap :
      ∑ ρ : Idx, ∑ k : Idx, Gamma a t ρ ρ k * Gamma a t k j i =
        ∑ k : Idx, (∑ ρ : Idx, Gamma a t ρ ρ k) * Gamma a t k j i := by
    rw [sum_comm]
    apply sum_congr rfl
    intro k _
    rw [← sum_mul]
  rw [hswap, hk, Gamma_0ij a t (h.diffAt t) hj hi]
  unfold hubble
  have : (3 * (deriv a t / a t)) * (a t * deriv a t * δ j i) =
      3 * deriv a t ^ 2 * δ j i := by
    field_simp [h.ne_zero t]
  exact this

lemma quad_space_time_space (h : Regular a) (t : ℝ) {i j : Idx}
    (hi : i ≠ time) (hj : j ≠ time) :
    ∑ k ∈ space, Gamma a t time j k * Gamma a t k time i =
      deriv a t ^ 2 * δ i j := by
  have hfun :
      ∑ k ∈ space, Gamma a t time j k * Gamma a t k time i =
        ∑ k ∈ space, (a t * deriv a t * δ j k) * (hubble a t * δ k i) := by
    apply sum_congr rfl
    intro k hk
    rw [Gamma_0ij a t (h.diffAt t) hj (mem_space.mp hk),
      Gamma_i0j a t (h.diffAt t) (h.ne_zero t) (mem_space.mp hk) hi]
  rw [hfun]
  rw [sum_eq_single (a := i)]
  · have hi' : i ∈ space := mem_space.mpr hi
    simp [δ_self, hubble]
    field_simp [h.ne_zero t]
    rw [δ_comm]
  · intro k hk hik
    simp [δ_of_ne hik]
  · intro hne
    exact (hne (mem_space.mpr hi)).elim

lemma quad_space_space_time (h : Regular a) (t : ℝ) {i j : Idx}
    (hi : i ≠ time) (hj : j ≠ time) :
    ∑ ρ ∈ space, Gamma a t ρ j time * Gamma a t time ρ i =
      deriv a t ^ 2 * δ i j := by
  have hfun :
      ∑ ρ ∈ space, Gamma a t ρ j time * Gamma a t time ρ i =
        ∑ ρ ∈ space, (hubble a t * δ ρ j) * (a t * deriv a t * δ ρ i) := by
    apply sum_congr rfl
    intro ρ hρ
    rw [Gamma_ij0 a t (h.diffAt t) (h.ne_zero t) (mem_space.mp hρ) hj,
      Gamma_0ij a t (h.diffAt t) (mem_space.mp hρ) hi]
  rw [hfun]
  rw [sum_eq_single (a := j)]
  · simp [δ_self, hubble]
    field_simp [h.ne_zero t]
    rw [δ_comm]
  · intro ρ _ hρj
    simp [δ_of_ne hρj]
  · intro hne
    exact (hne (mem_space.mpr hj)).elim

lemma christoffel_quad_space (h : Regular a) (t : ℝ) {i j : Idx}
    (hi : i ≠ time) (hj : j ≠ time) :
    ∑ ρ : Idx, ∑ k : Idx, Gamma a t ρ j k * Gamma a t k ρ i =
      2 * deriv a t ^ 2 * δ i j := by
  rw [sum_univ_eq_time_add_space]
  -- ρ = time
  have hρ0 :
      ∑ k : Idx, Gamma a t time j k * Gamma a t k time i =
        deriv a t ^ 2 * δ i j := by
    rw [sum_univ_eq_time_add_space]
    have hk0 : Gamma a t time j time * Gamma a t time time i = 0 := by
      rw [Gamma_0i0 a t hj, zero_mul]
    rw [hk0, zero_add, quad_space_time_space a h t hi hj]
  -- ρ spatial: only k = time survives
  have hρs :
      ∑ ρ ∈ space, ∑ k : Idx, Gamma a t ρ j k * Gamma a t k ρ i =
        deriv a t ^ 2 * δ i j := by
    have inner :
        ∀ ρ ∈ space, ∑ k : Idx, Gamma a t ρ j k * Gamma a t k ρ i =
          Gamma a t ρ j time * Gamma a t time ρ i := by
      intro ρ hρ
      rw [sum_univ_eq_time_add_space]
      have hsp : ∑ k ∈ space, Gamma a t ρ j k * Gamma a t k ρ i = 0 := by
        apply sum_eq_zero
        intro k hk
        rw [Gamma_ijk a t (mem_space.mp hρ) hj (mem_space.mp hk), zero_mul]
      rw [hsp, add_zero]
    rw [sum_congr rfl inner, quad_space_space_time a h t hi hj]
  rw [hρ0, hρs]
  ring

lemma ricci_space_eq (h : Regular a) (t : ℝ) {i j : Idx}
    (hi : i ≠ time) (hj : j ≠ time) :
    ricci (flrwField a t) i j =
      (deriv (deriv a) t / a t + 2 * hubble a t ^ 2) * a t ^ 2 * δ i j := by
  rw [ricci_eq_expanded]
  unfold ricciExpanded
  simp only [flrwField_Gamma, flrwField_dGamma]
  rw [sum_dGamma_rho_spatial a h t hi hj, sum_dGamma_j_trace a t hj,
    christoffel_trace_quad_space a h t hi hj, christoffel_quad_space a h t hi hj]
  have ha0 := h.ne_zero t
  have hδ : δ j i = δ i j := δ_comm j i
  rw [hδ, sub_zero]
  unfold hubble
  field_simp [ha0]
  ring

def ricciSpace (_h : Regular a) (t : ℝ) (i j : Idx) : ℝ :=
  ricci (flrwField a t) i j

lemma ricciSpace_eq (h : Regular a) (t : ℝ) {i j : Idx}
    (hi : i ≠ time) (hj : j ≠ time) :
    ricciSpace a h t i j =
      (deriv (deriv a) t / a t + 2 * hubble a t ^ 2) * a t ^ 2 * δ i j :=
  ricci_space_eq a h t hi hj

/-! ## Scalar curvature and Einstein tensor -/

lemma scalar_eq (h : Regular a) (t : ℝ) :
    scalar (gInv a t) (flrwField a t) =
      6 * (deriv (deriv a) t / a t + hubble a t ^ 2) := by
  unfold scalar
  have hdiag :
      ∑ μ : Idx, ∑ ν : Idx, gInv a t μ ν * ricci (flrwField a t) μ ν =
        ∑ μ : Idx, gInv a t μ μ * ricci (flrwField a t) μ μ := by
    apply sum_congr rfl
    intro μ _
    rw [sum_eq_single (a := μ)]
    · intro ν _ hν
      rw [gInv_off a t hν.symm, zero_mul]
    · intro hne
      exact (hne (mem_univ μ)).elim
  rw [hdiag, sum_univ_eq_time_add_space, gInv_time_time, ricci00_accel a h t]
  have hsp :
      ∑ i ∈ space, gInv a t i i * ricci (flrwField a t) i i =
        3 * (deriv (deriv a) t / a t + 2 * hubble a t ^ 2) := by
    have hf : ∀ i ∈ space,
        gInv a t i i * ricci (flrwField a t) i i =
          deriv (deriv a) t / a t + 2 * hubble a t ^ 2 := by
      intro i hi
      have hi' : i ≠ time := mem_space.mp hi
      rw [gInv_space_diag a t hi', ricci_space_eq a h t hi' hi', δ_self]
      have ha0 := h.ne_zero t
      field_simp [ha0]
    rw [sum_congr rfl hf, sum_const, nsmul_eq_mul, card_space]
    norm_cast
  rw [hsp]
  simp only [neg_mul, mul_neg, neg_neg]
  ring

def einstein00 (_h : Regular a) (t : ℝ) : ℝ :=
  einstein (g a t) (gInv a t) (flrwField a t) time time

lemma einstein00_eq_three_H_sq (h : Regular a) (t : ℝ) :
    einstein00 a h t = 3 * hubble a t ^ 2 := by
  unfold einstein00 einstein
  rw [ricci00_accel a h t, scalar_eq a h t, g_time_time]
  ring

def einsteinSpace (_h : Regular a) (t : ℝ) (i j : Idx) : ℝ :=
  einstein (g a t) (gInv a t) (flrwField a t) i j

lemma einsteinSpace_eq (h : Regular a) (t : ℝ) {i j : Idx}
    (hi : i ≠ time) (hj : j ≠ time) :
    einsteinSpace a h t i j =
      - (2 * deriv (deriv a) t / a t + hubble a t ^ 2) * a t ^ 2 * δ i j := by
  unfold einsteinSpace einstein
  rw [ricci_space_eq a h t hi hj, scalar_eq a h t]
  by_cases hij : i = j
  · subst hij
    rw [g_space_diag a t hi, δ_self]
    ring
  · rw [g_off a t hij, δ_of_ne hij]
    ring

end CosmoProofs.Gravity.FLRWCurvature
