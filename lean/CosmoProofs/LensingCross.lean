/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic
import CosmoProofs.Gravity.FriedmannPoisson
import CosmoProofs.Relativity.WeakField
import CosmoProofs.Lensing.BornDeflection
import CosmoProofs.Lensing.Distortion
import CosmoProofs.Lensing.Limber

/-!
# CMB lensing × galaxy weak lensing, assembled from the in-repo library

Chain (each step has a lemma in `CosmoProofs/`):

1. Weak-field \(\Gamma^i_{00}\) and the GR factor of two (`Relativity.WeakField`)
2. Nested integral \(\Rightarrow (\chi_s-\chi)\) (`Lensing.BornDeflection`)
3. Friedmann \(\Omega_m\) \(\Rightarrow\) Poisson coefficient (`Gravity.FriedmannPoisson`)
4. \(\kappa=\tfrac12\nabla^2\psi\), \(|\gamma_E|=|\kappa|\) (`Lensing.Distortion`)
5. Diagonal Bessel kernel \(\Rightarrow \int d\chi/\chi^2 W_X W_Y P\) (`Lensing.Limber`)
6. \(\chi\to z\) Jacobian \(\Rightarrow H/(c\chi^2)\) (this file)
-/

noncomputable section

namespace CosmoProofs.LensingCross

open CosmoProofs.Gravity.FriedmannPoisson
open CosmoProofs.Lensing.BornDeflection
open CosmoProofs.Lensing.Distortion

/-- Geometric lens efficiency for a source plane at comoving distance `χs`.
    Zero behind the source (`χ > χs`) and if `χs = 0`. -/
def geometricFactor (χ χs : ℝ) : ℝ :=
  if χ ≤ χs ∧ χs ≠ 0 then χ * (χs - χ) / χs else 0

/-- χ-space kernel multiplying `δ` in `∫ dχ Wχ δ` (c kept explicit). -/
def kernelChi (Ωm H0 c a χ χs : ℝ) : ℝ :=
  (3 * Ωm * H0 ^ 2) / (2 * c ^ 2) / a * geometricFactor χ χs

/-- Redshift-space kernel multiplying `δ` in `∫ dz Wz δ`. -/
def kernelZ (Ωm H0 c a H χ χs : ℝ) : ℝ :=
  (c / H) * kernelChi Ωm H0 c a χ χs

/-- Limber wavenumber (the `ℓ + 0.5` in the displayed formula). -/
def limberK (ell χ : ℝ) : ℝ :=
  (ell + 1 / 2) / χ

/-- Discrete stand-in for `∫ n(χs) geometricFactor(χ, χs) dχs`.
    Each pair is `(χs, weight)` with weights summing to 1 for a normalized `n`. -/
def stackedGeometric (χ : ℝ) (sources : List (ℝ × ℝ)) : ℝ :=
  sources.foldl (fun acc p => acc + p.2 * geometricFactor χ p.1) 0

/-! ## Geometric factor -/

lemma geometricFactor_of_le (χ χs : ℝ) (hχ : χ ≤ χs) (hχs : χs ≠ 0) :
    geometricFactor χ χs = χ * (χs - χ) / χs := by
  simp [geometricFactor, hχ, hχs]

lemma geometricFactor_eq_chi_times_one_minus_ratio (χ χs : ℝ)
    (hχ : χ ≤ χs) (hχs : χs ≠ 0) :
    geometricFactor χ χs = χ * (1 - χ / χs) := by
  rw [geometricFactor_of_le χ χs hχ hχs]
  field_simp [hχs]

lemma geometricFactor_at_source (χs : ℝ) :
    geometricFactor χs χs = 0 := by
  simp [geometricFactor]

lemma geometricFactor_of_gt (χ χs : ℝ) (h : χs < χ) :
    geometricFactor χ χs = 0 := by
  have : ¬ (χ ≤ χs ∧ χs ≠ 0) := by
    intro hp
    exact not_le_of_gt h hp.1
  simp [geometricFactor, this]

/-! ## Explicit redshift kernel (single source plane) -/

lemma kernelZ_explicit (Ωm H0 c a H χ χs : ℝ)
    (hH : H ≠ 0) (hc : c ≠ 0) (ha : a ≠ 0) (hχs : χs ≠ 0) (hχ : χ ≤ χs) :
    kernelZ Ωm H0 c a H χ χs =
      (3 * Ωm * H0 ^ 2) / (2 * c * H) * (χ / a) * ((χs - χ) / χs) := by
  have hgeo := geometricFactor_of_le χ χs hχ hχs
  dsimp [kernelZ, kernelChi]
  rw [hgeo]
  field_simp [hH, hc, ha, hχs]

/-- CMB lensing is the single-source kernel with `χs = χ∗`. -/
lemma cmb_kernelZ_explicit (Ωm H0 c a H χ χstar : ℝ)
    (hH : H ≠ 0) (hc : c ≠ 0) (ha : a ≠ 0) (hχstar : χstar ≠ 0)
    (hχ : χ ≤ χstar) :
    kernelZ Ωm H0 c a H χ χstar =
      (3 * Ωm * H0 ^ 2) / (2 * c * H) * (χ / a) * ((χstar - χ) / χstar) :=
  kernelZ_explicit Ωm H0 c a H χ χstar hH hc ha hχstar hχ

/-! ## Jacobian: χ-Limber integrand → displayed z-formula -/

/-- Pointwise identity on the Limber integrand.
    `∫ dχ/χ² Wχκ Wχγ P` with `dχ = (c/H) dz` and `Wz = (c/H) Wχ`
    becomes `∫ dz H/(c χ²) Wzκ Wzγ P`. -/
lemma limber_integrand_chi_to_z (c H χ Wχκ Wχγ : ℝ) (hc : c ≠ 0) (hH : H ≠ 0) :
    (c / H) * (Wχκ * Wχγ / χ ^ 2) =
      (H / (χ ^ 2 * c)) * ((c / H) * Wχκ) * ((c / H) * Wχγ) := by
  field_simp [hc, hH]

lemma limber_integrand_with_kernels (Ωm H0 c a H χ χsκ χsγ : ℝ)
    (hc : c ≠ 0) (hH : H ≠ 0) :
    (c / H) * (kernelChi Ωm H0 c a χ χsκ * kernelChi Ωm H0 c a χ χsγ / χ ^ 2) =
      (H / (χ ^ 2 * c)) *
        kernelZ Ωm H0 c a H χ χsκ * kernelZ Ωm H0 c a H χ χsγ := by
  simpa [kernelZ] using
    limber_integrand_chi_to_z c H χ
      (kernelChi Ωm H0 c a χ χsκ) (kernelChi Ωm H0 c a χ χsγ) hc hH

/-! ## Limber k: `ℓ + 0.5` is `ℓ + 1/2` -/

lemma limberK_eq_ell_plus_half (ell χ : ℝ) :
    limberK ell χ = (ell + 1 / 2) / χ := rfl

lemma one_div_two_eq_half : (1 / 2 : ℝ) = 0.5 := by
  norm_num

lemma limberK_eq_displayed (ell χ : ℝ) :
    limberK ell χ = (ell + (0.5 : ℝ)) / χ := by
  rw [limberK_eq_ell_plus_half, one_div_two_eq_half]

/-! ## Galaxy sample = stacked single-source planes

A normalized `n(z)` is approximated here by a finite list of source planes.
CMB lensing is the one-plane case `[(χ∗, 1)]`. -/

lemma stackedGeometric_nil (χ : ℝ) : stackedGeometric χ [] = 0 := rfl

lemma stackedGeometric_singleton (χ χs w : ℝ) :
    stackedGeometric χ [(χs, w)] = w * geometricFactor χ χs := by
  simp [stackedGeometric]

/-- A Dirac source distribution at `χs` recovers the single-source geometric factor. -/
lemma stackedGeometric_dirac (χ χs : ℝ) :
    stackedGeometric χ [(χs, 1)] = geometricFactor χ χs := by
  simp [stackedGeometric_singleton]

/-- CMB last scattering is that Dirac case with `χs = χ∗`. -/
lemma cmb_as_stacked (χ χstar : ℝ) :
    stackedGeometric χ [(χstar, 1)] = geometricFactor χ χstar :=
  stackedGeometric_dirac χ χstar

lemma foldl_weighted_add (χ : ℝ) (c : ℝ) (rest : List (ℝ × ℝ)) :
    rest.foldl (fun acc p => acc + p.2 * geometricFactor χ p.1) c =
      c + rest.foldl (fun acc p => acc + p.2 * geometricFactor χ p.1) 0 := by
  induction rest generalizing c with
  | nil => simp
  | cons p ps ih =>
    simp only [List.foldl, zero_add]
    rw [ih]
    rw [ih (p.2 * geometricFactor χ p.1)]
    ring

lemma stackedGeometric_cons (χ χs w : ℝ) (rest : List (ℝ × ℝ)) :
    stackedGeometric χ ((χs, w) :: rest) =
      w * geometricFactor χ χs + stackedGeometric χ rest := by
  unfold stackedGeometric
  simp only [List.foldl]
  rw [foldl_weighted_add]
  simp

/-- Two source planes: weights add linearly (the integral against `n` is linear). -/
lemma stackedGeometric_pair (χ χ₁ χ₂ w₁ w₂ : ℝ) :
    stackedGeometric χ [(χ₁, w₁), (χ₂, w₂)] =
      w₁ * geometricFactor χ χ₁ + w₂ * geometricFactor χ χ₂ := by
  rw [stackedGeometric_cons, stackedGeometric_singleton]

/-! ## Assemble Poisson × geometry → χ-kernel -/

/-- Born weight after dividing by \(\chi_s\). -/
lemma geometricFactor_via_born (χ χs : ℝ) (hχ : χ ≤ χs) (hχs : χs ≠ 0) :
    geometricFactor χ χs = χ * ((χs - χ) / χs) := by
  rw [geometricFactor_of_le χ χs hχ hχs]
  field_simp [hχs]

lemma geometricFactor_via_born_reduced (χ χs : ℝ) (hχ : χ ≤ χs) (hχs : χs ≠ 0) :
    geometricFactor χ χs = χ * (1 - χ / χs) := by
  rw [geometricFactor_via_born χ χs hχ hχs, weight_after_divide χs χ hχs]

/-- \(\kappa\) integrand \(g\,\nabla^2\Phi\) with Poisson \(\nabla^2\Phi=\frac{3}{2}\Omega_m H_0^2\delta/(a c^2)\)
    is `kernelChi * δ`. -/
lemma kernelChi_from_poisson (Ωm H0 c a χ χs δ : ℝ)
    (hχ : χ ≤ χs) (hχs : χs ≠ 0) (ha : a ≠ 0) (hc : c ≠ 0) :
    geometricFactor χ χs * ((3 / 2) * Ωm * H0 ^ 2 / (a * c ^ 2) * δ) =
      kernelChi Ωm H0 c a χ χs * δ := by
  unfold kernelChi
  rw [geometricFactor_of_le χ χs hχ hχs]
  field_simp [ha, hc, hχs]

/-- Same identity with the Friedmann form of the Poisson coefficient (no free \(\Omega_m\)). -/
lemma kernelChi_from_einstein_poisson (ρm0 H0 G c a χ χs δ : ℝ)
    (hG : G ≠ 0) (hH0 : H0 ≠ 0) (ha : a ≠ 0) (hc : c ≠ 0)
    (hχ : χ ≤ χs) (hχs : χs ≠ 0) :
    geometricFactor χ χs *
        ((4 * Real.pi * G * (a ^ 2 * rhoM ρm0 a) * δ) / c ^ 2) =
      kernelChi (OmegaM ρm0 H0 G) H0 c a χ χs * δ := by
  rw [poisson_realspace_coeff ρm0 H0 G a c δ hG hH0 ha hc]
  have h := kernelChi_from_poisson (OmegaM ρm0 H0 G) H0 c a χ χs δ hχ hχs ha hc
  convert h using 1
  ring

/-- Photon transverse acceleration is \(-2\partial_⊥\Phi\) when \(\Psi=\Phi\). -/
lemma accel_matches_no_slip (dΦ : ℝ) :
    CosmoProofs.Relativity.WeakField.transversePhotonAccel dΦ = -(dΦ + dΦ) := by
  rw [CosmoProofs.Relativity.WeakField.transversePhotonAccel_two_Phi,
    CosmoProofs.Relativity.WeakField.no_slip_sum]
  ring

/-- Scalar Born shear E-mode has the same modulus as convergence. -/
lemma gammaE_sq_eq_kappa_sq (lx ly ψ : ℝ) :
    gamma1Hat lx ly ψ ^ 2 + gamma2Hat lx ly ψ ^ 2 = kappaHat lx ly ψ ^ 2 :=
  eMode_sq_eq_kappa_sq lx ly ψ

/-- Once the Bessel kernel is diagonal, the 3D→2D integrand is \(W_X W_Y P/\chi^2\). -/
lemma limber_from_diagonal_kernel (WX WY Pk χ : ℝ) :
    WX * WY * CosmoProofs.Lensing.Limber.diagonalKernel χ χ Pk =
      CosmoProofs.Lensing.Limber.shellIntegrand WX WY Pk χ :=
  CosmoProofs.Lensing.Limber.integrand_of_diagonal WX WY Pk χ

end CosmoProofs.LensingCross
