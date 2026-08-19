/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# Distortion matrix: convergence, shear, and \(C_\ell^{\gamma_E}=C_\ell^\kappa\)

Jacobi map \(A_{ij}=\delta_{ij}-\partial_i\partial_j\psi\):

- \(\kappa=1-\mathrm{tr}(A)/2=\tfrac12\nabla^2\psi\)
- \(\gamma_1=(A_{22}-A_{11})/2\), \(\gamma_2=-A_{12}\)

In Fourier space \(\partial_i\partial_j \to -\ell_i\ell_j\), so
\(\kappa=-\tfrac12 \ell^2\psi\), \(\gamma_1=-\tfrac12(\ell_x^2-\ell_y^2)\psi\),
\(\gamma_2=-\ell_x\ell_y\psi\). The identity
\((\ell_x^2-\ell_y^2)^2+(2\ell_x\ell_y)^2=(\ell_x^2+\ell_y^2)^2\)
gives \(|\gamma|=|\kappa|\), hence \(C_\ell^{\gamma_E\kappa}=C_\ell^{\kappa\kappa}\)
for a shared lensing potential (scalar perturbations, no B-mode).
-/

noncomputable section

namespace CosmoProofs.Lensing.Distortion

/-- Convergence from second derivatives of the lensing potential. -/
def kappa (ψxx ψyy : ℝ) : ℝ :=
  (ψxx + ψyy) / 2

def gamma1 (ψxx ψyy : ℝ) : ℝ :=
  (ψxx - ψyy) / 2

def gamma2 (ψxy : ℝ) : ℝ :=
  ψxy

/-- Fourier substitution \(\psi_{,ij}=-\ell_i\ell_j\psi\). -/
def kappaHat (lx ly ψ : ℝ) : ℝ :=
  - (lx ^ 2 + ly ^ 2) / 2 * ψ

def gamma1Hat (lx ly ψ : ℝ) : ℝ :=
  - (lx ^ 2 - ly ^ 2) / 2 * ψ

def gamma2Hat (lx ly ψ : ℝ) : ℝ :=
  - (lx * ly) * ψ

/-- Algebraic identity behind \(|\gamma|=|\kappa|\). -/
lemma spin2_mod_sq (lx ly : ℝ) :
    (lx ^ 2 - ly ^ 2) ^ 2 + (2 * lx * ly) ^ 2 = (lx ^ 2 + ly ^ 2) ^ 2 := by
  ring

lemma gamma_mod_sq_eq_kappa_mod_sq (lx ly ψ : ℝ) :
    gamma1Hat lx ly ψ ^ 2 + gamma2Hat lx ly ψ ^ 2 = kappaHat lx ly ψ ^ 2 := by
  unfold gamma1Hat gamma2Hat kappaHat
  ring

/-- E-mode extractor: \(\gamma_E\) has the same modulus as \(\kappa\) for a single \(\psi\). -/
lemma eMode_sq_eq_kappa_sq (lx ly ψ : ℝ) :
    gamma1Hat lx ly ψ ^ 2 + gamma2Hat lx ly ψ ^ 2 = kappaHat lx ly ψ ^ 2 :=
  gamma_mod_sq_eq_kappa_mod_sq lx ly ψ

/-- Real-space definition matches the Fourier substitution. -/
lemma kappaHat_eq_kappa (lx ly ψ : ℝ) :
    kappaHat lx ly ψ = kappa (-lx ^ 2 * ψ) (-ly ^ 2 * ψ) := by
  unfold kappaHat kappa
  ring

lemma gamma1Hat_eq_gamma1 (lx ly ψ : ℝ) :
    gamma1Hat lx ly ψ = gamma1 (-lx ^ 2 * ψ) (-ly ^ 2 * ψ) := by
  unfold gamma1Hat gamma1
  ring

end CosmoProofs.Lensing.Distortion
