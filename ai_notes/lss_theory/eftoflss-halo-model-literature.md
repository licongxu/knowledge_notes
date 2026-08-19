---
title: EFTofLSS 与 halo model — 关系与文献地图（中文 quick note）
date: 2026-08-19
tags:
  - lss
  - eft
  - halo_model
  - tSZ
  - ai4science
  - draft
source: "arXiv API 检索 2026-08-19（标题/摘要/作者/短语共现共 9 轮查询；Semantic Scholar 被限流未用）"
prerequisites:
  - "[[EFT of large-scale structure]]"
status: draft
aliases:
  - EFTofLSS halo model 文献
  - EFT LSS 与 halo model
---

# EFTofLSS 与 halo model — 关系与文献地图

> **一句话结论：** 没有单篇论文把两者"统一成一个理论"；共识是**分层兼容** —— halo model 的 **two-halo 项用 EFT 严格计算**，**one-halo 项 = 非微扰 UV 物理**（EFT Wilson 系数的来源）。两条描述在**大尺度端严格相等**，在强非线性端由 one-halo 接棒。

## 核心比较

| | EFTofLSS | Halo model |
|---|---|---|
| 基本对象 | 光滑场（软位移/密度） | 离散 halo + 弥散组分 |
| 小尺度物理 | 积掉 → 局域 counterterm（有效声速/压强） | 显式保留：one-halo 项 |
| 展开 | $k^2/k_{\rm NL}^2$，误差可控 | 无展开参数，two+one-halo 截断 |
| 可靠区间 | 准线性 $k\lesssim k_{\rm NL}$ | 大尺度 + 强非线性；中间过渡区插值差 |
| 需要 halo | 否 | 是 |

## 文献地图（按方向，全部已核实 arXiv 摘要，2026-08-19）

### 1. 用 EFT 重构 halo model（最接近"统一"）

| 文献                                                                                         | 要点                                                                                               |
| ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ |
| **arXiv:1511.02231** Schmidt (2015) *Towards a self-consistent halo model*                 | 自洽 halo model (EHM)：PT/EFT 与 halo model 原则上可大尺度任意阶 matching —— 最早的 EFT 化纲领                       |
| **arXiv:2004.09515** Philcox–Spergel–Villaescusa-Navarro (2020) *The Effective Halo Model* | EFT 算 two-halo 项 → 全模型仅 2 个拟合参数（$R$ + 有效声速）；$k=0.02$–$1\,h/{\rm Mpc}$ 精度 1%；联合功率谱 + 团簇计数 + 一阶协方差 |
| **arXiv:2607.09571** *CHEFT* (2026)                                                        | 混合：HEFT 算符展开，模板从**去掉 one-halo 项**的模拟测得                                                           |

### 2. Halo model 作为 EFT 参数生成器（one-halo = Wilson 系数）

| 文献 | 要点 |
|---|---|
| **arXiv:2503.07270** Ivanov (2025) | 从 halo model + HOD **解析导出 EFT 参数**（bias、counterterm）；**随机 (stochastic) 参数 halo model 给不出** —— 两者不等价的核心证据 |
| **arXiv:2404.07312** Velocileptors/DESI (2024) | 实用：halo model 给 EFT 拟合的 counterterm/随机参数物理先验 |
| **arXiv:2112.00012** Kokron et al. (2022) | HEFT + HOD 模拟："两个曾分离框架的新联系" |
| **arXiv:2505.03626** Sullivan et al. (2025) | 高 $z$ 星系 field-level EFT bias ≈ halo model + HOD 预言 |

### 3. 用 EFT 原理（软极限/一致性关系/响应函数）检验 halo model

| 文献 | 结论 |
|---|---|
| **arXiv:1311.5524** Kehagias–Perrier–Riotto (2013) | equal-time consistency relations（软极限定理）→ halo model 的约束 |
| **arXiv:1707.01835** Munshi (2017) | 最简单形式的 halo model **不满足软极限一致性关系** —— EHM 重构的动机之一 |
| **arXiv:2012.04637** Voivodic–Barreira (2020) | HOD 响应函数：$b_\mathcal O^g$ = 加权的 $b_\mathcal O^h + R_\mathcal O^g$（halo model 内的 EFT 式响应） |
| **arXiv:1709.02473** Chan et al. (2018) | supersample covariance 用 halo model 响应函数，与模拟一致 |
| **arXiv:1706.08738** Ginzburg–Desjacques–Chan (2017) | 重正化 shot noise ↔ bias 展开，halo model 映射进 EFT |

### 4. 历史先驱（EFT 语言之前 halo model 就自带 counterterm 结构）

- **arXiv:1009.0597, 1102.0641** Valageas & Nishimichi (2010/11)：PT + halo model；one-halo 项本身含 counterterm（低 $k$ 的 $k^2$ 尾，否则破坏 BAO 尺度）—— "counterterm halo model" 先声。
- **astro-ph/0509418** Crocce & Scoccimarro (2005, RPT)："重正化微扰论与 halo model 惊人地相似"（RG 一系源头）。

### 5. 正面比较（谁在哪个区间好）

- **arXiv:1510.04075, 1511.02022** Lazanu–Giannantonio–Schmittfull–Shellard (2015/16) + **1709.09425** (2017)：同一阶下 **EFT 延伸到非线性最远**；halo model two-halo 项中间尺度**功率不足**（$z>0$ 更明显）。
- **arXiv:2212.08699** McCarthy–Zhai–Wang (2022)：Roman Hα 星系，halo model 唯象模型 ≈ EFT 模型。

## 文献说的"统一"图景（synthesis）

1. **大尺度端严格相等**：halo bias = 领头 IR 响应，可任意阶 matching（方向 1）。
2. **one-halo 项 = 非微扰 UV 物理 = EFT Wilson 系数的非微扰输入**：确定性部分 halo model 可解析给出；**随机部分不可** —— EFT 必须额外加随机 counterterm（方向 2；不等价的硬证据）。
3. **软极限/一致性关系是判据**：朴素 halo model 不过关（方向 3）。
4. **2024–2026 趋势**：DESI/Euclid/Roman 时代标准做法 = 分工 —— EFT 管 IR 系统误差，halo model 管非微扰物理 + 生成 EFT 参数先验。

## 阅读路线

1511.02231 → 2004.09515 → 2503.07270（主链）；软极限判据 1311.5524 / 1707.01835（附录）。

## 针对 Licong Xu 的个性化 refine（基于发表记录，2026-08-19 检索）

### 发表记录（arXiv 作者检索 "Xu, Licong" 核实）

| 类别 | 文献 | 核心内容 |
|---|---|---|
| tSZ/CMB | arXiv:2606.14622 (PRD 2026; Zubeldia, Alvey, Bolliet, Challinor) | tSZ 功率谱**非高斯似然**（质量函数非高斯性）+ **SBI**（模拟基推理）宇宙学约束 |
| AI4Science | arXiv:2605.14791 (2026) | Beyond AI as Assistants：宇宙学中的自主发现 |
| AI4Science | arXiv:2604.09621 (2026) | Agent-driven 天体物理研究 |
| AI4Science | arXiv:2510.26887 (2025) | Denario 项目（深知识 AI 代理；Villaescusa-Navarro, Bolliet, Spergel 等） |
| AI4Science | arXiv:2507.07257, 2507.07155 (2025) | 语言代理开源 planning & control 系统；RAG 代理评估（自主发现，天文） |

（另有 2024–25 生物医药/制药 LLM 系列 2404.18255 / 2406.18045 / 2504.12341 —— 早期另一方向。）

### 能力画像 → 生态位

- **tSZ 是 halo model 的腹地**：tSZ 功率谱由 one-halo 项主导（质量函数 + 重子分数），现有标准处理恰是 "halo model (1-halo) + SPT (2-halo)" 的朴素组合 —— 即 1510.04075 指出的中间尺度功率亏空来源。你的非高斯似然 + SBI 方法学正落在 tSZ 的 EFT 化上。
- **SBI + 非高斯似然** = EFT/DESI 社区正迁移去的推断方式（2510.24878 的 DES 3×2pt EFT 分析仍用 Gaussian 似然）。
- **LLM 代理** = LSS 理论圈几乎无人具备的能力。

### Refine 后的 3 年 idea（2026–2029）

| #               | idea                                 | 内容                                                                                                                                                                     | 为什么是现在                                                                                         |
| --------------- | ------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------- |
| **A1**（旗舰）      | **EFT 化的 tSZ 功率谱**                   | 2-halo 用 EFT（含 counterterm）；1-halo 用 halo model（非高斯质量函数 —— 复用 2606.14622 方法学）+ 重子分数/feedback 写成 EFT 反项（2010.02929 recipe）；SBI 框架；目标：Planck/ACT/SPT 现有数据 + Roman tSZ 预报 | "EFT tSZ power spectrum" 是空白（EHM 2004.09515 做了 P(k)+团簇计数联合但没做 tSZ）；你的 tSZ+SBI 组合是这个 idea 的独占配置 |
| **A2**          | **tSZ 团簇计数 × P(k) × EHM 联合分析**       | EHM 联合似然（2004.09515）扩到 tSZ 团簇目录（Planck/ACT/Roman）：非高斯似然 + 质量函数；Roman 时代 1% 级团簇约束                                                                                       | Roman tSZ 巡天数据 ~2030s —— 3 年窗口正好做框架 + 现有数据验证                                                   |
| **B1**（差异化）     | **Agent 驱动的 EFT/halo model 前向建模流水线** | LLM 代理自动化：参数采样 → EHM/HEFT 评估 → SBI → 宇宙学推断（Denario/2605.14791 线落到具体 LSS 问题）；副产品：可复现 EFT 拟合工具                                                                           | 2026 是 AI-scientist 元年；LSS 理论圈几乎没人做；你的 AI4Science 论文线 + tSZ SBI 经验 = 唯一可行组合                    |
| **B2**          | **SBI 化的 EFT 参数推断**                  | 你的非高斯似然 + SBI 应用于 DESI 3×2pt EFT（2510.24878 用 Gaussian 似然）与 tSZ；量化 Gaussian 近似在 EFT 参数（含随机项）上的偏差                                                                       | 与 A1 共享方法学；DESI DR 时代直接相关                                                                      |
| **C**（快速成果，保留）  | 软极限/一致性关系作为 halo model 先验            | 同上（1311.5524 / 1707.01835 线）；可用 B1 代理流水线自动化                                                                                                                            | 12 个月可出，立声誉                                                                                    |
| **D**（长期差异化，降级） | 轴子/ALP DM 的 EFT + halo model         | 保留（接库内轴子线）；tSZ 线稳定后再上                                                                                                                                                  | fuzzy/mixed-DM EFT（2305.20075, 2507.08792）刚起步                                                  |

**3 年路线**：Y1 (2026–27)：C（快）+ A1 v1（EFT 2-halo + 重子反项）；Y2 (2027–28)：A1 完整（SBI + Roman 预报）+ B1 + A2 框架；Y3 (2028–29)：Roman/ACT 数据 + B2 + D 视情况。

⚠ 发表记录检索仅覆盖 arXiv 作者字段 "Xu, Licong"；早期合作/挂名论文可能有遗漏。

## 注意

- EFTofLSS 综述（已核实）：**arXiv:2212.08488** Ivanov (2022)。⚠ 旧记录中 "Caprini & Erdem 2019, arXiv:1903.08176" 是**错误引用**（1903.08176 实为 NV-diamond 磁力计论文）。
- 检索仅覆盖 arXiv（Semantic Scholar 限流）；期刊版/会议报告可能有遗漏。

## Related

- [[EFT of large-scale structure]] — EFTofLSS 本体
- [[axion-cosmology-intro]] — 库内 cosmology 入口
