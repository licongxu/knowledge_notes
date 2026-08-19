---
title: 宇宙双折射 (CB) — 领域现状 (2026-08) + 项目地图
date: 2026-08-18
tags:
  - cmb_birefringence
  - cmb
  - axion
  - parity_violation
  - draft
source: "[[birefringence_p18]] [[birefringence_tomographic]] [[anisotropic_birefringence_Bmodes]] [[polarized_cmb_physics]] [[axion_cosmology_review]] + arXiv SOTA sweep 2024-2026-08"
prerequisites:
  - "[[CMB polarization]]"
  - "[[axion-fundamentals]]"
  - "[[qcd-gtilde-total-derivative]]"
status: draft
aliases:
  - 宇宙双折射
  - CB 中文
---

# 宇宙双折射 (Cosmic Birefringence, CB)

> 英文版: [[cosmic-birefringence]]

> 时变赝标量 $\phi$ 通过 $-\frac{g}{4}\phi\,F_{\mu\nu}\tilde F^{\mu\nu}$ 与光子耦合，使 CMB 偏振旋转角度 $\beta$。在宇称偶的 $\Lambda$CDM 中，宇称奇谱 $C_\ell^{EB}, C_\ell^{TB}$ 为零；CB（或仪器误差 $\alpha$）会使其非零。Planck 2018 曾见 ~3σ 超出；**2026 年 8 月：ACT+Planck 联合分析声称** $\beta=0.277^\circ\pm0.057^\circ$ **（4.8σ）** —— Planck/ACT 同号超出，但系统误差（尘埃 $EB$、角度定标）尚未完全审计。各向异性 CB：未探测到，$A_{CB}\lesssim10^{-4}$。核心问题：若真实存在，$\phi$ 是暗能量、暗物质、早期暗能量 (EDE) 还是拓扑缺陷？
>
> **来源：** [[birefringence_p18]] (M&K 2021)，[[birefringence_tomographic]] (Nakatsuka+ 2022)，[[anisotropic_birefringence_Bmodes]] (Lonappan+ 2025)，[[polarized_cmb_physics]] (Komatsu review)，[[axion_cosmology_review]] §9.9 (Marsh)；arXiv ID 内联标注（2024–2026-08 综述；2026 年测量值已对照 abstract 核实）。

## 1. 领域现状

### 各向同性 $\beta$（2026-08）

| 数据集 | $\beta$ (deg) | 显著性 | 备注 |
|---|---|---|---|
| WMAP 2009 | $\alpha+\beta=-0.36\pm1.24$ | — | 需地面定标才能拆分 $\alpha,\beta$ |
| Planck 2013 | $0.31\pm0.05$ (stat) | ~2σ (stat) | 由 $\sigma_{\rm syst}(\alpha)=0.28^\circ$ 主导 |
| POLARBEAR | $-0.61\pm0.22$ | ~2.8σ | 符号相反（见 [[birefringence_p18]] 引述） |
| **Planck 2018 PR3** ([[birefringence_p18]]) | $0.35\pm0.14$ | 2.4σ | 联合拟合 $\alpha_\nu(\nu)+\beta$，CMB+前景 |
| Planck 2018 (arXiv:2201.07682) | $\approx0.3$ | ~3σ | 所谓 "3σ hint" |
| Planck PR4 (arXiv:2507.22109) | $0.32\pm0.12$ | 2.7σ | 场级混合 E-B ILC |
| Planck PR4 (arXiv:2507.16714) | $0.30\pm0.05$ | — | 无标度依赖 $\beta(\ell)$ |
| **ACT DR6** (arXiv:2509.13654) | $0.215\pm0.074$ | 2.9σ | 独立数据，同号 |
| SPIDER+Planck+ACT (arXiv:2510.25489) | $\alpha+\beta$ | ~7σ | 总有效旋转 |
| **ACT+Planck** (arXiv:2608.06480) | $0.277\pm0.057$ | **4.8σ** | 剔除尘埃后 3.5σ；$\beta=0$ 要求尘埃模型*和*先验同时失效 |

### 各向异性 $\beta(\hat n)$ — 零结果

| 分析 | 结果 |
|---|---|
| POLARBEAR 4-pt (arXiv:2001.10465)；Planck (arXiv:2401.11973, 2502.07654) | 与 0 相容 |
| SPTpol 精确理论、无 thin-LSS 近似 (TN24, arXiv:2404.13771) | thin-LSS **高估** $C_\ell^{BB}$ ~10× ($\ell\lesssim10$)、2× ($\ell\gtrsim100$) |
| 4 实验组合 ([[anisotropic_birefringence_Bmodes]]) | $A_{CB}<1.0\times10^{-4}$ (95%)；最佳拟合 $0.42^{+0.40}_{-0.34}\times10^{-4}$ |
| **SPT-3G** (arXiv:2510.07928) | $A_{CB}<1.2\times10^{-4}$；含透镜先验 $<0.53\times10^{-4}$ |
| BICEP/Keck XXI (arXiv:2603.06812) | 首个 $\beta(\ell)$-step 限，$g=0.11\pm0.37$ (68%) |
| 去透镜 (arXiv:2503.04708) | 各向异性拟合前 +30% |

### 前景预测

| 实验 | 状态 | CB 灵敏度 |
|---|---|---|
| BICEP/Keck | BK18 已分析 | 天面上 $\sim0.078^\circ$ (arXiv:2410.12089, 2510.13032) |
| ACT | DR6 | $0.074^\circ$ (68%) |
| Simons Observatory | 2024 首光 | 定标至 $0.10^\circ$ (arXiv:2606.11300)；高 $\ell$ EB 形状 |
| **LiteBIRD** | ~2032 发射 ⚠ | $0.3^\circ$ 对应 **5–13σ**（总误差 ~0.02°；arXiv:2503.22322）；再电离 bump |
| CMB-S4 | ~2027 首光 | $\sim1\,\mu$K-arcmin；$m_\phi$ 可**独立于** $\alpha$ 测定 |
| AliCPT-1 | ⚠ | $0.09^\circ$ (1 年) $\to$ $0.026^\circ$ (4 年) (arXiv:2510.21221) |

**结论（2026）：** 按作者口径信号 ~5σ；近期关键问题是系统误差审计；各向异性 CB + 交叉相关 + 质量层析是最干净的新结果方向。

## 2. 物理

### 2.1 耦合 → 旋转

$$\omega_\pm = k\left(1\mp\frac{g}{2k}\dot\phi\right)\ \ \text{(WKB)}\qquad\Rightarrow\qquad \beta = \frac{g}{2}\int_{t_{\rm LSS}}^{t_0}dt\,\dot\phi = \frac{g}{2}\big[\phi(t_0)-\phi(t_{\rm LSS})\big]$$

- **全导数：** $g\phi F\tilde F = g\,\partial_\mu(\phi K^\mu_{\rm EM})$ —— 常数 $\phi$ 无作用；只有 $\dot\phi$ 或 $\nabla\phi$ 才有物理效应。与 QCD 中 $G\tilde G$ 同构 → [[qcd-gtilde-total-derivative]]。
- **频率无关性**用于区分机制：

| $\beta(k)$ | 机制 |
|---|---|
| 常数 | 赝标量 Chern-Simons 耦合（或 B 场中磁矩暗物质 —— mimic） |
| $\propto\nu^{-2}$ | 法拉第旋转（IGM/原始 B 场） |
| $\propto k^n$，$n=1,2$ | Lorentz/CPT 破坏（量子引力）；Planck 已对 $n$ 给出限制 |

- **约定：** $\beta>0$ = 顺时针（CMB PA 约定）；系数在不同文献不同：$g/2$ (Nakatsuka)、$\alpha/2f$ (Komatsu)、$g$ (Marsh) —— 写作时必须声明自己的约定。$g_{a\gamma}\sim\frac{\alpha}{2\pi f_a}\times$(荷因子) → [[axion-fundamentals]]。

### 2.2 各向同性旋转：宇称奇谱

$$C_\ell^{EB} = \tfrac12\sin(4\beta)\big(\tilde C_\ell^{EE}-\tilde C_\ell^{BB}\big),\qquad C_\ell^{EE} = \cos^2 2\beta\ \tilde C_\ell^{EE}+\sin^2 2\beta\ \tilde C_\ell^{BB}$$

- $C_\ell^{EB}, C_\ell^{TB}$ 为**宇称奇** —— 在任何宇称偶模型中为零；干净的新物理通道（尘埃原则上也可产生宇称奇谱：arXiv:2408.06214）。
- 只有当 $\tilde C_\ell^{EE}\neq\tilde C_\ell^{BB}$ 时旋转才产生 $EB$（复合时期标量偏振 E 主导 → $EB$ 是主力；再电离时期 TE 主导 → $TB$）。
- **洗消 (washout)：** 若 $\beta$ 在 LSS 厚度内振荡，视线积分相消 → 仅当 $m\lesssim3H_{\rm dec}\approx10^{-28}$ eV 才有显著 CB（Marsh §9.9）。
- **定标-物理简并：** 仪器角度误差在 $C_\ell^{EB}$ 单独看来与物理 $\beta$ 不可区分。破简并三招：(1) 频率依赖（前景只"看到" $\alpha_\nu$ —— [[birefringence_p18]]）；(2) $\ell$-形状（层析，§4）；(3) 场级 map（arXiv:2507.22109）。

### 2.3 各向异性旋转：E 模 → B 模

$$C_\ell^{BB}\big|_{CB} = 4\sum_{\ell'L}\frac{(2\ell'+1)(2L+1)}{4\pi}
\begin{pmatrix}\ell & L & \ell'\\ 4 & 0 & -2\end{pmatrix}^{2}
C_{\ell'L}^{EE}\,C_L^{\alpha\alpha},\qquad
p_{\ell L\ell'}=\tfrac{1-(-1)^{\ell+L+\ell'}}{2}\ (\text{仅宇称奇扇区})$$

- 旋转图 $\alpha(\eta,\hat n)=-\frac{g}{2}\delta\phi(\eta,\chi\hat n)$；$C_L^{\alpha\alpha}\simeq2\pi A_{CB}/[L(L+1)]$，$A_{CB}\equiv(\frac{g}{2})^2(\frac{H_I}{2\pi})^2[\frac{k^2}{(2\pi)^2}P_\phi]$ ⚠ pivot 约定：对照 TN24 核实。
- 使用**精确**（无 thin-LSS 近似）谱（TN24, arXiv:2404.13771；代码 `biref-aniso-bb`，分析 `github.com/antolonappan/bbCAB`）；双折射+透镜+再电离联合 MAP 重建正在出现 (arXiv:2503.03682)。

### 2.4 来源与质量窗口

| 来源 | $m_\phi$ / 特征 | 特征信号 |
|---|---|---|
| DE 型 ULA | $\lesssim10^{-33}$ eV | $\beta$ 同时来自再电离**和**复合；bump 峰值在 $m\sim10^{-32}$；$|\Delta\beta|<1.4\times10^{-2}$ rad (Marsh, ⚠ 单位) |
| DM 型 ULA | $10^{-32}$–$10^{-30}$ eV | 低 $\ell$ 压低/变形；$m\gtrsim10^{-28}$ eV **洗消**；非线性聚团与静态信号不兼容 (arXiv:2408.08063) |
| 大质量 ALP | $\gtrsim10^{-28}$ eV | 复合时期内振荡 → 高 $\ell$ 峰**位移** ($D_A/r_s$)、符号翻转（[[birefringence_tomographic]]） |
| 轴子/ALP EDE | 早期演化 | CB **且** $H_0$ 张力 (arXiv:2408.09521, 2601.13624, 2605.24341) |
| 畴壁/缺陷 | 拓扑 | 各向同性 + 各向异性；引力波背景 (arXiv:2312.14104, 2503.18417, 2605.11065) |
| 多场 axiverse | 多场 | 叠加缓解洗消 (arXiv:2306.16355, 2512.21888) |
| 振荡 ALP、非对称势 $V$ | 复合期振荡 | DM 型质量下仍有大 $EB$ (arXiv:2407.14162) |

## 3. 系统误差与简并

- **尘埃 EB：** 4.8σ 声称 = 尘埃 EB 模型 + 仪器先验的联合似然；剔除尘埃后仍 3.5σ (arXiv:2608.06480)。独立佐证：Planck PR4 场级 2.7σ，"对前景稳健"。
- **定标：** 地面实验 $\alpha$ 先验来自光学模型；Planck $\sigma_{\rm syst}=0.28^\circ$（旧的主要项）；BICEP3 天面上 $0.078^\circ$；SO-SAT 交叉定标 $0.10^\circ$。
- **支 (branch) 歧义：** $C_\ell^{EB}$ 只定 $\sin4\beta$，$C_\ell^{EE}$ 只定 $\cos^2 2\beta$ → 仅凭 CMB $EB$，$\beta$ 模 $\pi/2$ 且带符号歧义；$TB$、各向异性 CB、$\ell$-形状只能部分破解 (arXiv:2405.15538)。**必须声明所用支。**
- **不要平均** 0.35/0.32/0.30/0.277° —— 不同释放/mask/先验；需要联合似然。

## 4. 层析：DE 还是 DM？（[[birefringence_tomographic]], arXiv:2203.08560）

两个可见度峰（复合 $z\approx1090$、再电离 $z\approx7$）→ $C_\ell^{EB}$ 的 $\ell$-形状编码 $\phi$ 演化*发生的时期*：

$$C_\ell^{EB}=\tfrac12\Big[\sin4\beta_{\rm rec}\,\tilde C_\ell^{E_{\rm rec}E_{\rm rec}}+\sin4\beta_{\rm rei}\,\tilde C_\ell^{E_{\rm rei}E_{\rm rei}}+\sin2(\beta_{\rm rei}+\beta_{\rm rec})\,\tilde C_\ell^{E_{\rm rei}E_{\rm rec}}\Big]$$

$$\beta_\ell^{(\rm eff)}=\tfrac14\arcsin\!\Big(\frac{2x_\ell}{1+x_\ell}\frac{C_\ell^{EB}}{C_\ell^{EE}}\Big),\quad x_\ell=\frac{\ell}{2(1+\ell)};\qquad \text{低 }\ell\to\text{ 再电离},\ \ \text{高 }\ell\to\text{ 复合}$$

- 即使 $\beta_{\rm rei}=0$，第三项（常被忽视）仍留下小 bump。
- **临界质量：** $m_\phi\gtrsim10^{-32}$ eV → bump/高 $\ell$ 比变化；$m_\phi\gtrsim10^{-28}$ eV → 峰位移 + 符号翻转。
- **预测：** LiteBIRD：从形状得下限 $m_\phi\lesssim10^{-28}$ eV，近似独立于 $\alpha$ 先验；确认 bump **可排除 DE**。SO/CMB-S4：上限；CMB-S4 精确测定 $m_\phi$，独立于 $\alpha$。卫星+地面互补。
- 2026：用当前数据做 SBI 判决 (arXiv:2602.12019)。局限：$\Omega_\phi h^2\lesssim0.006$（未入 Friedmann 方程）、固定宇宙学、单同质场、$C_\ell^{EB}$ 无透镜、Boltzmann 无各向异性。

## 5. 若 $\beta\approx0.3^\circ$ 真实

量级：$\beta\approx5\times10^{-3}$ rad → $g\,\Delta\phi\sim10^{-2}$ → 对 $g_{a\gamma}\sim\alpha/2\pi f_a$：除非有 radian 量级 misalignment，$f_a\ll10^{13}$–$10^{14}$ GeV。CB 限 $\sim$ 与温度给出的 DM 丰度限同量级（Marsh §9.9），同一 $(f_a,m_a)$ 区域（LSS 亦同）。

| 模型 | 状态 |
|---|---|
| DE 型单场 | 最难：须从再电离演化到今天、亚主导、无洗消 (arXiv:2408.08063)；选项：$w\neq-1$ 动力学轴子 (arXiv:2503.18924) |
| EDE + $H_0$ 张力 | 正在活跃压测 (arXiv:2408.09521, 2601.13624, 2605.24341)；CB 也可模拟/缓解 BAO-CMB 张力 (arXiv:2506.22999) |
| 畴壁 | 各向同性+各向异性；swampland 判别器 (arXiv:2503.18417, 2607.27318) |
| 奇异模型 | 3-form (arXiv:2608.05296)、真空界面 (arXiv:2605.11065)、CP 破坏物质耦合 (arXiv:2311.03536) |
| 零结果 | 4.8σ 是声称而非确认；"系统误差未解决"（作者原话） |

## 6. 项目想法（可行性 → 影响力）

| # | 想法 | 数据 / 工具 | 为何是现在 |
|---|---|---|---|
| 1 | **4.8σ 的系统误差审计**：尘埃 $EB$ 模板 (arXiv:2408.06214)、$\alpha$ 先验、map 空间 vs 谐波空间 (arXiv:2502.07654)、$n\pi/2$ 支 | Planck PR4 NPIPE + ACT DR6；NaMaster/CAMB/emcee | 正处于阈值，每个 $\sigma$ 都关键；干净的确认/排除论文 |
| 2 | **用 2025-26 数据做层析判决**：bump/高 $\ell$ 比、$m_\phi\in10^{-32}$–$10^{-28}$ eV、SBI DE-vs-DM（模板 arXiv:2602.12019） | 同上 + 修改版 CLASS（Boltzmann+$\phi$ 运动方程） | 2022 年的预测，数据已改进 2–3 倍；当前数据上的判决尚未做 |
| 3 | **各向异性 CB × 交叉相关**：CMB×LSS (arXiv:2407.02144)、CMB×类星体 (arXiv:2509.22273)、超越 2 点统计的 CNN (arXiv:2411.05002) | NPIPE + DESI/Quaia；`biref-aniso-bb` | 理论模板 2024-25 才完成；greenfield |
| 4 | **标度依赖旋转** / 早期宇称破坏（接续 BK XXI, arXiv:2603.06812） | BK18/BK24 + ACT DR6 + Planck PR4 | 6 个月前发表，尚无跟进 |
| 5 | **非 CMB 交叉探针**：$\beta(z)$ 射电层析 (arXiv:2504.06709, 2607.02664, 2402.18568)、21cm、$\gamma$ 射线偏振 | RFC/CLASS、射电巡天、Fermi-LAT ⚠ 重新推导限 | 若信号真实，旋转的*红移*是决定性的；CMB 单独给不出 |
| 6 | **下一代预测**：各向同性+各向异性联合 (arXiv:2607.17500) + 层析；LiteBIRD 系统误差预算（5–13σ 的散布由系统误差主导） | LiteBIRD/SO/S4 参数 | 对合作组直接有用 |

进入路线：**1 → 2 → 3/4**；5/6 作为合作保留。

## 7. 速查表

$$G_\beta:\quad \beta=\frac{g}{2}\big[\phi(t_0)-\phi(t_{\rm LSS})\big]\,,\qquad C_\ell^{EB}=\tfrac12\sin4\beta\,(\tilde C_\ell^{EE}-\tilde C_\ell^{BB})$$
$$C_\ell^{BB}\big|_{CB}=4\sum_{\ell'L}\frac{(2\ell'+1)(2L+1)}{4\pi}\begin{pmatrix}\ell&L&\ell'\\4&0&-2\end{pmatrix}^{2}C_{\ell'L}^{EE}C_L^{\alpha\alpha}\,,\qquad C_L^{\alpha\alpha}\simeq\frac{2\pi A_{CB}}{L(L+1)}$$
$$m_\phi\gtrsim10^{-32}\,{\rm eV}:\ \text{bump 形状}\qquad m_\phi\gtrsim10^{-28}\,{\rm eV}:\ \text{峰位移/符号翻转（洗消 }m\gtrsim3H_{\rm dec}\text{）}$$
$$\beta_\ell^{(\rm eff)}=\tfrac14\arcsin\!\Big(\frac{2x_\ell}{1+x_\ell}\frac{C_\ell^{EB}}{C_\ell^{EE}}\Big)\,,\qquad x_\ell=\frac{\ell}{2(1+\ell)}$$
$$\text{2026-08: }\ \beta=0.277^\circ\pm0.057^\circ\ (4.8\sigma)\,,\quad A_{CB}\lesssim10^{-4}\ (95\%)\,,\quad \text{LiteBIRD: }0.3^\circ\text{ at }5\text{--}13\sigma$$

## 8. 易错点

> [!warning] 约定与常见混淆
> - $\alpha$（仪器）vs $\beta$（物理）：在各向同性 $C_\ell^{EB}$ 中精确简并；4.8σ 的数值包含尘埃模型 + 定标先验。
> - $n\pi/2$ 支：声明所用支（当前所有分析都假设 ~0.3°）。
> - 符号/系数丛林：$\beta>0$ 顺时针；$g/2$ vs $\alpha/2f$ vs $g$；Marsh 的 $|\Delta\beta|<1.4\times10^{-2}$ 是**弧度**（⚠ 复核）。
> - 2024 年前的 thin-LSS 各向异性预测在高 $\ell$ 高估 ~10× —— 不可信。
> - 洗消（$m\lesssim10^{-28}$ eV 窗口）是探针选择效应，不是模型预言。
> - $EB$ 要求 $\tilde C^{EE}\neq\tilde C^{BB}$；$TB$（再电离）与 $EB$（复合）探测不同时期。
> - 法拉第 mimic（$\nu^{-2}$）：多频工作必须显式建模。
> - 不要平均不同释放；$\beta\neq\bar\theta$（无强 CP 含义 —— 只有全导数结构上的平行）。

## 9. 开放问题

- 真实信号还是残余系统误差？（项目 1）
- DE、DM、EDE 还是缺陷？bump 现在测出什么？（项目 2）
- $10^{-4}$ 量级的各向异性 CB —— SPTpol 单独 ~2σ vs 组合零结果？
- 哪一支 $n\pi/2$；LiteBIRD/S4 能否经 $TB$+形状关闭它？
- CB + $H_0$：加 DESI BAO + SN 后 EDE 是否更受 favor (arXiv:2601.13624)？

## 10. 阅读地图与工具

**顺序：** [[polarized_cmb_physics]]（物理，~1 h）→ [[birefringence_p18]]（提取，~1 h）→ [[birefringence_tomographic]]（解释，半天）→ [[anisotropic_birefringence_Bmodes]]（各向异性，半天）→ SOTA: 2509.13654, 2608.06480, 2510.07928, 2603.06812, 2404.13771, 2405.15538, 2509.22273, 2503.22322。库内前置：[[axion-fundamentals]]、[[axion-cosmology-intro]]、[[qcd-gtilde-total-derivative]]。

**数据：** Planck PR4 NPIPE, ACT DR6, SPT-3G, BICEP/Keck XVIII/XXI, Quaia, DESI。**代码：** `biref-aniso-bb`（`github.com/antolonappan/bbCAB`）、修改版 CLASS、CAMB、NaMaster、QuickPol、emcee。

## 相关

- [[axion-fundamentals]] — 本笔记所探针的 $g_{a\gamma}F\tilde F$ 耦合
- [[axion-cosmology-intro]] — ULA 质量窗口、misalignment、洗消
- [[qcd-gtilde-total-derivative]] — 为什么全导数算符可以有物理效应
- [[standard-model-refresher]] — 宇称破坏的背景
