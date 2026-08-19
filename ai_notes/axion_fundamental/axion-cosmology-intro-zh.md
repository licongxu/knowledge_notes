---
title: 轴子宇宙学 — 入门
date: 2026-08-18
tags:
  - axion
  - cosmology
  - cmb
  - draft
source: "[[axion_cosmology_review]]"
prerequisites:
  - "[[FRW cosmology]]"
  - "[[inflation]]"
  - "[[CMB polarization]]"
  - "[[strong-CP problem]]"
status: draft
aliases:
  - 轴子宇宙学入门
  - 超轻轴子
---

# 轴子宇宙学 — 入门

> 英文版: [[axion-cosmology-intro]]

> **来源：** [[axion_cosmology_review]]（§1, pp. 3–5）；线上 arXiv:1510.07633 (Marsh, *Axion Cosmology*)
> **§1 引用的基础文献：** Weinberg (1989) —— "危机"框架；Peccei–Quinn (1977)；QCD 轴子 (Wilczek / Weinberg, 1978)；原型模型 KSVZ 与 DFSZ (1980)
> **前置：** [[FRW cosmology]]、[[inflation]]、[[CMB polarization]]、[[strong-CP problem]]

> [!note] 约定（Marsh §1 "Notes"）
> - 单位制：$c=\hbar=k_B=1$；量以 eV、$M_\odot$、pc、K 为语境。
> - 傅里叶：$x$ 的共轭是 $k$；"$\sqrt{2\pi}$ 在 $dk$ 下"（对称）约定。⚠️ 可能与其它文献不同 —— 做 $2\pi$ 因子核算前重新检查。
> - 约化 Planck 质量：$M_{\rm pl}=1/\sqrt{8\pi G}=2.435\times10^{27}$ eV。
> - 度规：mostly-positive $(+---)$。

## 核心思想

- **精密宇宙学是一场"危机"。** ΛCDM 模型由**六个数**固定，每一个都是基础物理问题（Marsh §1，呼应 Weinberg 1989："物理在危机中繁荣"）。
- **轴子是统一候选者。** 一族轻赝标量同时涉及暗物质、初始条件/暴胀、宇宙常数问题、小尺度结构"危机"，以及 —— 经 CP 破坏 —— 重子生成。
- **本综述聚焦超轻轴子 (ULA)** —— 一个此前未被综述覆盖的质量窗口，由 CMB、LSS、星系形成（局部 + 高 $z$）、再电离探针。
- **"轴子"取最广义用法：** 任意轻赝标量场（宇宙学的很大一部分里标量/赝标量区分无关紧要）。

## 六个数（"危机"）

- **2 × 初始条件** — 近标度不变 ⇒ 需要早期加速（暴胀），热大爆炸所缺。
- **1 × 暗物质** — 没有 SM 粒子同时稳定、冷且弱耦合。
- **1 × 重子** — 物质/反物质不对称（重子生成）无明显 SM 途径。
- **1 × 结构形成 / 再电离。**
- **1 × 宇宙常数** — Weinberg 问题。

## 定义

- **QCD 轴子** — Peccei–Quinn 强 CP 问题解的粒子；质量来自 QCD 手征对称破缺；**1 参数**模型由衰变常数 $f_a$ 设定（模型：PQWW, KSVZ, DFSZ）。
- **ALP（类轴子粒子）** — 自发破缺的全局（手征）对称的赝标量 Goldstone 玻色子；**2 参数**模型 $(m_a, f_a)$。
- **弦轴子** — 来自紧致空间几何（模）的赝标量；大量轴子的景观，势/动能项参数自由。
- **ULA（超轻轴子）** — 质量窗口 $10^{-33}\lesssim m_a\lesssim10^{-18}$ eV 内的轴子。
- **$f_a$** — 轴子衰变常数（PQ 破缺能标；定耦合）。
- **$m_a$** — 轴子质量。

## 主要公式

ULA 质量窗口（Marsh Eq. 1），各边界的物理起源：

$$
10^{-33}\,\mathrm{eV} \;\lesssim\; m_a \;\lesssim\; 10^{-18}\,\mathrm{eV}
$$

- **下界** $\simeq H_0/h = M_H = 2.13\times10^{-33}\,$eV $= 100\,$km s$^{-1}\,$Mpc$^{-1}$ — 轴子**暗能量**约束。
- **上界** $\sim$ **重子 Jeans 尺度** — ULA 对结构形成/再电离的效应开始可区分之处。
- 约化 Planck 质量（Marsh "Notes"）：$M_{\rm pl} = 1/\sqrt{8\pi G} = 2.435\times10^{27}\,$eV。

## 物理图像

- 质量窗口是*物理的*，非任意：低于 $M_H$，相干场无法冻结为暗物质（那是暗能量领地）；高于重子 Jeans 尺度，ULA 与冷暗物质不可区分。
- "轻赝标量"的一般框架正是让**一个场**同时充当 DM、inflaton、暗能量、*以及* CMB 偏振旋转源的原因 —— 通向 [[cosmic birefringence]] 的桥。
- QCD 轴子与 ULA/ALP 区位于质量轴**两端**，不可混同。

## 开放问题

- 具体应用适用哪个区（QCD vs ULA/ALP）—— 质量轴决定。
- [[EFT of large-scale structure]] / Komatsu 是否用同一 $\sqrt{2\pi}$-under-$dk$ 傅里叶约定？（量纲分析前核实。）
- **对双折射目标：** 机制在 §9.3（真空）/ §9.9（宇宙学）—— $g_{\phi\gamma}$ 耦合加滚动/空间变化 $φ$ —— *不在*入门部分。
- 对照全分辨率图核实 Fig. 1（探针 vs $\log_{10} m_a$）的带位置。

## 相关

- [[cosmic birefringence]] — 下游主题；Marsh §9.3 与 §9.9
- [[EFT of large-scale structure]]
- [[axion fundamentals]] — 强 CP、PQ 机制、SSB 与弦轴子（基础）
- [[strong-CP problem]]
- [[string theory axions]]
