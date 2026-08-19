---
title: CMB lensing × galaxy weak lensing angular power spectrum
date: 2026-08-19
tags:
  - lean
  - cosmology
  - cmb
  - weak_lensing
  - draft
source: "CosmoProofs/LensingCross.lean"
prerequisites:
  - "[[flrw-continuity-scaling]]"
  - "[[flat-lcdm-e2]]"
status: draft
aliases:
  - CMB galaxy lensing cross
  - W_kappa W_gamma
---

# CMB lensing $\times$ galaxy weak lensing

> **Lean:** `CosmoProofs/LensingCross.lean`, assembled from the in-repo library under `CosmoProofs/Gravity/`, `CosmoProofs/Relativity/`, `CosmoProofs/Lensing/`.
> **Target** (redshift-space Limber):

$$
C_{\ell}^{\kappa_{\mathrm{C}}\gamma_{\mathrm{E}}}
  = \int_{0}^{z_{H}}\mathrm{d}z\,\frac{H(z)}{c\,\chi^{2}(z)}\,
    W_{\kappa}^{\mathrm{CMB}}(z)\,W_{\gamma}^{\mathrm{g}}(z)\,
    P_{\delta\delta}\!\left(k=\frac{\ell+1/2}{\chi(z)},\,z\right).
$$

The chain below is what the library checks. Named hypotheses (sub-horizon drop of Hubble drag; diagonal Limber kernel) are stated as such, not smuggled into definitions.

## 1. Metric, inverse, and $\Gamma^{i}_{00}$

Conformal-Newtonian scalars, no slip $\Psi=\Phi$:
$$
\mathrm{d}s^{2}=a^{2}\bigl[-(1+2\Phi)\,\mathrm{d}\eta^{2}+(1-2\Phi)\,\mathrm{d}\mathbf{x}^{2}\bigr].
$$
Null geodesics of $a^{2}g_{\mu\nu}$ coincide with those of $g_{\mu\nu}$ (conformal invariance of null rays). The static diagonal metric
$g_{00}=-(1+2\Phi)$, $g_{ii}=1-2\Phi$ has inverse $g^{00}=-1/(1+2\Phi)$, $g^{ii}=1/(1-2\Phi)$ (`g00_mul_gInv00`, `gii_mul_gInvii`).

Christoffel on a static diagonal metric:
$$
\Gamma^{i}_{00}=\frac12 g^{ii}(-\partial_{i}g_{00})=\frac{\partial_{i}\Phi}{1-2\Phi}.
$$
Exact remainder (`Gamma_i_00_minus_dPhi`):
$$
\Gamma^{i}_{00}-\partial_{i}\Phi=\frac{2\Phi\,\partial_{i}\Phi}{1-2\Phi}.
$$
Linearized, $\Gamma^{i}_{00}=\partial^{i}\Phi$. Combined with the spatial piece $\Gamma^{i}_{jk}n^{j}n^{k}$, the photon geodesic has transverse acceleration
$$
\frac{\mathrm{d}^{2}x_{\perp}}{\mathrm{d}\chi^{2}}=-2\,\partial_{\perp}\Phi
$$
when $\Psi=\Phi$ (`transversePhotonAccel`, `accel_matches_no_slip`). That is the GR factor of two relative to Newtonian deflection.

## 2. Born nested integral $\Rightarrow$ $(\chi_{s}-\chi)$

Write $\mathrm{d}^{2}x_{\perp}/\mathrm{d}\chi^{2}=-S(\chi)$ along the unperturbed ray (Born). Observer at $\chi=0$ with $x_{\perp}(0)=0$ and $\mathrm{d}x_{\perp}/\mathrm{d}\chi(0)=\theta$. Let $F(\chi)=\int_{0}^{\chi}S$, so $F(0)=0$ and $F'=S$. FTC plus integration by parts (`integral_F_eq_integral_weight_f`):
$$
\int_{0}^{\chi_{s}}F(\chi)\,\mathrm{d}\chi=\int_{0}^{\chi_{s}}(\chi_{s}-\chi)\,S(\chi)\,\mathrm{d}\chi.
$$
Hence
$$
x_{\perp}(\chi_{s})=\theta\chi_{s}-\int_{0}^{\chi_{s}}(\chi_{s}-\chi)\,S(\chi)\,\mathrm{d}\chi.
$$
Dividing by $\chi_{s}$ (`reduced_deflection`, `weight_after_divide`) produces the reduced deflection with weight $(\chi_{s}-\chi)/\chi_{s}=1-\chi/\chi_{s}$. Multiplying by the lever arm $\chi$ is the geometric factor
$$
g(\chi,\chi_{s})=\chi\,\frac{\chi_{s}-\chi}{\chi_{s}}\qquad(\chi\le\chi_{s}),
$$
and $g=0$ behind the source (`geometricFactor`, `geometricFactor_via_born`).

With $S=2\partial_{\perp}\Phi$ and $\kappa=\tfrac12\nabla_{\theta}^{2}\psi$, the line-of-sight integral for convergence is
$$
\kappa=\int_{0}^{\chi_{s}}\mathrm{d}\chi\,g(\chi,\chi_{s})\,\nabla^{2}\Phi
$$
(sub-horizon, $\nabla^{2}\Phi\simeq\nabla_{\perp}^{2}\Phi$, and $\nabla_{\perp}^{2}=\chi^{-2}\nabla_{\theta}^{2}$).

## 3. Distortion: $\kappa$ and $|\gamma_{E}|=|\kappa|$

Jacobi map $A_{ij}=\delta_{ij}-\partial_{i}\partial_{j}\psi$:
$$
\kappa=\frac12(\psi_{,xx}+\psi_{,yy}),\qquad
\gamma_{1}=\frac12(\psi_{,xx}-\psi_{,yy}),\qquad
\gamma_{2}=\psi_{,xy}.
$$
Fourier: $\partial_{i}\partial_{j}\to-\ell_{i}\ell_{j}$, so
$$
\hat\kappa=-\frac12\ell^{2}\psi,\qquad
\hat\gamma_{1}=-\frac12(\ell_{x}^{2}-\ell_{y}^{2})\psi,\qquad
\hat\gamma_{2}=-\ell_{x}\ell_{y}\psi.
$$
The identity $(\ell_{x}^{2}-\ell_{y}^{2})^{2}+(2\ell_{x}\ell_{y})^{2}=(\ell_{x}^{2}+\ell_{y}^{2})^{2}$ (`spin2_mod_sq`) implies
$$
\hat\gamma_{1}^{2}+\hat\gamma_{2}^{2}=\hat\kappa^{2}
$$
(`gamma_mod_sq_eq_kappa_mod_sq`, `gammaE_sq_eq_kappa_sq`). For a shared scalar lensing potential there is no $B$-mode, and $C_{\ell}^{\gamma_{E}\kappa}=C_{\ell}^{\kappa\kappa}$ on the same sources. The CMB$\times$galaxy cross therefore uses the CMB kernel and the galaxy kernel, not two copies of one of them.

## 4. Friedmann $\Omega_{m}$ $\Rightarrow$ Poisson coefficient

Critical density $\rho_{c}=3H_{0}^{2}/(8\pi G)$ and $\Omega_{m}=\rho_{m0}/\rho_{c}$ give (`four_pi_G_rho_m0`)
$$
4\pi G\rho_{m0}=\frac32\Omega_{m}H_{0}^{2}.
$$
Dust $\bar\rho_{m}=\rho_{m0}/a^{3}$ then yields (`poisson_source_in_omega`, `poisson_realspace_coeff`)
$$
\frac{4\pi G\,a^{2}\bar\rho_{m}\delta}{c^{2}}=\frac{3\Omega_{m}H_{0}^{2}}{2}\,\frac{\delta}{a\,c^{2}}.
$$
Linearized Einstein $00$ in this gauge is encoded as (`Einstein00`)
$$
k^{2}\Phi+3\mathcal{H}(\Phi'+ \mathcal{H}\Psi)=4\pi G a^{2}\bar\rho\,\delta.
$$
Sub-horizon is a **hypothesis** $3\mathcal{H}(\Phi'+\mathcal{H}\Psi)=0$, not an identity. Given it, Einstein $00$ reduces to Poisson (`poisson_of_einstein00_subhorizon`): $k^{2}\Phi=4\pi G a^{2}\bar\rho\,\delta$. Combining with the Friedmann coefficient,
$$
\nabla^{2}\Phi=\frac{3\Omega_{m}H_{0}^{2}}{2a c^{2}}\,\delta.
$$
The $\kappa$ integrand $g\,\nabla^{2}\Phi$ is then `kernelChi` times $\delta$ (`kernelChi_from_einstein_poisson`):
$$
W^{\chi}(\chi;\chi_{s})=\frac{3\Omega_{m}H_{0}^{2}}{2c^{2}}\,\frac{1}{a}\,g(\chi,\chi_{s}).
$$

## 5. CMB and galaxy kernels

CMB lensing is one source plane at last scattering $\chi_{s}=\chi_{\ast}$:
$$
W_{\kappa}^{\mathrm{CMB},\chi}(\chi)=W^{\chi}(\chi;\chi_{\ast}).
$$
Galaxy weak lensing is a stack of source planes weighted by $n$, $\int n=1$:
$$
W_{\gamma}^{\mathrm{g},\chi}(\chi)=\int\mathrm{d}\chi_{s}\,n(\chi_{s})\,W^{\chi}(\chi;\chi_{s}).
$$
Linearity in $n$ is `stackedGeometric` (finite list of planes). A Dirac $n=\delta(\chi-\chi_{\ast})$ recovers the CMB kernel (`stackedGeometric_dirac`).

## 6. Limber contraction, then $\chi\to z$

The all-sky projection of two radially weighted 3D fields is a double radial integral against a Bessel kernel $K_{\ell}(\chi,\chi')$. Limber is the statement that this kernel is diagonal,
$$
K_{\ell}(\chi,\chi')=\chi^{-2}\delta_{D}(\chi-\chi')\,P\!\left(\frac{\ell+1/2}{\chi}\right).
$$
That Bessel analysis is a **named hypothesis** (`diagonalKernel`). What is proved is the contraction: on a diagonal kernel the double sum collapses to $\int\mathrm{d}\chi/\chi^{2}\,W_{X}W_{Y}P$ (`integrand_of_diagonal`, `doubleSum_singleton`, `limber_from_diagonal_kernel`). The $+1/2$ vs $0.5$ is `limberK_eq_displayed`.

Because $\mathrm{d}\chi=(c/H)\,\mathrm{d}z$, the redshift-space kernel belonging with $\int\mathrm{d}z$ is $W^{z}=(c/H)W^{\chi}$. Substituting into the $\chi$-Limber integrand (`limber_integrand_chi_to_z`):
$$
\frac{\mathrm{d}\chi}{\chi^{2}}W_{X}^{\chi}W_{Y}^{\chi}
=\mathrm{d}z\,\frac{H}{c\,\chi^{2}}W_{X}^{z}W_{Y}^{z}.
$$
That is why the displayed formula has $H/(c\chi^{2})$ rather than $c/(H\chi^{2})$.

## 7. Explicit $W_{\kappa}^{\mathrm{CMB}}(z)$ and $W_{\gamma}^{\mathrm{g}}(z)$

These $W^{z}$ kernels belong with $H/(c\chi^{2})$ (`cmb_kernelZ_explicit`):
$$
W_{\kappa}^{\mathrm{CMB}}(z)
=\frac{3\Omega_{m}H_{0}^{2}}{2c\,H(z)}\frac{\chi(z)}{a(z)}\frac{\chi_{\ast}-\chi(z)}{\chi_{\ast}}
\qquad(z\le z_{\ast};\ \ 0\ \mathrm{otherwise}).
$$
$$
W_{\gamma}^{\mathrm{g}}(z)
=\frac{3\Omega_{m}H_{0}^{2}}{2c\,H(z)}\frac{\chi(z)}{a(z)}
\int_{z}^{z_{H}}\mathrm{d}z'\,n(z')\frac{\chi(z')-\chi(z)}{\chi(z')}.
$$
The integral is the continuum limit of `stackedGeometric`.

**Convention trap.** If a paper defines $W$ so that $\kappa=\int\mathrm{d}\chi\,W\delta$, its Limber formula is $\int\mathrm{d}\chi/\chi^{2}\,W_{X}W_{Y}P$ and its $W_{\kappa}^{\mathrm{CMB}}$ is larger by $H/c$ than the $W(z)$ above. Mixing the two conventions drops a factor $H/c$.

## What is a hypothesis vs an identity

- **Proved:** metric inverse and exact $\Gamma^{i}_{00}$ remainder; nested-integral weight $(\chi_{s}-\chi)$; $g=\chi(1-\chi/\chi_{s})$ and $g=0$ behind the source; $4\pi G\rho_{m0}=\tfrac32\Omega_{m}H_{0}^{2}$; Poisson coefficient in $\Omega_{m}$; $|\gamma_{E}|=|\kappa|$ for a shared $\psi$; diagonal-kernel contraction; $W^{z}=(c/H)W^{\chi}$ and the $H/(c\chi^{2})$ Jacobian; stacking linear in $n$; $\ell+0.5=\ell+1/2$.
- **Hypothesis (named, not hidden):** sub-horizon drop of $3\mathcal{H}(\Phi'+\mathcal{H}\Psi)$; Limber Bessel kernel is diagonal at $k=(\ell+1/2)/\chi$; Born uses the unperturbed ray (the nested integral holds for whatever $S$ sits on that ray).
- **Not in this library:** reduced shear, intrinsic alignments, magnification bias, nonlinear $P_{\delta\delta}$. Einstein $00$ is the standard first-order $G_{00}$, not a full expansion of every cosmological Christoffel.

## Related

- [[flat-lcdm-e2]] — $H(z)$ that sits in the Jacobian
- [[lean-proofs-index]]
