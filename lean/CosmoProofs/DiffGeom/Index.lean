/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic

/-!
# Coordinate indices on a 4D chart

A single coordinate chart \(\mathbb{R}^{4}\) with the cosmologist's split:
index `0` is time, `{1,2,3}` are Cartesian space. All curvature calculations
in this library are chart calculations (Christoffel, Ricci, Einstein tensor).
That is the standard GR computation, not an ambient-manifold API.
-/

open Finset BigOperators

namespace CosmoProofs.DiffGeom.Index

/-- Spacetime coordinate index. -/
abbrev Idx := Fin 4

/-- Time slot. -/
def time : Idx := 0

/-- Spatial slots \(\{1,2,3\}\). -/
def space : Finset Idx := {1, 2, 3}

lemma time_val : (time : ℕ) = 0 := rfl

lemma mem_space {μ : Idx} : μ ∈ space ↔ μ ≠ time := by
  fin_cases μ <;> simp [space, time]

lemma not_mem_space_time : time ∉ space := by
  simp [space, time]

lemma card_space : space.card = 3 := by
  simp [space]

lemma sum_space_one : ∑ _i ∈ space, (1 : ℝ) = 3 := by
  simp [card_space]

lemma univ_eq_insert_time_space : (univ : Finset Idx) = insert time space := by
  ext μ
  fin_cases μ <;> simp [space, time]

/-- Split a 4D contraction into time plus the three spatial slots. -/
lemma sum_univ_eq_time_add_space (f : Idx → ℝ) :
    ∑ μ : Idx, f μ = f time + ∑ i ∈ space, f i := by
  rw [univ_eq_insert_time_space, sum_insert not_mem_space_time]

/-- Kronecker delta. -/
def δ (μ ν : Idx) : ℝ := if μ = ν then 1 else 0

lemma δ_self (μ : Idx) : δ μ μ = 1 := by simp [δ]

lemma δ_of_ne {μ ν : Idx} (h : μ ≠ ν) : δ μ ν = 0 := by simp [δ, h]

lemma δ_comm (μ ν : Idx) : δ μ ν = δ ν μ := by
  simp [δ, eq_comm]

lemma δ_space_self {i : Idx} (_hi : i ∈ space) : δ i i = 1 :=
  δ_self i

/-- A tensor field in this chart: value at a coordinate point. -/
abbrev ChartPoint := Idx → ℝ

/-- Time coordinate of a chart point. -/
def tcoord (x : ChartPoint) : ℝ := x time

end CosmoProofs.DiffGeom.Index
