/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CosmoProofs.DiffGeom.Hilbert
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic

/-!
# Einstein equation and perfect fluid

The field equation of GR is the Euler–Lagrange equation of the Einstein–Hilbert
action (see `DiffGeom.Hilbert`):

\[
G_{\mu\nu}+\Lambda g_{\mu\nu}=8\pi G\,T_{\mu\nu}.
\]

A perfect fluid in its rest frame has

\[
T_{\mu\nu}=(\rho+p)u_{\mu}u_{\nu}+p\,g_{\mu\nu},
\]

with \(u^{\mu}=(1,0,0,0)\) for a comoving observer in FLRW (\(c=1\)).
-/

open CosmoProofs.DiffGeom.Index

noncomputable section

namespace CosmoProofs.Relativity.EinsteinEquation

/-- Einstein field equation, componentwise, \(c=1\). `Gnewton` is Newton's constant. -/
def FieldEq (Gμν Tμν g : Idx → Idx → ℝ) (Λ Gnewton : ℝ) : Prop :=
  ∀ μ ν, Gμν μ ν + Λ * g μ ν = 8 * Real.pi * Gnewton * Tμν μ ν

/-- Rest-frame four-velocity of a comoving observer: \(u^{0}=1\), \(u^{i}=0\). -/
def u (μ : Idx) : ℝ := δ μ time

lemma u_time : u time = 1 := by simp [u, δ]

lemma u_space {i : Idx} (hi : i ≠ time) : u i = 0 := by
  simp [u, δ, hi]

/-- Perfect-fluid \(T_{\mu\nu}=(\rho+p)u_{\mu}u_{\nu}+p g_{\mu\nu}\)
    with \(u_{\mu}=g_{\mu\nu}u^{\nu}\). In the FLRW chart \(u_{\mu}=(-1,0,0,0)\),
    so \(T_{00}=\rho\) and \(T_{ij}=p g_{ij}\). -/
def perfectFluidT (ρ p : ℝ) (g : Idx → Idx → ℝ) (μ ν : Idx) : ℝ :=
  if μ = time ∧ ν = time then ρ
  else if μ ≠ time ∧ ν ≠ time then p * g μ ν
  else 0

lemma perfectFluidT_00 (ρ p : ℝ) (g : Idx → Idx → ℝ) :
    perfectFluidT ρ p g time time = ρ := by
  simp [perfectFluidT, time]

lemma perfectFluidT_space (ρ p : ℝ) (g : Idx → Idx → ℝ) {i j : Idx}
    (hi : i ≠ time) (hj : j ≠ time) :
    perfectFluidT ρ p g i j = p * g i j := by
  simp [perfectFluidT, hi, hj]

lemma perfectFluidT_mixed (ρ p : ℝ) (g : Idx → Idx → ℝ) {i : Idx}
    (hi : i ≠ time) :
    perfectFluidT ρ p g time i = 0 := by
  unfold perfectFluidT
  split_ifs with h1 h2
  · exact (hi h1.2).elim
  · exact (h2.1 rfl).elim
  · rfl

/-- Constant-\(w\) equation of state. -/
def eos (w ρ : ℝ) : ℝ := w * ρ

end CosmoProofs.Relativity.EinsteinEquation
