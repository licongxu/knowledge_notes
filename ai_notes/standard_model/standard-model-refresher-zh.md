---
title: 标准模型速览 — 一次过完的 SM 地图
date: 2026-08-18
tags:
  - standard_model
  - electroweak
  - qcd
  - draft
source: "[[SM_david_tong]]"
prerequisites:
  - "[[qcd-gtilde-total-derivative]]"
status: draft
aliases:
  - SM 速览
  - SM 速查表
---

# 标准模型速览 — 一次过完的 SM 地图

> 英文版: [[standard-model-refresher]]

> **目标：** 一次过、刷新约 3 年前学的标准模型骨架 —— 规范群、内容、拉氏量、希格斯机制 —— 公式只保留提醒"如何拼起来"所需的量。一张*地图*，非推导；深入处给链接，不展开。
> **来源：** [[SM_david_tong]] — David Tong, *The Standard Model*, Cambridge Part III。引用：§0（引言）、§5.1（结构）、§5.2（EWSB）、§3（QCD）、§6（味）、§7（中微子）。
> **姊妹笔记：** [[qcd-gtilde-total-derivative]] 覆盖本笔记只指不做的 QCD $\theta$-项一侧。

## 一段话

SM 是**手性规范理论**，群为 $G = SU(3)_c \times SU(2)_L \times U(1)_Y$，作用在**三代费米子 + 一个 Higgs 二重态** $H$ 上。强相互作用是未破缺的 $SU(3)$（渐近自由、禁闭）；弱与电磁力是 $SU(2)\times U(1)$，被 Higgs vev $v \approx 246$ GeV 自发破缺，剩下未破缺的 $U(1)_{EM}$（光子）加有质量 $W^\pm, Z$。所有基本粒子质量来自该 vev（强子另有 QCD 能标 $\Lambda_{\rm QCD}$）。拉氏量*由对称性决定*："写下所有 Lorentz-与规范不变的 marginal/relevant 项"（Tong §5.1.4）—— 项并不多。约 19 个自由参数（Tong §0："两打左右"），除注明外均已测出。

## 规范群（Tong eq. 5.1）

$$G = U(1)_Y \times SU(2) \times SU(3)$$

| 因子 | 规范玻色子 | 角色 | 状态 |
|---|---|---|---|
| $SU(3)_c$ | 8 胶子 $G^a_\mu$ | 强相互作用；旋转夸克**色** | 未破缺；禁闭，$\alpha_s(M_Z)\approx 0.12$ (Tong 5.69) |
| $SU(2)_L$ | 3 玻色子 $W^A_\mu$ | 弱同位旋；只作用于**左手**费米子（$L$ 之由来） | 被 Higgs 破缺 |
| $U(1)_Y$ | 1 玻色子 $B_\mu$ | **超荷 —— 不是电磁**；$U(1)_{EM}$ 在 EWSB 后涌现 (Tong 5.56) | 破缺（混入 $Z$） |

- **电荷：** $Q = T_3 + \tfrac{Y}{2}$（教科书约定；见下方约定坑）。
- 耦合：$g_s$ (SU(3))、$g$ (SU(2))、$g'$ (U(1))。
- 为什么恰好是这个积？经验事实 + 反常取消（下）强烈约束；Tong §5.1.6 讨论其中多少是被逼出来的。

## 物质内容（Tong eq. 5.2，一代）

写作 $(R_{SU(2)}, R_{SU(3)})_{Y}$，教科书 $Y$：

| 场 | 内容 | 表示 | $Y$ |
|---|---|---|---|
| $Q_L = \begin{pmatrix}u_L\\ d_L\end{pmatrix}$ | 夸克二重态 | $(2, 3)_{1/3}$ | $+\tfrac13$ |
| $u_R$ | | $(1, 3)_{4/3}$ | $+\tfrac43$ |
| $d_R$ | | $(1, 3)_{-2/3}$ | $-\tfrac23$ |
| $L_L = \begin{pmatrix}\nu_L\\ e_L\end{pmatrix}$ | 轻子二重态 | $(2, 1)_{-1}$ | $-1$ |
| $e_R$ | | $(1, 1)_{-2}$ | $-2$ |
| $H$ | Higgs 二重态 | $(2, 1)_{+1}$ | $+1$ |
| $\nu_R$ | *（最小 SM 无）* | $(1,1)_0$ —— 规范单态（"惰性"） | 0 |

- **每代 15 个 Weyl 费米子**（算色）：$Q_L$ 有 $2\times 3 = 6$，再加 $2 + 3 + 3 + 1$（Tong §5.1）；×3 代。Tong 全文用 Weyl 基 —— "右手"场是独立的左手场（如 $u_R$）；教科书课程用 Dirac 旋量 + h.c.。物理相同。
- **只有左手场在 SU(2) 二重态里** —— 这就是手性。因此 Higgs 前不存在规范不变的费米子质量项："SM 所有费米子*天然*无质量"（Tong §5.1.2）。
- **三代**，味指标 $i = 1,2,3$ —— "原因至今成谜"（Tong §5.1.3）。Yukawa 层级（$m_e \sim 0.5$ MeV $\ll m_b \sim 4$ GeV $\ll m_t \sim 173$ GeV；Tong Table 1）是 SM 最大未解之谜之一（"拼图"，§0；§6 味）。

## 拉氏量（Tong §5.1.4, eq. 5.23）

$$\mathcal L_{SM} = \mathcal L_{gauge} + \mathcal L_{fermi} + \mathcal L_{Higgs} + \mathcal L_{Yuk}$$

- **规范动能项**（eq. 5.24）：$\mathcal L_{gauge} = -\tfrac14 B_{\mu\nu}B^{\mu\nu} - \tfrac12 \mathrm{Tr}\, W_{\mu\nu}W^{\mu\nu} - \tfrac12 \mathrm{Tr}\, G_{\mu\nu}G^{\mu\nu}$（三因子的场强；$G_{\mu\nu}$ 即 [[qcd-gtilde-total-derivative]] 中的 QCD 场强）。
- **费米子动能项**：$\bar\psi i\gamma^\mu D_\mu \psi$，协变导数为
$$D_\mu = \partial_\mu - i g_s G^a_\mu T^a - i g\, W^A_\mu \frac{\tau^A}{2} - i g'\,\frac{Y}{2}\, B_\mu$$
  （如 $D_\mu Q_L$ 拾到全部三个耦合，Tong eq. 5.26）。
- **Higgs**：$\mathcal L_{Higgs} = (D_\mu H)^\dagger(D^\mu H) - V(H)$，$V = -\mu^2 H^\dagger H + \lambda (H^\dagger H)^2$（eq. 5.27）；势的基态满足 $H^\dagger H = v^2/2$（eq. 5.42）。
- **Yukawa 项**（eqs. 5.14–5.15，一代）：
$$\mathcal L_{Yuk} = -y_u\,\overline{Q}_L\,\widetilde H\, u_R - y_d\,\overline{Q}_L\, H\, d_R - y_e\,\overline{L}_L\, H\, e_R + \mathrm{h.c.}, \qquad \widetilde H \equiv i\sigma_2 H^* = \epsilon^{ab}H_b^\dagger$$
  $SU(2)$ 特殊：$2\otimes 2 = 3\oplus 1$ 且基础表示为**伪实** ($2 \cong \overline{2}$)，单态可两种构法 —— 用 dagger 或用 $\epsilon_{ab}$（故 $\widetilde H$ 存在，且 $u_R$ 耦合 $H^\dagger$ 而 $d_R$ 耦合 $H$）。
- **自由参数**只在此处：$g_s, g, g'$、$v$、$\lambda$ 与 Yukawa 耦合（→ EWSB 后 12 个费米子质量 + CKM 混合）。

## 电弱对称破缺（Tong §5.2）

- **vev：** $\langle H\rangle = \frac{1}{\sqrt2}\begin{pmatrix}0\\ v\end{pmatrix}$（eq. 5.42），$v \approx 246$ GeV（Tong 5.53 引 $\approx 250$；精确 $v = (\sqrt2\,G_F)^{-1/2} = 246.22$ GeV）。$v$ 是 SM 拉氏量**唯一的量纲参数**。
- **希格斯机制：** 展开 $H = e^{i\xi^A T^A}\frac{1}{\sqrt2}\begin{pmatrix}0\\ v+h\end{pmatrix}$（eq. 5.43）：三个相位 $\xi^A$ 被 $W^1, W^2, Z$ **吃掉**（单位规范），剩一个实标量 $h$ —— Higgs 玻色子，$m_h = \sqrt{2\lambda}\,v \approx 125$ GeV（eq. 5.46；2012 年 CERN 发现，2013 宣布）。
- **规范玻色子质量**（来自 $|D_\mu\langle H\rangle|^2$）：
$$M_W = \frac{gv}{2} \approx 80.4\ \mathrm{GeV}\ (5.48), \qquad M_Z = \frac{v}{2}\sqrt{g^2+g'^2} \approx 91.2\ \mathrm{GeV}\ (5.51), \qquad M_\gamma = 0$$
  模型预言 $M_W = M_Z\cos\theta_W < M_Z$（eq. 5.52，已观测）。
- **$Z$–光子混合**（eqs. 5.49–5.50）：$\cos\theta_W = \dfrac{g}{\sqrt{g^2+g'^2}}$，
$$Z_\mu = \cos\theta_W\, W^3_\mu - \sin\theta_W\, B_\mu, \qquad A_\mu = \sin\theta_W\, W^3_\mu + \cos\theta_W\, B_\mu$$
  vev 在生成元组合 $Q = T_3 + Y/2$ 下不变 —— 即**未破缺的 $U(1)_{EM}$**（Tong 5.59，其约定下）：$U(1)_Y \times SU(2) \to U(1)_{EM}$（eq. 5.56）。
- **电磁耦合：** $e = g\sin\theta_W = g'\cos\theta_W$（eq. 5.62），$\alpha = e^2/4\pi \approx 1/137$；$\sin^2\theta_W \approx 0.223$（Tong 5.55，$\mu = M_Z$ 处）。$W^\pm = (W^1 \mp iW^2)/\sqrt2$ 带电 $\pm 1$（eq. 5.65）；$Z$、$h$ 中性。
- **费米子质量**（eq. 5.79）：Yukawa 项代入 vev 得
$$m_X = \frac{y_X v}{\sqrt2}, \qquad X = u, d, e\ \ (\nu\ \text{若}\ \nu_R\ \text{存在})$$
  —— 每个基本费米子质量 = $v$ × 无量纲 Yukawa 耦合。（若 $\nu_R$ 不存在，最小 SM 中 $\nu_L$ 是无质量 Weyl 费米子 —— 但振荡表明中微子有质量；见"缺失部分"。）

## 非平凡事实（什么让 SM 成为*理论*）

1. **反常取消是自洽性条件，且粒子内容被它锁定**（Tong §5.1.1）。反常不过关的手性规范理论直接不自洽。SM 全部过关：
   - $SU(3)^3$：左 = 右 = 2（$Q_L$ 二重态按两个数）✓（eq. 5.6）
   - **Witten SU(2) 反常**：SU(2) 二重态数目须为*偶* —— $3$（$Q_L$ 算色）$+ 1$（$L_L$）= 4 ✓。"只有 $Q_L$ 理论无意义：必须同时有 $L_L$" —— 夸克与轻子被绑在一起。
   - $U(1)^3$：$-9/2 = -9/2$ ✓ (5.8)；$SU(2)\times U(1)$：$3\times\frac16 - \frac12 = 0$ ✓ (5.10)；$SU(3)\times U(1)$：$2\times\frac16 = \frac23 - \frac13$ ✓ (5.11)；引力 ✓ (5.12)。
   - 推论："夸克、电子与中微子**被数学自洽性需求统一**……去掉任何一个，精巧的取消都失败"（Tong §5.1.1）。表示内容固定后，无仅有的无（anomaly-free）超荷分配（除重标）即我们所处的这套 → 例如电荷量子化：质子电荷*被预言*为电子的反号。
2. **QCD：渐近自由 + 禁闭**（Tong §3, §5.2.2）。一圈 beta 函数 $b_0 = \frac{11}{3}N_c - \frac{2}{3}N_f - \frac{1}{6}N_s$（eq. 5.67）：$b_{strong} = 7 > 0$ → $\alpha_s$ 在 UV 减小（高能微扰论可用），IR 力增强 → 禁闭 + 手征对称破缺在 $\Lambda_{\rm QCD}$。**质子质量主要来自 $\Lambda_{\rm QCD}$，而非 Higgs**："Higgs 负责所有质量"的说法"……是个谎言"（Tong §5.2.3）。（同一 QCD 能标定轴子质量 → [[axion-fundamentals]]。）
3. **弱力弱是因为 $M_W$，不是 $g$**：$\alpha_W = g^2/4\pi \approx 1/30$，比 $\alpha$ 大约 5 倍！衰变率小是因为 $W/Z$ 重（Tong §5.2.2）。
4. **极大宇称破坏：** $SU(2)_L$ 只作用于左手场 → 带电弱流 V−A。
5. **SM *缺*什么**（它的边界 —— 当前研究的起点）：
   - **中微子质量**（最小 SM：无；真实世界：$m_\nu \neq 0$ —— seesaw / 5 维算符；Tong §7）。
   - **引力、暗物质、重子不对称**（电弱瞬子/球状子 (sphaleron) 破坏 $B+L$ —— 't Hooft & Witten 反常，Tong §4.1, §4.3）。
   - **强 CP 角 $\theta$** — 拉氏量幂计数允许、实验禁止；标准故事里由轴子解决：[[qcd-gtilde-total-derivative]] → [[axion-fundamentals]]。
   - **味**：为何三代、Yukawa 层级何在（Tong §6）。

## 速查表

$$G = SU(3)_c \times SU(2)_L \times U(1)_Y, \qquad Q = T_3 + \tfrac{Y}{2}$$
$$\langle H\rangle = \frac{1}{\sqrt2}(0, v)^T,\quad v \approx 246\ \mathrm{GeV} \qquad U(1)_Y\times SU(2) \to U(1)_{EM}$$
$$M_W = \frac{gv}{2}\approx 80.4,\quad M_Z = \frac{v}{2}\sqrt{g^2+g'^2}\approx 91.2,\quad m_h = \sqrt{2\lambda}\,v\approx 125\ \ \ \ [\mathrm{GeV}]$$
$$e = g\sin\theta_W = g'\cos\theta_W,\quad \sin^2\theta_W \approx 0.223,\quad \alpha \approx 1/137 \qquad m_f = \frac{y_f v}{\sqrt2}$$
$$\mathcal L_{SM} = \underbrace{-\tfrac14 B^2 - \tfrac12\mathrm{Tr}\,W^2 - \tfrac12\mathrm{Tr}\,G^2}_{规范} + \bar\psi i\gamma^\mu D_\mu \psi + |D H|^2 - V(H) - \left(y_u \bar Q_L \widetilde H u_R + y_d \bar Q_L H d_R + y_e \bar L_L H e_R + \mathrm{h.c.}\right)$$

## 易错点

> [!warning] 约定与经典混淆
> - **超荷：** 本笔记用教科书 $Q = T_3 + Y/2$（$Y_{Q_L} = +\tfrac13$、$Y_H = +1$）。**Tong 讲义用 $Q = T_3 + Y$**（其 eqs. 5.59–5.60），超荷取*一半*值：$Y_{Q_L} = +\tfrac16$、$Y_{u_R} = +\tfrac23$、$Y_H = +\tfrac12$，且 $D_\mu \supset -i g' Y B_\mu$。物理相同 —— 对比数值前先看你在读哪套约定。
> - **$v$ vs 174 GeV：** $v \approx 246$ GeV 是 VEV 参数；$v/\sqrt2 \approx 174$ GeV 是 $\langle H\rangle$ 里的值，也是部分书所称"Higgs 能标"。
> - **"Higgs 给了我们所有质量" —— 谎言**（Tong 原话）：只指基本粒子质量；质子/中子质量主要来自 $\Lambda_{\rm QCD}$。
> - **Weyl vs Dirac：** Tong 表是每代 15 个 Weyl 费米子（算色）；教科书课程列每代 4 个 Dirac + 1 个 Weyl。别"找丢了的场"。
> - **$\widetilde H$ vs $H^\dagger$：** $\widetilde H = i\sigma_2 H^*$ 按二重态变换（SU(2) 伪实性）；$u_R$ 的 Yukawa 用它。
> - **SM 耦合跑动但不在一圈精确统一**（Tong §5.2.2 展示 $\alpha_s$ 与 $\alpha_w$ 趋近）；精确统一需要超越 SM 的物理 —— 不要仅凭 SM 引用统一能标。
> - **$\theta$ vs $\bar\theta$**（强 CP）：见 [[qcd-gtilde-total-derivative]] —— 上方拉氏量故意隐去 $\theta G\tilde G$ 项，因为它是"写下所有项"游戏中唯一有微妙之处的一处。

## 开放问题

- 中微子质量机制 / $\nu_R$ 是否存在（Tong §7）—— 联系 5 维 Weinberg 算符。
- 味：三代与 Yukawa 层级的起源（Tong §6）；CKM 的 Wolfenstein 参数化。
- $v$ 的起源与大小（层级/自然性）；高能标下 Higgs 真空亚稳态（超出 Tong 范围 —— 核实）。
- 强 CP 问题：库内全覆盖 → [[qcd-gtilde-total-derivative]]、[[axion-fundamentals]]。

## 相关

- [[qcd-gtilde-total-derivative]] — QCD 场强 / $\theta$-项深入（姊妹笔记）
- [[axion-fundamentals]] — 本 SM 所容纳的强 CP 解
- [[axion-cosmology-intro]]
- [[cosmic birefringence]] — 下游应用（轴子-光子耦合）
- [[SM_david_tong]] — §0, §3, §5, §6, §7
