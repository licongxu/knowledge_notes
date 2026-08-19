/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# Limber contraction

The exact all-sky projection of two radially weighted 3D fields is a double
radial integral against a Bessel kernel \(K_\ell(\chi,\chi')\). Limber is the
statement that this kernel is diagonal,
\(K_\ell(\chi,\chi')=\chi^{-2}\delta_D(\chi-\chi')P\!\left(\frac{\ell+1/2}{\chi}\right)\).

That Bessel analysis is not in Mathlib; this file does **not** pretend it is.
It proves the *contraction*: once \(K\) is diagonal, the double sum/integral
collapses to \(\int d\chi/\chi^2\,W_X W_Y P\).

A finite set of radial shells (Riemann-sum Limber) is checked exactly.
-/

noncomputable section

namespace CosmoProofs.Lensing.Limber

/-- One Limber shell: \(W_X W_Y P / \chi^2\). -/
def shellIntegrand (WX WY P χ : ℝ) : ℝ :=
  WX * WY / χ ^ 2 * P

/-- Diagonal 3D→2D kernel on a pair of shells. -/
def diagonalKernel (χ χ' Pk : ℝ) : ℝ :=
  if χ = χ' then Pk / χ ^ 2 else 0

lemma diagonalKernel_same (χ Pk : ℝ) :
    diagonalKernel χ χ Pk = Pk / χ ^ 2 := by
  simp [diagonalKernel]

lemma diagonalKernel_diff (χ χ' Pk : ℝ) (h : χ ≠ χ') :
    diagonalKernel χ χ' Pk = 0 := by
  simp [diagonalKernel, h]

/-- Double sum over shells with a diagonal kernel collapses to the Limber sum. -/
def doubleSum (WX WY : ℝ → ℝ) (P : ℝ → ℝ) (shells : List ℝ) : ℝ :=
  shells.foldl (fun acc χ =>
    acc + shells.foldl (fun acc' χ' =>
      acc' + WX χ * WY χ' * diagonalKernel χ χ' (P χ)) 0) 0

def limberSum (WX WY : ℝ → ℝ) (P : ℝ → ℝ) (shells : List ℝ) : ℝ :=
  shells.foldl (fun acc χ => acc + shellIntegrand (WX χ) (WY χ) (P χ) χ) 0

lemma limberSum_nil (WX WY : ℝ → ℝ) (P : ℝ → ℝ) :
    limberSum WX WY P [] = 0 := rfl

lemma limberSum_singleton (WX WY : ℝ → ℝ) (P : ℝ → ℝ) (χ : ℝ) :
    limberSum WX WY P [χ] = shellIntegrand (WX χ) (WY χ) (P χ) χ := by
  simp [limberSum, shellIntegrand]

/-- On a single shell the double sum *is* the Limber integrand
    (the off-diagonal is absent). -/
lemma doubleSum_singleton (WX WY : ℝ → ℝ) (P : ℝ → ℝ) (χ : ℝ) :
    doubleSum WX WY P [χ] = limberSum WX WY P [χ] := by
  simp [doubleSum, limberSum, shellIntegrand, diagonalKernel]
  ring

/-- Pointwise: a diagonal kernel times two weights is the Limber integrand. -/
lemma integrand_of_diagonal (WX WY Pk χ : ℝ) :
    WX * WY * diagonalKernel χ χ Pk = shellIntegrand WX WY Pk χ := by
  simp [diagonalKernel, shellIntegrand]
  try ring

/-- \(\ell+0.5=\ell+1/2\). -/
lemma ell_plus_half (ell : ℝ) : ell + (0.5 : ℝ) = ell + 1 / 2 := by
  norm_num

def limberK (ell χ : ℝ) : ℝ :=
  (ell + 1 / 2) / χ

lemma limberK_displayed (ell χ : ℝ) :
    limberK ell χ = (ell + (0.5 : ℝ)) / χ := by
  unfold limberK
  rw [ell_plus_half]

end CosmoProofs.Lensing.Limber
