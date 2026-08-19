---
title: QCD 速览 — $G\tilde G$ 是全导数，以及为何重要
date: 2026-08-18
tags:
  - standard_model
  - qcd
  - axion
  - draft
source: "[[SM_david_tong]]"
prerequisites:
  - "[[axion-cosmology-intro]]"
status: draft
aliases:
  - QCD G对偶G 全导数
  - 强CP铺垫
  - QCD 中的 Chern-Simons 流
---

# QCD 速览 — $G\tilde G$ 是全导数，以及为何重要

> 英文版: [[qcd-gtilde-total-derivative]]

> **目标：** 补上 [[axion-fundamentals]] 默认你会的 QCD 背景 —— 胶子场强 $G^a_{\mu\nu}$ 及其对偶 $\tilde G^{a\mu\nu}$ 是什么、为何组成全导数算符、以及概念核心：**"全导数"为何被允许写进拉氏量、并且真的携带物理。**
> **来源：** [[SM_david_tong]] §3.4 *The Theta Term* (pp. 139–145) 与 §4.2.1 *The Theta Term Revisited* (pp. 161–163)。
> **已验证：** 下文恒等式 $G\tilde G = 2\,\partial_\mu K^\mu$ 用 sympy **精确**验证过（4D 全分量，结构常数保持符号 —— 在本笔记旁边用 `python3 check-gtilde-identity.py` 重跑）。

## 约定（先读这里）

- $\epsilon^{0123} = +1$；下文恒等式**不涉及度规**（它们是分量 $A^a_\mu$ 的代数陈述），所以你的 $(-,+,+,+)$ vs $(+,-,-,-)$ 习惯不影响结果。
- $[T^a, T^b] = i f^{abc} T^c$，$\mathrm{Tr}(T^a T^b) = \tfrac12 \delta^{ab}$，$f^{123} = 1$（Gell–Mann 基）。
- $D_\mu = \partial_\mu + i g_s A^a_\mu T^a$，$[D_\mu, D_\nu] = i g_s G_{\mu\nu}$（Peskin 约定）。若你的文献用 $D_\mu = \partial_\mu - i g_s A_\mu$，下文三次项变号 —— 物理不变。

## 核心思想

- QCD = $SU(3)_c$ 规范理论：8 个胶子 $A^a_\mu$（$a = 1,\dots,8$，伴随表示）+ 基础表示（色三重态）夸克。本主题下 SM 其余群 $SU(2)_L \times U(1)_Y$ 无关。
- $G^a_{\mu\nu}$ 是色联络的**曲率**（非阿贝尔场强）；$\tilde G$ 是其 Hodge 对偶；$G\tilde G$ 是强相互作用的 $\vec E \cdot \vec B$ 类比物。
- **$G^a_{\mu\nu}\tilde G^{a\mu\nu}$ 是全导数** $= 2\,\partial_\mu K^\mu$（Chern–Simons 流）。经典层面它不改变任何东西。
- **量子力学层面空间无穷远的边界拓扑非平凡：** $\pi_3(SU(3)) = \mathbb{Z}$。$\theta$-项以扇区权重 $e^{i\theta n}$ 存活 —— 这就是强 CP 故事的全部。
- $\theta G\tilde G$ 是 QCD 胶子扇区**唯一的 CP 破坏 4 维算符**（夸克质量相位吸进 $\bar\theta = \theta + \arg\det M_q$）→ 中子 EDM 限 $|\bar\theta| \lesssim 10^{-10}$ → **轴子**把 $\theta$ 变成场。（→ [[axion-fundamentals]]。）

## 最小 QCD 搭建

- 规范场 $A_\mu = A^a_\mu T^a$；协变导数 $D_\mu = \partial_\mu + i g_s A_\mu$ 作用于色。
- **场强**（联络的曲率 —— 两个协变导数的对易子）：
$$G_{\mu\nu} \equiv -\frac{i}{g_s}[D_\mu, D_\nu]\ \Rightarrow\ \boxed{\;G^a_{\mu\nu} = \partial_\mu A^a_\nu - \partial_\nu A^a_\mu - g_s f^{abc} A^b_\mu A^c_\nu\;}$$
  最后一项是**非阿贝尔**部分：胶子带色且自相互作用（产生 3/4-胶子顶点 —— 强相互作用与 QED 根本不同的原因）。
- Yang–Mills 拉氏量 $\mathcal L_{YM} = -\tfrac14 G^a_{\mu\nu}G^{a\mu\nu}$；夸克加 $\bar q(i\gamma^\mu D_\mu - m)q$。
- 阿贝尔极限检验：$f^{abc} = 0$ 时退化为通常的 $F_{\mu\nu} = \partial_\mu A_\nu - \partial_\nu A_\mu$。

## 对偶与 $G\tilde G$

$$\tilde G^{a\mu\nu} \equiv \frac12\,\epsilon^{\mu\nu\rho\sigma} G^a_{\rho\sigma} \qquad\Rightarrow\qquad G^a_{\mu\nu}\tilde G^{a\mu\nu} = \frac12\,\epsilon^{\mu\nu\rho\sigma} G^a_{\mu\nu} G^a_{\rho\sigma}$$

性质（每一条都有用）：

| 性质 | 为何重要 |
|---|---|
| 规范不变（由 $G$ 构成） | 规范理论中允许的项 |
| 质量维 4 | "边际 (marginal)" —— 幂计数允许，像耦合常数一样跑动 |
| CP 奇：$G\tilde G \sim \vec E\cdot\vec B$（Tong eq. 3.106）；$\vec E$ 为 P 奇、$\vec B$ 为 P 偶 | **唯一** CP 破坏的 4 维胶子算符（$G^2$ 是其 CP 偶兄弟） |
| 全导数（下文） | 经典不可见 —— 一切微妙之处之源 |

## 全导数恒等式（已精确验证）

$$\boxed{\;G^a_{\mu\nu}\tilde G^{a\mu\nu} \;=\; 2\,\partial_\mu K^\mu, \qquad K^\mu = \epsilon^{\mu\nu\rho\sigma}\!\left(A^a_\nu\,\partial_\rho A^a_\sigma \;-\; \frac{g_s}{3}\,f^{abc}\,A^a_\nu A^b_\rho A^c_\sigma\right)\;}$$

$K^\mu$ 是 **Chern–Simons 流**。注意两点：

1. **$K^\mu$ 不具规范不变性**（只有 $G\tilde G$ 是）。规范变换下 $K^\mu \to K^\mu + \partial_\mu(\cdots)$，*大*规范变换下 $\int d^3x\,K^0$ 跳跃整数倍。这不是缺陷 —— 正是它让 $\theta$ 成为物理量（下文）。
2. **非平凡部分是 4-胶子项：** $\tfrac12\epsilon\,GG$ 的四次项含 $\epsilon^{\mu\nu\rho\sigma} f^{abc}f^{ade} A^b_\mu A^c_\nu A^d_\rho A^e_\sigma$，它**恒等于零** —— $\epsilon$ 对四个场做反对称化，而 $f^{abc}f^{ade}$（在 $(b,c)$ 与 $(d,e)$ 上反对称）用了 **Jacobi 恒等式**后没有任何完全反对称部分。sympy 检查确认 `A^4 sector == 0` 精确成立。若你的手算展开剩下了 4-胶子余项，代数错就在这里。

### 推导梗概（代数是指标追逐；策略很短）

写 $G^a_{\mu\nu} = X^a_{\mu\nu} - c^a_{\mu\nu}$，其中 $X = \partial A - \partial A$、$c = g_s f^{abc} A^b A^c$，展开 $Q \equiv \tfrac12\epsilon^{\mu\nu\rho\sigma}G^a_{\mu\nu}G^a_{\rho\sigma}$：

- **双线性：** $\tfrac12\epsilon\,XX' = 2\,\epsilon^{\mu\nu\rho\sigma}\,\partial_\mu A^a_\nu\,\partial_\rho A^a_\sigma$（$XX'$ 的四个子项由 $\epsilon$ 反对称性相等）。
- **交叉项：** $-\,2\,g_s\,\epsilon^{\mu\nu\rho\sigma}\,\partial_\mu A^a_\nu\, f^{abc} A^b_\rho A^c_\sigma$。
- **四次项：** $= 0$（Jacobi + $\epsilon$ 反对称，见上）。

再对 $K^\mu$ 求导：$\partial_\mu K^\mu = \epsilon^{\mu\nu\rho\sigma}\big[(\partial_\mu A^a_\nu)(\partial_\rho A^a_\sigma) - \tfrac{g_s}{3}f^{abc}\big((\partial_\mu A^a_\nu)A^b_\rho A^c_\sigma + A^a_\nu(\partial_\mu A^b_\rho)A^c_\sigma + A^a_\nu A^b_\rho(\partial_\mu A^c_\sigma)\big)\big]$ ——

- 会出现的二阶导项 $A^a_\nu\,\partial_\mu\partial_\rho A^a_\sigma$ **为零**：$\epsilon$ 在 $(\mu,\rho)$ 反对称，$\partial\partial$ 对称；
- 三个三次项中的每一个都等于第一个（对槽位 $(\nu,\rho,\sigma)$ 的循环置换是三个槽的*偶*置换，$\epsilon$ 不变），故三次部分为 $-g_s\,\epsilon^{\mu\nu\rho\sigma}\partial_\mu A^a_\nu f^{abc}A^b_\rho A^c_\sigma$。

$\partial_\mu K^\mu$ 的每块恰好是 $Q$ 对应块的**一半** $\Rightarrow$ $Q = 2\,\partial_\mu K^\mu$。（Tong 用矩阵形式写同一陈述，其 eq. 3.109：$S_\theta = \frac{\theta g^2}{8\pi^2}\int d^4x\,\partial_\mu K^\mu$，$K^\mu = \epsilon^{\mu\nu\rho\sigma}\mathrm{Tr}\!\left(A_\nu\partial_\rho A_\sigma - \tfrac{2i}{3}A_\nu A_\rho A_\sigma\right)$ —— 内容相同；系数不同源于 $\mathrm{Tr}(T^A T^B) = \tfrac12\delta^{AB}$ 归一（其 eq. 3.4）。⚠ 别把两套系数混用。）

## 为什么全导数"被允许" —— 核心

**第 1 层 —— 经典：允许 = 不可见。**
$\mathcal L \to \mathcal L + \partial_\mu J^\mu$ 只把作用量改一个边界积分 $\oint_{\partial M} d\Sigma_\mu J^\mu$；边界处场固定（或衰减）时 $\delta S_\theta = 0$，运动方程不变。所以经典上 $\theta$-项不可观测，人们就想扔掉它。（对配置空间平凡的普通场，这是*故事结尾* —— 全导数确实无关。规范理论是例外，原因在下一层。）

**第 2 层 —— 量子：空间无穷远边界拓扑非平凡。**
路径积分对所有*规范场*求和，不只是 $A=0$ 附近的小涨落。有限作用量的欧氏构型在空间无穷远必须趋于**纯规范**（Tong eq. 3.110）：
$$A_\mu \xrightarrow{x\to\infty} \frac{i}{g_s}\,\Omega\,\partial_\mu\Omega^{-1}, \qquad \Omega(x): S^3_\infty \to SU(3)$$
映射 $S^3 \to SU(3)$ 由同伦群 $\pi_3(SU(3)) = \mathbb{Z}$ 分类（Tong eq. 3.112；直觉：$SU(2) \cong S^3$，一个 3-球绕进另一个 3-球的缠绕数不能连续解开）。于是规范构型落入按整数 $n$（缠绕数，Tong eq. 3.113）标记的**互不连通拓扑扇区**。

对这样的构型，边界项*不*为零：
$$S_\theta = \frac{\theta g_s^2}{16\pi^2}\left[\int_{S^3} d^3x\, K^0\right]_{t_i}^{t_f} = \theta\, n, \qquad n \in \mathbb Z \quad\text{(Tong eq. 3.114)}$$
路径积分拾到权重 $e^{iS_\theta} = e^{i\theta n}$ —— **$\theta$ 给不同拓扑扇区配不同相位**，原则上所有观测量都依赖它。$\theta$ 周期为 $2\pi$，$\theta \in [0, 2\pi)$（Tong eq. 3.115）—— 一个真正的*角*。

一句话：*全导数"被允许"，是因为边界项是对规范场配置空间拓扑的探针* —— $\int K^0$ 只能整数跳跃这一事实，正是 $\theta$ 成为物理参数而非规范假象的原因。

**第 3 层 —— 物理后果。**

- **强扇区的 CP 破坏。** $G\tilde G \sim \vec E\cdot\vec B$ 为 P 奇（故 CP 奇）：$\bar\theta \neq 0$ 时中子有电偶极矩。实验：$d_n < 10^{-26}$ e·cm（Tong eq. 3.108）$\Rightarrow |\bar\theta| \lesssim 10^{-10}$（Tong eq. 3.105）。⚠ Tong 的 $10^{-26}$ 是 2020 年前的；当前限为 ACME 2020，$|d_n| < 1.8\times 10^{-26}$ e·cm —— 引用前核实。**这就是强 CP 问题：$\bar\theta$ 是自由的无量纲参数，没有对称性迫使它小。**
- **为何此算符是唯一的此类项。** 4 维规范不变胶子算符恰有两个：$G^2$（CP 偶）与 $G\tilde G$（CP 奇）。夸克质量相位*不*独立：轴反常在手征旋转下移动 $\theta$，$U(1)_A:\ \theta \to \theta + 2N_f\alpha$（Tong eq. 4.43），故物理量是不变量组合
$$\bar\theta = \theta + \arg\det M_q$$
（Tong §4.2.1, eqs. 4.45–4.46）。"设 $\theta = 0$"是约定；"$\bar\theta \approx 0$"是物理。（走不通的出口：若 $m_u = 0$，$\theta$ 可被旋掉 —— 但 $m_u \neq 0$。）
- **瞬子**（弱耦合鞍点，Tong §3.4.2）：欧氏作用量配方得
$$S_{YM} = \frac{1}{4g_s^2}\!\int d^4x\,\mathrm{Tr}(F_{\mu\nu} \mp \tilde F_{\mu\nu})^2 \;\mp\; \frac{1}{2g_s^2}\!\int d^4x\,\mathrm{Tr}\,F\tilde F \;\ge\; \frac{8\pi^2}{g_s^2}|n| \quad\text{(Tong 3.118)}$$
  由自对偶构型 $F_{\mu\nu} = \pm\tilde F_{\mu\nu}$（Tong 3.119）取等 —— 即**瞬子**，局域的拓扑荷团。其对任何观测量的贡献带因子
$$e^{-S_{\rm inst}} = e^{-8\pi^2|n|/g_s^2}\,e^{i\theta n} \quad\text{(Tong 3.120)}$$
  注意 $e^{-8\pi^2/g_s^2}$ 在 $g_s^2$ 的 Taylor 展开下处处为零：观测量的所有 $\theta$ 依赖对*任意*阶微扰论不可见。("非微扰" = 围绕*真空*的非微扰；微扰论本身是围绕瞬子做的。)
- **通向轴子的桥。** Peccei–Quinn 机制把 $\theta$ 提升为场：PQ Goldstone 玻色子 $a$（衰变常数 $f_a$）按
$$\mathcal L \supset \frac{g_s^2}{32\pi^2}\,\frac{a}{f_a}\,G^a_{\mu\nu}\tilde G^{a\mu\nu} \qquad\Longleftrightarrow\qquad \bar\theta_{\rm eff}(a) = \theta + \arg\det M_q + \frac{a}{f_a}$$
  耦合 —— 即轴子耦合到**拓扑荷密度**：同一个全导数算符，现在动力学化了。瞬子生成势，极小值在 $\bar\theta_{\rm eff} = 0$，于是 $a$ 动力学地弛豫掉强 CP 问题。全部细节在 [[axion-fundamentals]]；本笔记是它默认缺的那块 QCD。

## 主要公式（速查）

$$G^a_{\mu\nu} = \partial_\mu A^a_\nu - \partial_\nu A^a_\mu - g_s f^{abc}A^b_\mu A^c_\nu$$
$$\tilde G^{a\mu\nu} = \tfrac12\epsilon^{\mu\nu\rho\sigma}G^a_{\rho\sigma}, \qquad G^a_{\mu\nu}\tilde G^{a\mu\nu} = \tfrac12\epsilon^{\mu\nu\rho\sigma}G^a_{\mu\nu}G^a_{\rho\sigma} \sim \vec E\cdot\vec B \ \ (\text{CP 奇})$$
$$G^a_{\mu\nu}\tilde G^{a\mu\nu} = 2\,\partial_\mu K^\mu, \qquad K^\mu = \epsilon^{\mu\nu\rho\sigma}\!\left(A^a_\nu\partial_\rho A^a_\sigma - \frac{g_s}{3}f^{abc}A^a_\nu A^b_\rho A^c_\sigma\right)$$
$$\mathcal L_\theta = -\frac{g_s^2}{32\pi^2}\,\bar\theta\, G^a_{\mu\nu}\tilde G^{a\mu\nu}, \qquad \bar\theta = \theta + \arg\det M_q$$
$$n \equiv \frac{g_s^2}{32\pi^2}\int d^4x\, G^a_{\mu\nu}\tilde G^{a\mu\nu} \in \mathbb Z \quad(\pi_3(SU(3)) = \mathbb Z), \qquad S_\theta = \theta n,\qquad e^{-S_{\rm inst}} = e^{-8\pi^2|n|/g_s^2}e^{i\theta n}$$

## 易错点

> [!warning] 约定丛林 —— 先定系数再"找"矛盾
> - **$32\pi^2$ vs $16\pi^2$ vs $8\pi^2$：** 分量 $G^a G^a$ 配 $\tfrac12\delta^{ab}$ 迹给 $32\pi^2$（本笔记、[[axion-fundamentals]]）；Tong 的矩阵形式 $\mathrm{Tr}\,GG^\star$ 在 (3.104) 给 $16\pi^2$、$K$-形式 (3.109) 给 $8\pi^2$。物理相同。
> - $G\tilde G = 2\partial_\mu K^\mu$ 中**因子 2** 来自对偶里的 $\tfrac12$。部分文献把因子吸进 $K$ 的定义，或定义 $\tilde G = \epsilon G$（无 $\tfrac12$）—— 一切都平移。
> - $G$ 与 $K$ 中**三次项符号**：由你的 $D_\mu = \partial_\mu \pm i g_s A_\mu$ 约定定。对比符号前先用一个恒等式（如阿贝尔极限或 3-胶子顶点）对照你的文献。
> - **稳健、约定无关的事实：** $n \in \mathbb Z$、$\bar\theta = \theta + \arg\det M_q$、扇区权重 $e^{i\theta n}$。
> - $K^\mu$ **不**具规范不变性 —— 永远别称它"那个"不变流；$\int d^3x K^0$ 的规范变化*就是*物理。
> - **别因是全导数就扔掉 $\theta$-项** —— 那正是强 CP 问题建立在其上的错误（经典不可见、量子决定性）。
> - **度规：** 此处恒等式不用度规；若文献带升降标的 $G$ 写出，检查其 $\epsilon_{0123}$ 约定 —— *内容*（全导数、整数 $n$）不变。
> - 瞬子因子 $e^{-8\pi^2/g^2}$：不是 $g^2$ 的幂级数；任何微扰图都产生不了它。

## 开放问题

- 手推 Tong 的缠绕数公式 (3.113) —— 好练习：把 $SU(2)$ 嵌入 $SU(3)$，取显式 $\Omega(x) = \exp(i f(r)\,\hat x\cdot\vec\tau)$ 型映射，积分 $\frac{1}{24\pi^2}\int_{S^3_\infty} \mathrm{Tr}(\Omega^{-1}d\Omega)^3$。
- 精确的 $d_n \to \bar\theta$ 换算用格点 QCD 数（单位 $\theta$ 的 nEDM）；核实当前值。
- Tong §6.4.3：强 CP 问题*与味纠缠*（去掉 CKM 相位后 $\bar\theta\approx 0$）—— PQ 解法如何精确容纳三代（见 [[axion-fundamentals]]，KSVZ/DFSZ）。
- 拓扑易感度 $\chi_{\rm top}$ 的格点值（→ 轴子质量）。

## 相关

- [[standard-model-refresher]] — 本 QCD 角落所在的更大 SM（规范群、内容、EWSB）
- [[axion-fundamentals]] — 本笔记所支撑的强 CP + Peccei–Quinn 笔记
- [[axion-cosmology-intro]]
- [[cosmic birefringence]] — 下游：轴子-光子耦合 $a\,F\tilde F$
- [[SM_david_tong]] — §3.4（theta 项）、§4.2.1（反常视角）、§6.4.3（强 CP + 味）
