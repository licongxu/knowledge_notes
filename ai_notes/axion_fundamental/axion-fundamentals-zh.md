---
title: 轴子基础 — 强 CP 问题、Peccei–Quinn、自发对称破缺与弦轴子
date: 2026-08-18
tags:
  - axion
  - particle_physics
  - string_theory
  - draft
source: "[[axion_cosmology_review]]"
prerequisites:
  - "[[axion-cosmology-intro]]"
  - "[[qcd-gtilde-total-derivative]]"
status: draft
aliases:
  - 轴子基础
  - QCD 轴子基础
---

# 轴子基础 — 强 CP、PQ 机制、SSB 与弦轴子

> 英文版: [[axion-fundamentals]]

> **目标：** 在你当前水平上解释 [[axion-cosmology-intro]] 引用的四件事 —— 强 CP 问题、Peccei–Quinn (PQ) 解法、自发对称破缺如何产生轴子、以及弦轴子是什么 —— 配关键公式。
> **来源：** [[axion_cosmology_review]] §2 (Models) + 标准 QCD 轴子物理。
> **前置水平：** 默认了解模糊的 SSB 概念；不默认懂弦理论。

> [!note] 阅读层次
> 这是一张*地图*，不是推导。每个机制压缩为物理图景 + 一两个公式。**⚠** 标记的数值引用前需对照原文核实。

## 核心思想

- 存在**强 CP 问题**：QCD 允许一个由 $\bar\theta$ 控制、破坏 CP 的项，没有理由让它小 —— 而实验要求 $\bar\theta \lesssim 10^{-10}$。
- **Peccei–Quinn (1977)** 的解法：把 $\theta$ 变成*动力学场* $a$，其势（来自 QCD 反常）的极小值恰在 $\bar\theta=0$。
- 让 $\theta$ 动力学化需要一个**新的全局 $U(1)$，即 $U(1)_{PQ}$**，且它被**自发破缺** → 其（赝）Goldstone 玻色子即**轴子**。
- 由于 $U(1)_{PQ}$ 只是*近似*对称（被反常破坏），轴子是带小质量 $m_a$ 的**赝 Goldstone 玻色子**。
- **推广：** 去掉强 CP 动机 → 任意轻赝标量、自由参数 $(m_a, f_a)$ = **ALP**。弦理论提供一片这样的*景观* (landscape)。

## 强 CP 问题（铺垫）

- QCD 胶子场强 $G^a_{\mu\nu}$ 及其对偶 $\tilde G^{a\mu\nu}=\tfrac12\epsilon^{\mu\nu\rho\sigma}G^a_{\rho\sigma}$ 可组成一个全导数项：
$$\mathcal L_\theta = -\frac{g_s^2}{32\pi^2}\,\bar\theta\, G^a_{\mu\nu}\tilde G^{a\mu\nu}.$$
- $\bar\theta$ 是物理量 —— 它与夸克质量矩阵的相位混合：$\bar\theta = \theta + \arg\det M_q$ —— 且破坏 **P 与 CP**。
- 它预言中子电偶极矩 (EDM)；实验给出 $|\bar\theta|\lesssim 10^{-10}$。**⚠ 核实精确的 nEDM 限。**
- **问题所在：** $\bar\theta$ 是无量纲常数，没有对称性迫使它小；$\mathcal O(1)$ 才"自然"，为什么却 $<10^{-10}$？

## Peccei–Quinn 解法

- **思想：** 让 $\theta$ *弛豫*到零。加入作用于标量 $\Phi$ 的全局 $U(1)_{PQ}$：
$$\Phi \to e^{i\alpha/f_a}\Phi, \qquad \Phi = \frac{f_a}{\sqrt2}\,e^{i a/f_a}.$$
- $U(1)_{PQ}$ 在 QCD 下**带反常**：其流发散含拓扑密度（示意）：
$$\partial_\mu j^\mu_{PQ}\;\propto\; m_a^2 f_a^2\,\sin(a/f_a)\;+\;\frac{g_s^2}{32\pi^2}\,G\tilde G.$$
- PQ 相旋转对 $a$ 表现为**平移** ($a\to a+c\,f_a$)，于是*有效* CP 破坏组合变成场依赖：
$$\bar\theta_{\rm eff}(a) = \theta + \arg\det M_q + \frac{a}{f_a}.$$
- QCD 瞬子生成势 $V(a)$，极小值位于 $\bar\theta_{\rm eff}=0$ ⇒ $a$ **动力学地驱动** $\bar\theta_{\rm eff}\to 0$。代价是一个新的轻粒子，**强 CP 问题得解**。

## SSB → 轴子（SSB 速览）

- 取复标量，**墨西哥帽**势 $V(|\Phi|)=-\mu^2|\Phi|^2+\lambda|\Phi|^4$，在*全局*相位旋转 $U(1)$ 下不变。
- 真空 $\langle\Phi\rangle=f_a/\sqrt2$ **选定了相位**，自发破缺该 $U(1)$。
- 写 $\Phi=\tfrac{f_a+a}{\sqrt2}\,e^{i\eta/f_a}$：径向是重标量；**角向 $\eta$ 是无质量 Goldstone 玻色子**（每破缺一个*全局*生成元一个无质量模）。
- *精确*全局对称性下该 Goldstone 无质量。这里对称性被显式破坏（反常），于是获得**小质量** → **赝 Goldstone 玻色子** = 轴子。**一句话："轴子"的全部就是这句。**

## 三种风味（1 参数 → 2 参数 → 景观）

- **QCD 轴子 — 1 参数 $f_a$。** 强 CP 定物理；QCD 定质量：
$$V_{\rm QCD}(a)\simeq m_a^2 f_a^2\big(1-\cos(a/f_a)\big), \qquad m_a f_a = \sqrt{\chi_{\rm top}} \simeq m_\pi f_\pi\,\frac{\sqrt{m_u m_d}}{m_u+m_d}$$
$$\Rightarrow\; m_a \simeq (5\text{–}6)\times10^{-6}\,\mathrm{eV}\left(\frac{10^{12}\,\mathrm{GeV}}{f_a}\right).$$
  原型拉氏量：**PQWW**（最小）、**KSVZ**、**DFSZ**（后两者因重夸克的色/荷不同而轴子-光子耦合不同）。
- **ALP — 2 参数 $(m_a, f_a)$。** 去掉强 CP 起源：轻赝标量带*独立*的小质量与光子耦合；只有 $f_a$ 定相互作用强度。
- **弦轴子 — 景观。** 把 10 个弦维中的 6 个卷曲到微小内部空间。描述该空间的场是**模** (moduli)（标量 = 大小与形状）与**轴子**（赝标量，来自反对称弦 2-形式 $B_2$ 在内部空间 2-环面 (2-cycle) 上的积分）。一般紧化有**许多**（几十到几百）这样的场，各为轻 ALP，各有 $(m_a,f_a)$。

## 推导：QCD 轴子质量（简述）

- CP 角附近的 QCD 真空能：$E_{\rm vac}(\bar\theta)=E(0)+\tfrac12\chi_{\rm top}\,\bar\theta^2+\cdots$，其中 $\chi_{\rm top}\equiv\left.\partial^2_{\bar\theta}E_{\rm vac}\right|_0$ 是**拓扑易感度**。
- 轴子移动该角：$\bar\theta\to\bar\theta+a/f_a$；取裸 $\theta=0$ 得轴子势 $V(a)=\tfrac12\chi_{\rm top}(a/f_a)^2=\tfrac12\frac{\chi_{\rm top}}{f_a^2}\,a^2$。
- 读出二次项系数：$m_a^2=\chi_{\rm top}/f_a^2\;\Rightarrow\;\boxed{\,m_a f_a=\sqrt{\chi_{\rm top}}\,}$。
- **ChPT（2 味）：** $\chi_{\rm top}\simeq m_\pi^2 f_\pi^2\,\dfrac{m_u m_d}{(m_u+m_d)^2}\;\Rightarrow\;m_a f_a\simeq m_\pi f_\pi\,\dfrac{\sqrt{m_u m_d}}{m_u+m_d}\approx(5\text{–}6)\times10^{15}\,\mathrm{eV}^2$。
- ⚠ 2 味*手征极限*结果 —— 3 味/格点值定精确数字。注意 $\chi_{\rm top}\to0$（当 $m_{u,d}\to0$）（手征极限下轴子无质量），与其*赝*Goldstone 身份自洽。

## 主要公式（速查）

$$\mathcal L_\theta=-\frac{g_s^2}{32\pi^2}\bar\theta\,G\tilde G,\qquad \bar\theta=\theta+\arg\det M_q$$
$$\bar\theta_{\rm eff}(a)=\theta+\arg\det M_q+\frac{a}{f_a}\;\to\;0\quad(\text{轴子弛豫到 }\bar\theta_{\rm eff}=0)$$
$$m_a f_a=\sqrt{\chi_{\rm top}}\simeq m_\pi f_\pi\,\frac{\sqrt{m_u m_d}}{m_u+m_d}$$

## 物理图像

- 轴子*就是* PQ 破缺的准 Goldstone；其小质量是反常"漏"进来的。轻但非无质量。
- **为什么 ULA 窗口必须是 ALP 而非 QCD 轴子：** $m_a\propto f_a^{-1}$ 给出 $m_a\sim10^{-5}$ eV 只在 $f_a\sim10^{12}$–$10^{13}$ GeV。要把 $f_a$ 推到 $10^{18}$+ GeV（$m_a\lesssim10^{-18}$ eV 所需）已超 Planck 能标，且 QCD 势不再决定 $m_a$。故 $10^{-33}\!\lesssim m_a\!\lesssim\!10^{-18}$ eV 的超轻场是质量*独立*的 **ALP** —— 正是 ALP 为 2 参数模型的原因。（呼应 [[axion-cosmology-intro]]。）
- *同一*反常结构既给出强 CP 缓解，也把 $a$ 耦合到光子 —— 轴子/ALP 可用 CMB 探针的原因。

## 前瞻链接：轴子-光子耦合

$$\mathcal L\supset -\frac14\,g_{a\gamma}\,a\,F_{\mu\nu}\tilde F^{\mu\nu}=g_{a\gamma}\,a\,\vec E\!\cdot\!\vec B,$$
其中 $g_{a\gamma}\sim \dfrac{\alpha}{2\pi f_a}\times(\text{荷因子})$（模型依赖）。**这就是驱动 [[cosmic birefringence]] 的耦合** —— 时/空变化的 $a$ 旋转 CMB 偏振。见 Marsh §9.9 与 [[birefringence_p18]]。

## 开放问题

- $\chi_{\rm top}$ 的 3 味修正（奇异夸克贡献）与精确格点值。
- KSVZ vs DFSZ：重夸克荷如何改变 $g_{a\gamma}$。
- 弦轴子为何*轻* —— 什么设定/稳定模的质量？

## 易错点

- **赝 vs 真 Goldstone：** 轴子是*赝*的（小质量来自反常），不是精确无质量 Goldstone。
- **不要外推** $m_a\propto f_a^{-1}$ 到 ULA 区域 —— 质量来源不同（见物理图像）。
- **$f_a$ vs $a$：** $f_a$ 是*能标*（VEV，定耦合）；$a$（或 Marsh 的 $\phi$）是*场*。

## 相关

- [[qcd-gtilde-total-derivative]] — 本笔记默认的 QCD 背景（场强、对偶、$G\tilde G$ 全导数、$\theta$-项与拓扑）
- [[axion-cosmology-intro]] — 本笔记所支撑的入门笔记
- [[cosmic birefringence]] — 下游 CMB 应用
- [[string theory axions]] — 严格弦理论一侧
- [[EFT of large-scale structure]]
