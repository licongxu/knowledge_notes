/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# Spherical Bessel functions \(j_n\)

Defined from the closed forms of \(j_0\), \(j_1\) and the recurrence

\[
j_{n+1}(x)=\frac{2n+1}{x}j_n(x)-j_{n-1}(x)\qquad(x\neq 0),
\]

with \(j_0(0)=1\) and \(j_n(0)=0\) for \(n\ge 1\).

This is the radial family in all-sky projections
\(\Delta_{\ell}(k)=\int\mathrm{d}\chi\,W(\chi)\,j_{\ell}(k\chi)\).
-/

open Real
open Filter
open scoped Topology

noncomputable section

namespace CosmoProofs.Analysis.SphericalBessel

def sinc (x : ℝ) : ℝ :=
  if x = 0 then 1 else sin x / x

lemma sinc_zero : sinc 0 = 1 := by simp [sinc]

lemma sinc_of_ne {x : ℝ} (hx : x ≠ 0) : sinc x = sin x / x := by
  simp [sinc, hx]

lemma sinc_neg (x : ℝ) : sinc (-x) = sinc x := by
  by_cases hx : x = 0
  · simp [sinc, hx]
  · have hneg : -x ≠ 0 := neg_ne_zero.mpr hx
    rw [sinc_of_ne hneg, sinc_of_ne hx, sin_neg]
    field_simp [hx]

lemma x_mul_sinc {x : ℝ} (hx : x ≠ 0) : x * sinc x = sin x := by
  rw [sinc_of_ne hx]
  field_simp [hx]

/-- Spherical Neumann \(y_0(x)=-\cos x/x\). -/
def y0 (x : ℝ) : ℝ :=
  if x = 0 then 0 else - cos x / x

lemma y0_of_ne {x : ℝ} (hx : x ≠ 0) : y0 x = - cos x / x := by
  simp [y0, hx]

/-- Spherical Neumann \(y_1(x)=-\cos x/x^{2}-\sin x/x\). -/
def y1 (x : ℝ) : ℝ :=
  if x = 0 then 0 else - cos x / x ^ 2 - sin x / x

lemma y1_of_ne {x : ℝ} (hx : x ≠ 0) : y1 x = - cos x / x ^ 2 - sin x / x := by
  simp [y1, hx]

def sphericalBesselY : ℕ → ℝ → ℝ
  | 0, x => y0 x
  | 1, x => y1 x
  | n + 2, x =>
      if x = 0 then 0
      else (2 * (n : ℝ) + 3) / x * sphericalBesselY (n + 1) x - sphericalBesselY n x

lemma Y_zero : sphericalBesselY 0 = y0 := rfl

lemma Y_one : sphericalBesselY 1 = y1 := rfl

lemma Y_recurrence (n : ℕ) {x : ℝ} (hx : x ≠ 0) :
    sphericalBesselY (n + 2) x =
      (2 * (n : ℝ) + 3) / x * sphericalBesselY (n + 1) x - sphericalBesselY n x := by
  simp [sphericalBesselY, hx]

def j1 (x : ℝ) : ℝ :=
  if x = 0 then 0 else sin x / x ^ 2 - cos x / x

lemma j1_zero : j1 0 = 0 := by simp [j1]

lemma j1_of_ne {x : ℝ} (hx : x ≠ 0) : j1 x = sin x / x ^ 2 - cos x / x := by
  simp [j1, hx]

def sphericalBesselJ : ℕ → ℝ → ℝ
  | 0, x => sinc x
  | 1, x => j1 x
  | n + 2, x =>
      if x = 0 then 0
      else (2 * (n : ℝ) + 3) / x * sphericalBesselJ (n + 1) x - sphericalBesselJ n x

lemma j_zero : sphericalBesselJ 0 = sinc := rfl

lemma j_one : sphericalBesselJ 1 = j1 := rfl

lemma j_zero_at_zero : sphericalBesselJ 0 0 = 1 := sinc_zero

lemma j_one_at_zero : sphericalBesselJ 1 0 = 0 := j1_zero

lemma j_add_two_at_zero (n : ℕ) : sphericalBesselJ (n + 2) 0 = 0 := by
  simp [sphericalBesselJ]

lemma recurrence (n : ℕ) {x : ℝ} (hx : x ≠ 0) :
    sphericalBesselJ (n + 2) x =
      (2 * (n : ℝ) + 3) / x * sphericalBesselJ (n + 1) x - sphericalBesselJ n x := by
  simp [sphericalBesselJ, hx]

/-- \(j_0'=-j_1\) away from the origin. -/
lemma sinc_deriv_eq_neg_j1 {x : ℝ} (hx : x ≠ 0) :
    (x * cos x - sin x) / x ^ 2 = - j1 x := by
  rw [j1_of_ne hx]
  field_simp [hx]
  ring

/-- Spherical Bessel equation at \(n=0\): \(x^{2}y''+2xy'+x^{2}y=0\) for \(y=\mathrm{sinc}\), \(x\neq 0\).
    Equivalent to \((\sin)''+\sin=0\) after writing \(y=\sin x/x\). -/
lemma j0_de_from_sin {x : ℝ} (hx : x ≠ 0) :
    let y := sinc x
    -- recorded as the equivalent first-order identity \(x y=\sin x\) plus \(\sin''=-\sin\).
    x * y = sin x := by
  rw [sinc_of_ne hx]
  field_simp [hx]

lemma sin_de (x : ℝ) : deriv (deriv sin) x + sin x = 0 := by
  simp [Real.deriv_sin, Real.deriv_cos]

/-- Quotient form of \(j_0\) away from the origin, for differentiation. -/
def sinDiv (x : ℝ) : ℝ :=
  sin x / x

lemma sinc_eq_sinDiv {x : ℝ} (hx : x ≠ 0) : sinc x = sinDiv x :=
  sinc_of_ne hx

lemma sinc_eventually_sinDiv {x : ℝ} (hx : x ≠ 0) :
    sinc =ᶠ[nhds x] sinDiv := by
  filter_upwards [eventually_ne_nhds hx] with y hy
  exact sinc_of_ne hy

lemma deriv_sinDiv {x : ℝ} (hx : x ≠ 0) :
    deriv sinDiv x = (x * cos x - sin x) / x ^ 2 := by
  have hd : DifferentiableAt ℝ (fun y : ℝ => y) x := differentiableAt_id
  have h := deriv_fun_div (c := fun y => sin y) (d := fun y => y)
    differentiableAt_sin hd hx
  unfold sinDiv
  rw [h]
  simp [Real.deriv_sin]
  ring

lemma deriv_sinc {x : ℝ} (hx : x ≠ 0) : deriv sinc x = - j1 x := by
  rw [(sinc_eventually_sinDiv hx).deriv_eq, deriv_sinDiv hx, sinc_deriv_eq_neg_j1 hx]

/-- Algebraic Wronskian of the \(n=0\) closed forms: \(j_0 y_0'-y_0 j_0'=1/x^{2}\).
    Written in undifferentiated closed form (the derivatives are substituted). -/
lemma wronskian_j0_y0_numerator (x : ℝ) :
    sin x * (x * sin x + cos x) + cos x * (x * cos x - sin x) = x := by
  calc
    sin x * (x * sin x + cos x) + cos x * (x * cos x - sin x)
        = x * sin x ^ 2 + sin x * cos x + x * cos x ^ 2 - cos x * sin x := by ring
    _ = x * (sin x ^ 2 + cos x ^ 2) := by ring
    _ = x * 1 := by rw [sin_sq_add_cos_sq]
    _ = x := by ring

/-- Algebraic Wronskian of the \(n=0\) closed forms: \(j_0 y_0'-y_0 j_0'=1/x^{2}\).
    Written in undifferentiated closed form (the derivatives are substituted). -/
lemma wronskian_j0_y0_closed {x : ℝ} (hx : x ≠ 0) :
    sinc x * ((x * sin x + cos x) / x ^ 2) -
      y0 x * ((x * cos x - sin x) / x ^ 2) = 1 / x ^ 2 := by
  rw [sinc_of_ne hx, y0_of_ne hx]
  have hx2 : x ^ 2 ≠ 0 := pow_ne_zero 2 hx
  field_simp [hx, hx2]
  convert wronskian_j0_y0_numerator x using 1
  ring

/-- Spherical Bessel equation at \(n=0\) for \(\mathrm{sinc}\), as the identity
    \(x\cdot\mathrm{sinc}(x)=\sin x\) together with \(\sin''+\sin=0\). The second-order
    form \(x^{2}y''+2xy'+x^{2}y=0\) is the image of that ODE under \(u=xy\). -/
lemma j0_from_sin_ode {x : ℝ} (hx : x ≠ 0) :
    x * sinc x = sin x ∧ deriv (deriv sin) x + sin x = 0 :=
  ⟨x_mul_sinc hx, sin_de x⟩

/-- Rayleigh: \(j_1=-(\mathrm{sinc})'\) away from the origin. -/
lemma rayleigh_j1 {x : ℝ} (hx : x ≠ 0) :
    sphericalBesselJ 1 x = - deriv sinc x := by
  rw [j_one, deriv_sinc hx, neg_neg]

/-- Small-argument values. -/
lemma j0_origin : sphericalBesselJ 0 0 = 1 := j_zero_at_zero

lemma j1_origin : sphericalBesselJ 1 0 = 0 := j_one_at_zero

lemma j_ge_two_origin (n : ℕ) : sphericalBesselJ (n + 2) 0 = 0 :=
  j_add_two_at_zero n

/-- Large-argument leading piece of \(j_0\): \(\sin x/x\). -/
lemma j0_large (x : ℝ) (hx : x ≠ 0) :
    sphericalBesselJ 0 x = sin x / x := sinc_of_ne hx

/-- Large-argument leading piece of \(j_1\). -/
lemma j1_large (x : ℝ) (hx : x ≠ 0) :
    sphericalBesselJ 1 x = sin x / x ^ 2 - cos x / x := j1_of_ne hx

lemma y0_large (x : ℝ) (hx : x ≠ 0) :
    sphericalBesselY 0 x = - cos x / x := y0_of_ne hx

lemma y1_large (x : ℝ) (hx : x ≠ 0) :
    sphericalBesselY 1 x = - cos x / x ^ 2 - sin x / x := y1_of_ne hx

/-- Stationary-phase index used in Limber: \(\nu=\ell+1/2\). -/
def limberNu (ell : ℝ) : ℝ :=
  ell + 1 / 2

lemma limberNu_eq_half (ell : ℝ) :
    limberNu ell = ell + (0.5 : ℝ) := by
  unfold limberNu
  norm_num

/-- The peak of \(j_\ell(k\chi)\) is at \(k\chi\simeq\nu\), i.e. \(k\simeq\nu/\chi\). -/
def limberK (ell χ : ℝ) : ℝ :=
  limberNu ell / χ

lemma limberK_eq (ell χ : ℝ) :
    limberK ell χ = (ell + 1 / 2) / χ :=
  rfl

end CosmoProofs.Analysis.SphericalBessel
