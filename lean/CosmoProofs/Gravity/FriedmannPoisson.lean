/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic

/-!
# Friedmann critical density → Poisson source

From the Friedmann definition \(\rho_c = 3H_0^2/(8\pi G)\) and \(\Omega_m=\rho_{m0}/\rho_c\),
one gets the identity used to replace \(4\pi G\bar\rho_m\) by \(\tfrac32 \Omega_m H_0^2 / a\).

The linearized Einstein \(00\) equation in conformal Newtonian gauge is encoded as a
*definition* of what GR says at first order (Christoffel computation of \(G_{00}\) is
`CosmoProofs.Relativity.WeakField` in the static limit). Sub-horizon drop of the
Hubble-drag terms is a separate lemma, not smuggled into the definition of Poisson.
-/

noncomputable section

namespace CosmoProofs.Gravity.FriedmannPoisson

open Real

/-- Critical density \(\rho_c = 3 H_0^2 / (8\pi G)\). -/
def rhoCrit (H0 G : ℝ) : ℝ :=
  3 * H0 ^ 2 / (8 * Real.pi * G)

/-- Matter density parameter today. -/
def OmegaM (ρm0 H0 G : ℝ) : ℝ :=
  ρm0 / rhoCrit H0 G

/-- Homogeneous matter density in an \(a^{-3}\) dust universe, \(a_0=1\). -/
def rhoM (ρm0 a : ℝ) : ℝ :=
  ρm0 / a ^ 3

/-- `4π G ρ_m0 = (3/2) Ω_m H_0²`. This is *only* Friedmann's definition of `Ω_m`. -/
lemma four_pi_G_rho_m0 (ρm0 H0 G : ℝ) (hG : G ≠ 0) (hH0 : H0 ≠ 0) :
    4 * Real.pi * G * ρm0 = (3 / 2) * OmegaM ρm0 H0 G * H0 ^ 2 := by
  have hπ : Real.pi ≠ 0 := Real.pi_pos.ne'
  unfold OmegaM rhoCrit
  field_simp [hG, hπ, hH0]
  try ring

/-- Comoving Poisson source: \(\nabla^2\Phi = 4\pi G a^2 \bar\rho_m \delta / c^2\).
    With \(\bar\rho_m=\rho_{m0}/a^3\) this is \(\frac{3}{2}\Omega_m H_0^2 \delta/(a c^2)\). -/
lemma poisson_source_in_omega (ρm0 H0 G a c δ : ℝ)
    (hG : G ≠ 0) (hH0 : H0 ≠ 0) (ha : a ≠ 0) (hc : c ≠ 0) :
    (4 * Real.pi * G * (a ^ 2 * rhoM ρm0 a) * δ) / c ^ 2 =
      ((3 / 2) * OmegaM ρm0 H0 G * H0 ^ 2 * δ) / (a * c ^ 2) := by
  have h := four_pi_G_rho_m0 ρm0 H0 G hG hH0
  unfold rhoM
  have : (4 * Real.pi * G * (a ^ 2 * (ρm0 / a ^ 3)) * δ) / c ^ 2 =
      (4 * Real.pi * G * ρm0 * δ) / (a * c ^ 2) := by
    field_simp [ha, hc]
  rw [this, h]

/-- Linearized Einstein \(00\) in conformal Newtonian gauge (standard first-order \(G_{00}\)).
    `Φdot` is \(d\Phi/d\eta\); `H` here is conformal Hubble \(\mathcal{H}=a'/a\). -/
def Einstein00 (k Φ Φdot H Ψ a G ρ δ : ℝ) : Prop :=
  k ^ 2 * Φ + 3 * H * (Φdot + H * Ψ) = 4 * Real.pi * G * a ^ 2 * ρ * δ

/-- Sub-horizon: Hubble-drag is negligible compared with \(k^2\Phi\). This is an
    *approximation hypothesis*, not an identity. Given it, Einstein00 ⇒ Poisson. -/
lemma poisson_of_einstein00_subhorizon
    (k Φ Φdot H Ψ a G ρ δ : ℝ)
    (hG00 : Einstein00 k Φ Φdot H Ψ a G ρ δ)
    (hSub : 3 * H * (Φdot + H * Ψ) = 0) :
    k ^ 2 * Φ = 4 * Real.pi * G * a ^ 2 * ρ * δ := by
  unfold Einstein00 at hG00
  rw [hSub, add_zero] at hG00
  exact hG00

/-- Fourier: \(\nabla^2\Phi \leftrightarrow -k^2\Phi\). Combining with Poisson
    \(k^2\Phi = 4\pi G a^2\bar\rho\delta\) (sign: \(\Phi\) is the metric potential with
    \(\nabla^2\Phi = +4\pi G a^2\bar\rho\delta\) in real space, so \(k^2\) here matches
    the Einstein00 convention of this file). -/
lemma poisson_realspace_coeff (ρm0 H0 G a c δ : ℝ)
    (hG : G ≠ 0) (hH0 : H0 ≠ 0) (ha : a ≠ 0) (hc : c ≠ 0) :
    (4 * Real.pi * G * (a ^ 2 * rhoM ρm0 a) * δ) / c ^ 2 =
      (3 * OmegaM ρm0 H0 G * H0 ^ 2 / 2) * δ / (a * c ^ 2) := by
  rw [poisson_source_in_omega ρm0 H0 G a c δ hG hH0 ha hc]
  ring

/-- Critical density is the unique homogeneous \(\rho\) that saturates the first
    Friedmann equation at \(H=H_0\), \(\Lambda=0\): \(H_0^2=8\pi G\rho_c/3\). -/
lemma friedmannI_of_rhoCrit (H0 Gnewton : ℝ) (hG : Gnewton ≠ 0) :
    H0 ^ 2 = (8 * Real.pi * Gnewton / 3) * rhoCrit H0 Gnewton := by
  have hπ : Real.pi ≠ 0 := Real.pi_pos.ne'
  unfold rhoCrit
  field_simp [hG, hπ]

end CosmoProofs.Gravity.FriedmannPoisson
