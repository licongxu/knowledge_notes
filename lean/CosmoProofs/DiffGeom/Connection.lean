/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CosmoProofs.DiffGeom.Index
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

/-!
# Metric, inverse, and Levi-Civita Christoffel symbols

In a coordinate chart the Levi-Civita connection is

\[
\Gamma^{\rho}{}_{\mu\nu}
  =\tfrac12 g^{\rho\sigma}\bigl(\partial_{\mu}g_{\nu\sigma}+\partial_{\nu}g_{\mu\sigma}-\partial_{\sigma}g_{\mu\nu}\bigr).
\]

The metric and its derivatives are data. This file records the formula, lower-index
symmetry, and the diagonal-metric reduction used throughout cosmology.
-/

open Finset BigOperators
open CosmoProofs.DiffGeom.Index

noncomputable section

namespace CosmoProofs.DiffGeom.Connection

/-- A chart metric together with a chosen inverse. `dg k μ ν` is \(\partial_k g_{\mu\nu}\). -/
structure ChartMetric where
  g : Idx → Idx → ℝ
  gInv : Idx → Idx → ℝ
  dg : Idx → Idx → Idx → ℝ

/-- Inverse-metric contraction \(g^{\rho\sigma}g_{\sigma\nu}=\delta^{\rho}{}_{\nu}\). -/
def inverseLaw (m : ChartMetric) : Prop :=
  ∀ ρ ν, ∑ σ : Idx, m.gInv ρ σ * m.g σ ν = δ ρ ν

/-- Metric symmetry. -/
def metricSymmetric (m : ChartMetric) : Prop :=
  ∀ μ ν, m.g μ ν = m.g ν μ

/-- Inverse symmetry. -/
def inverseSymmetric (m : ChartMetric) : Prop :=
  ∀ μ ν, m.gInv μ ν = m.gInv ν μ

/-- Compatibility of `dg` with metric symmetry. -/
def dgSymmetric (m : ChartMetric) : Prop :=
  ∀ k μ ν, m.dg k μ ν = m.dg k ν μ

/-- Levi-Civita Christoffel from the coordinate formula. -/
def christoffel (m : ChartMetric) (ρ μ ν : Idx) : ℝ :=
  (1 / 2) * ∑ σ : Idx, m.gInv ρ σ * (m.dg μ ν σ + m.dg ν μ σ - m.dg σ μ ν)

lemma christoffel_symm (m : ChartMetric) (hdg : dgSymmetric m) (ρ μ ν : Idx) :
    christoffel m ρ μ ν = christoffel m ρ ν μ := by
  unfold christoffel
  congr 1
  apply sum_congr rfl
  intro σ _
  rw [hdg σ μ ν]
  ring

/-- Diagonal inverse: only the \(\sigma=\rho\) term in the Christoffel sum survives. -/
lemma christoffel_of_diag (m : ChartMetric) (ρ μ ν : Idx)
    (hdiag : ∀ σ, σ ≠ ρ → m.gInv ρ σ = 0) :
    christoffel m ρ μ ν =
      (1 / 2) * m.gInv ρ ρ * (m.dg μ ν ρ + m.dg ν μ ρ - m.dg ρ μ ν) := by
  unfold christoffel
  rw [sum_eq_single (a := ρ)]
  · ring
  · intro σ _ hs
    simp [hdiag σ hs]
  · intro hne
    exact (hne (mem_univ ρ)).elim

/-- If the metric is independent of a coordinate `k`, those derivatives vanish. -/
def independentOf (m : ChartMetric) (k : Idx) : Prop :=
  ∀ μ ν, m.dg k μ ν = 0

/-! ## Metric compatibility of the Levi-Civita formula

The connection defined by `christoffel` is the unique torsion-free metric-compatible
connection in this chart. Torsion-freeness is `christoffel_symm`. Compatibility is
\(\nabla_\lambda g_{\mu\nu}=0\), proved from the inverse-metric contraction.
-/

/-- \(g_{\tau\rho}g^{\rho\sigma}=\delta^{\sigma}{}_{\tau}\). -/
lemma contract_g_gInv (m : ChartMetric)
    (hinv : inverseLaw m) (hgS : metricSymmetric m) (hgI : inverseSymmetric m)
    (τ σ : Idx) :
    ∑ ρ : Idx, m.g τ ρ * m.gInv ρ σ = δ σ τ := by
  have hswap :
      ∑ ρ : Idx, m.g τ ρ * m.gInv ρ σ = ∑ ρ : Idx, m.gInv σ ρ * m.g ρ τ := by
    apply sum_congr rfl
    intro ρ _
    rw [hgS τ ρ, hgI ρ σ, mul_comm]
  rw [hswap, hinv σ τ]

/-- Lowered Christoffel \(\Gamma_{\tau\mu\nu}=g_{\tau\rho}\Gamma^{\rho}{}_{\mu\nu}\). -/
def christoffelLower (m : ChartMetric) (τ μ ν : Idx) : ℝ :=
  ∑ ρ : Idx, m.g τ ρ * christoffel m ρ μ ν

/-- \(\Gamma_{\tau\mu\nu}=\tfrac12(\partial_{\mu}g_{\nu\tau}+\partial_{\nu}g_{\mu\tau}-\partial_{\tau}g_{\mu\nu})\). -/
lemma christoffelLower_formula (m : ChartMetric)
    (hinv : inverseLaw m) (hgS : metricSymmetric m) (hgI : inverseSymmetric m)
    (τ μ ν : Idx) :
    christoffelLower m τ μ ν =
      (1 / 2) * (m.dg μ ν τ + m.dg ν μ τ - m.dg τ μ ν) := by
  unfold christoffelLower christoffel
  have hterm :
      ∀ ρ σ, m.g τ ρ * ((1 / 2) * (m.gInv ρ σ * (m.dg μ ν σ + m.dg ν μ σ - m.dg σ μ ν))) =
        (1 / 2) * (m.g τ ρ * m.gInv ρ σ * (m.dg μ ν σ + m.dg ν μ σ - m.dg σ μ ν)) := by
    intro ρ σ; ring
  simp_rw [mul_sum, hterm]
  have hpull :
      ∑ ρ : Idx, ∑ σ : Idx,
          (1 / 2) * (m.g τ ρ * m.gInv ρ σ * (m.dg μ ν σ + m.dg ν μ σ - m.dg σ μ ν)) =
        (1 / 2) * ∑ ρ : Idx, ∑ σ : Idx,
          m.g τ ρ * m.gInv ρ σ * (m.dg μ ν σ + m.dg ν μ σ - m.dg σ μ ν) := by
    simp_rw [← mul_sum]
  rw [hpull, sum_comm]
  have hinner :
      ∀ σ, ∑ ρ : Idx, m.g τ ρ * m.gInv ρ σ * (m.dg μ ν σ + m.dg ν μ σ - m.dg σ μ ν) =
        (∑ ρ : Idx, m.g τ ρ * m.gInv ρ σ) *
          (m.dg μ ν σ + m.dg ν μ σ - m.dg σ μ ν) := by
    intro σ
    rw [sum_mul]
  simp_rw [hinner, contract_g_gInv m hinv hgS hgI]
  rw [sum_eq_single (a := τ)]
  · simp [δ_self]
  · intro σ _ hs
    simp [δ_of_ne hs]
  · intro hne
    exact (hne (mem_univ τ)).elim

/-- Coordinate covariant derivative \(\nabla_k g_{\mu\nu}\). -/
def covDerivMetric (m : ChartMetric) (k μ ν : Idx) : ℝ :=
  m.dg k μ ν
    - ∑ ρ : Idx, christoffel m ρ k μ * m.g ρ ν
    - ∑ ρ : Idx, christoffel m ρ k ν * m.g μ ρ

lemma christoffel_g_eq_lower (m : ChartMetric) (hgS : metricSymmetric m)
    (ν k μ : Idx) :
    ∑ ρ : Idx, christoffel m ρ k μ * m.g ρ ν = christoffelLower m ν k μ := by
  unfold christoffelLower
  apply sum_congr rfl
  intro ρ _
  rw [hgS ν ρ, mul_comm]

lemma christoffel_g_eq_lower_right (m : ChartMetric) (_hgS : metricSymmetric m)
    (μ k ν : Idx) :
    ∑ ρ : Idx, christoffel m ρ k ν * m.g μ ρ = christoffelLower m μ k ν := by
  unfold christoffelLower
  apply sum_congr rfl
  intro ρ _
  rw [mul_comm]

/-- Levi-Civita is metric compatible: \(\nabla_k g_{\mu\nu}=0\). -/
lemma leviCivita_compatible (m : ChartMetric)
    (hinv : inverseLaw m) (hgS : metricSymmetric m) (hgI : inverseSymmetric m)
    (hdg : dgSymmetric m) (k μ ν : Idx) :
    covDerivMetric m k μ ν = 0 := by
  unfold covDerivMetric
  rw [christoffel_g_eq_lower m hgS, christoffel_g_eq_lower_right m hgS]
  rw [christoffelLower_formula m hinv hgS hgI,
    christoffelLower_formula m hinv hgS hgI]
  have hsym : m.dg k μ ν = m.dg k ν μ := hdg k μ ν
  ring_nf
  rw [hsym]
  ring

end CosmoProofs.DiffGeom.Connection
