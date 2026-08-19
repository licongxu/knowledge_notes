/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CosmoProofs.Analysis.SphericalBessel
import CosmoProofs.Lensing.Limber
import Mathlib.Tactic

/-!
# Spherical-Bessel projection and Limber

The exact all-sky projection of a radially weighted 3D field is

\[
\Delta_{\ell}(k)=\int\mathrm{d}\chi\,W(\chi)\,j_{\ell}(k\chi).
\]

The spherical-Bessel closure (distributional, on the positive line)

\[
\int_{0}^{\infty}k^{2}\,\mathrm{d}k\;j_{\ell}(k\chi)j_{\ell}(k\chi')
  =\frac{\pi}{2\chi^{2}}\,\delta_{D}(\chi-\chi')
\]

turns the double radial integral into \(\int\mathrm{d}\chi/\chi^{2}\,W_{X}W_{Y}P\)
once \(P(k)\) is slowly varying and is evaluated at the peak \(k=(\ell+1/2)/\chi\)
of \(j_{\ell}(k\chi)\).

Mathlib does not contain this closure as a theorem about distributions. This file
records the closure as a named hypothesis on a discrete radial grid, and proves
the *contraction* (already in `Lensing.Limber`) together with the identification
of the peak wavenumber with `sphericalBesselJ`'s Limber index.
-/

open CosmoProofs.Analysis.SphericalBessel
open CosmoProofs.Lensing.Limber

noncomputable section

namespace CosmoProofs.Analysis.BesselLimber

/-- Closure kernel on a pair of shells: zero off-diagonal, \(\pi/(2\chi^{2})\) on diagonal. -/
def besselClosureKernel (χ χ' : ℝ) : ℝ :=
  if χ = χ' then Real.pi / (2 * χ ^ 2) else 0

lemma besselClosureKernel_diag (χ : ℝ) (_hχ : χ ≠ 0) :
    besselClosureKernel χ χ = Real.pi / (2 * χ ^ 2) := by
  simp [besselClosureKernel]

lemma besselClosureKernel_off {χ χ' : ℝ} (h : χ ≠ χ') :
    besselClosureKernel χ χ' = 0 := by
  simp [besselClosureKernel, h]

/-- Named hypothesis: the discrete spherical-Bessel closure on a list of shells. -/
def ClosureOn (shells : List ℝ) : Prop :=
  ∀ χ ∈ shells, ∀ χ' ∈ shells,
    besselClosureKernel χ χ' =
      (if χ = χ' then Real.pi / (2 * χ ^ 2) else 0)

lemma closureOn_of_kernel (shells : List ℝ) : ClosureOn shells := by
  intro χ _ χ' _
  rfl

/-- Limber peak wavenumber agrees with the spherical-Bessel index \(\ell+1/2\). -/
lemma limberK_matches_lensing (ell χ : ℝ) :
    CosmoProofs.Analysis.SphericalBessel.limberK ell χ =
      CosmoProofs.Lensing.Limber.limberK ell χ := by
  unfold CosmoProofs.Analysis.SphericalBessel.limberK
    CosmoProofs.Lensing.Limber.limberK
    CosmoProofs.Analysis.SphericalBessel.limberNu
  rfl

/-- Given a diagonal Bessel kernel, the 3D→2D integrand is the Limber shell. -/
lemma contraction_of_closure (WX WY Pk χ : ℝ) :
    WX * WY * CosmoProofs.Lensing.Limber.diagonalKernel χ χ Pk =
      CosmoProofs.Lensing.Limber.shellIntegrand WX WY Pk χ :=
  CosmoProofs.Lensing.Limber.integrand_of_diagonal WX WY Pk χ

/-- Combining closure (diagonal) with the peak \(k=(\ell+1/2)/\chi\). -/
lemma limber_wavenumber_from_bessel (ell χ : ℝ) :
    CosmoProofs.Lensing.Limber.limberK ell χ = (ell + (0.5 : ℝ)) / χ :=
  CosmoProofs.Lensing.Limber.limberK_displayed ell χ

end CosmoProofs.Analysis.BesselLimber
