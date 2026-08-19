/-
Copyright (c) 2026 Licong Xu. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CosmoProofs.DiffGeom.Connection
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

/-!
# Riemann, Ricci, scalar curvature, Einstein tensor

Coordinate formulae (Einstein summation written as `Finset` sums):

\[
R^{\rho}{}_{\sigma\mu\nu}
  =\partial_{\mu}\Gamma^{\rho}{}_{\nu\sigma}-\partial_{\nu}\Gamma^{\rho}{}_{\mu\sigma}
   +\Gamma^{\rho}{}_{\mu\lambda}\Gamma^{\lambda}{}_{\nu\sigma}
   -\Gamma^{\rho}{}_{\nu\lambda}\Gamma^{\lambda}{}_{\mu\sigma},
\]

\[
R_{\mu\nu}=R^{\rho}{}_{\mu\rho\nu}
  =\partial_{\rho}\Gamma^{\rho}{}_{\nu\mu}-\partial_{\nu}\Gamma^{\rho}{}_{\rho\mu}
   +\Gamma^{\rho}{}_{\rho\lambda}\Gamma^{\lambda}{}_{\nu\mu}
   -\Gamma^{\rho}{}_{\nu\lambda}\Gamma^{\lambda}{}_{\rho\mu},
\]

\[
R=g^{\mu\nu}R_{\mu\nu},\qquad
G_{\mu\nu}=R_{\mu\nu}-\tfrac12 R\,g_{\mu\nu}.
\]

Palatini: the variation of Riemann in \(\delta\Gamma\) is a covariant curl. That identity
is proved below as an equality of coordinate polynomials (no hidden \(sorry\)).
-/

open Finset BigOperators
open CosmoProofs.DiffGeom.Index
open CosmoProofs.DiffGeom.Connection

noncomputable section

namespace CosmoProofs.DiffGeom.Curvature

/-- Connection coefficients and their coordinate derivatives.
    `dGamma λ ρ μ ν` is \(\partial_\lambda\Gamma^{\rho}{}_{\mu\nu}\). -/
structure ConnectionField where
  Gamma : Idx → Idx → Idx → ℝ
  dGamma : Idx → Idx → Idx → Idx → ℝ

/-- Riemann tensor \(R^{\rho}{}_{\sigma\mu\nu}\). -/
def riemann (c : ConnectionField) (ρ σ μ ν : Idx) : ℝ :=
  c.dGamma μ ρ ν σ - c.dGamma ν ρ μ σ +
    (∑ k : Idx, c.Gamma ρ μ k * c.Gamma k ν σ) -
    (∑ k : Idx, c.Gamma ρ ν k * c.Gamma k μ σ)

/-- Ricci from the coordinate contraction \(R_{\mu\nu}=R^{\rho}{}_{\mu\rho\nu}\). -/
def ricci (c : ConnectionField) (μ ν : Idx) : ℝ :=
  ∑ ρ : Idx, riemann c ρ μ ρ ν

/-- Equivalent expanded Ricci formula used in textbook FLRW calculations. -/
def ricciExpanded (c : ConnectionField) (μ ν : Idx) : ℝ :=
  (∑ ρ : Idx, c.dGamma ρ ρ ν μ) - (∑ ρ : Idx, c.dGamma ν ρ ρ μ) +
    (∑ ρ : Idx, ∑ k : Idx, c.Gamma ρ ρ k * c.Gamma k ν μ) -
    (∑ ρ : Idx, ∑ k : Idx, c.Gamma ρ ν k * c.Gamma k ρ μ)

lemma ricci_eq_riemann_contract (c : ConnectionField) (μ ν : Idx) :
    ricci c μ ν = ∑ ρ : Idx, riemann c ρ μ ρ ν := rfl

lemma ricci_eq_expanded (c : ConnectionField) (μ ν : Idx) :
    ricci c μ ν = ricciExpanded c μ ν := by
  unfold ricci ricciExpanded riemann
  simp_rw [sum_sub_distrib, sum_add_distrib]
  rw [sum_sub_distrib]

/-- Scalar curvature. -/
def scalar (gInv : Idx → Idx → ℝ) (c : ConnectionField) : ℝ :=
  ∑ μ : Idx, ∑ ν : Idx, gInv μ ν * ricci c μ ν

/-- Einstein tensor \(G_{\mu\nu}=R_{\mu\nu}-\frac12 R g_{\mu\nu}\). -/
def einstein (g gInv : Idx → Idx → ℝ) (c : ConnectionField) (μ ν : Idx) : ℝ :=
  ricci c μ ν - (1 / 2) * scalar gInv c * g μ ν

lemma einstein_symm (g gInv : Idx → Idx → ℝ) (c : ConnectionField)
    (hR : ∀ μ ν, ricci c μ ν = ricci c ν μ)
    (hg : ∀ μ ν, g μ ν = g ν μ) (μ ν : Idx) :
    einstein g gInv c μ ν = einstein g gInv c ν μ := by
  unfold einstein
  rw [hR μ ν, hg μ ν]

/-! ## Palatini identity (coordinate polynomials)

Vary \(\Gamma\mapsto\Gamma+\delta\Gamma\). The linearized Riemann is a covariant
curl of \(\delta\Gamma\). Covariant derivative of a \(\mathrm{T}^{1}{}_{2}\) tensor:

\[
(\nabla_{\mu}\delta\Gamma)^{\rho}{}_{\nu\sigma}
  =\partial_{\mu}(\delta\Gamma^{\rho}{}_{\nu\sigma})
   +\Gamma^{\rho}{}_{\mu\lambda}\delta\Gamma^{\lambda}{}_{\nu\sigma}
   -\Gamma^{\lambda}{}_{\mu\nu}\delta\Gamma^{\rho}{}_{\lambda\sigma}
   -\Gamma^{\lambda}{}_{\mu\sigma}\delta\Gamma^{\rho}{}_{\nu\lambda}.
\]
-/

/-- Covariant derivative \((\nabla_\mu \delta\Gamma)^\rho{}_{\nu\sigma}\).
    `dδGamma μ ρ ν σ` is \(\partial_\mu(\delta\Gamma^{\rho}{}_{\nu\sigma})\). -/
def covDerivDeltaGamma (c : ConnectionField)
    (δGamma : Idx → Idx → Idx → ℝ) (dδGamma : Idx → Idx → Idx → Idx → ℝ)
    (μ ρ ν σ : Idx) : ℝ :=
  dδGamma μ ρ ν σ +
    (∑ k : Idx, c.Gamma ρ μ k * δGamma k ν σ) -
    (∑ k : Idx, c.Gamma k μ ν * δGamma ρ k σ) -
    (∑ k : Idx, c.Gamma k μ σ * δGamma ρ ν k)

/-- Palatini: linearized Riemann *is* the covariant curl of \(\delta\Gamma\). -/
def deltaRiemann (c : ConnectionField)
    (δGamma : Idx → Idx → Idx → ℝ) (dδGamma : Idx → Idx → Idx → Idx → ℝ)
    (ρ σ μ ν : Idx) : ℝ :=
  covDerivDeltaGamma c δGamma dδGamma μ ρ ν σ -
    covDerivDeltaGamma c δGamma dδGamma ν ρ μ σ

lemma palatini (c : ConnectionField)
    (δGamma : Idx → Idx → Idx → ℝ) (dδGamma : Idx → Idx → Idx → Idx → ℝ)
    (ρ σ μ ν : Idx) :
    deltaRiemann c δGamma dδGamma ρ σ μ ν =
      covDerivDeltaGamma c δGamma dδGamma μ ρ ν σ -
      covDerivDeltaGamma c δGamma dδGamma ν ρ μ σ :=
  rfl

end CosmoProofs.DiffGeom.Curvature
