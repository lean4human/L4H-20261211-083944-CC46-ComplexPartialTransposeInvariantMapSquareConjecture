# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The complex IPT-squared conjecture

## Original statement

    For every positive integer $n$ and every complex-linear IPT map $\Phi\colon M_n(\mathbb{C})\to M_n(\mathbb{C})$, prove that $\Phi\circ\Phi$ is entanglement breaking over $\mathbb{C}$. Explicitly, for every positive integer $r$ and every positive semidefinite matrix $P\in M_n(\mathbb{C})\otimes M_r(\mathbb{C})$, the matrix
    $$
    ((\Phi\circ\Phi)\otimes \operatorname{id}_r)(P)
    $$
    is separable over $\mathbb{C}$.

## Source or original work

    Giulio Chiribella, Kenneth R. Davidson, Vern I. Paulsen, Mizanur Rahaman, Positive Maps and Entanglement in Real Hilbert Spaces. Section Nine, subsection Two, page twenty-four, Conjecture Nine dot Seven, complex-field version.

## Definitions and assumptions

    Write $M_s(\mathbb{C})$ for the algebra of complex $s$-by-$s$ matrices and $\operatorname{id}_s$ for its identity map. A complex-linear map $\Phi\colon M_n(\mathbb{C})\to M_n(\mathbb{C})$ is completely positive if $\Phi\otimes\operatorname{id}_s$ sends every positive semidefinite matrix to a positive semidefinite matrix for every positive integer $s$.
    
    Let $E_{ij}$ denote the standard matrix units and let $\tau_n$ denote ordinary matrix transpose on $M_n(\mathbb{C})$. The Choi matrix of $\Phi$ is
    $$
    C_\Phi=\sum_{i,j=1}^{n}E_{ij}\otimes\Phi(E_{ij}).
    $$
    The map $\Phi$ is IPT if it is completely positive and invariant under partial transpose on the first factor of its Choi matrix, that is,
    $$
    (\tau_n\otimes\operatorname{id}_n)(C_\Phi)=C_\Phi.
    $$
    
    A matrix $Q\in M_n(\mathbb{C})\otimes M_r(\mathbb{C})$ is separable over $\mathbb{C}$ if it is a finite sum $Q=\sum_{j=1}^{k}A_j\otimes B_j$ with positive semidefinite factors $A_j\in M_n(\mathbb{C})$ and $B_j\in M_r(\mathbb{C})$ for every $j$. The conjecture imposes no unitality, trace-preservation, or trace-normalization conditions.

## Source attribution

Authors: Giulio Chiribella, Kenneth R. Davidson, Vern I. Paulsen, Mizanur Rahaman

Location: Positive Maps and Entanglement in Real Hilbert Spaces, Section Nine, subsection Two, page twenty-four, Conjecture Nine dot Seven, complex-field version. 《实希尔伯特空间中的正映射与纠缠》，第九节第二小节，第二十四页，猜想九点七的复数域版本。

Chiribella, Davidson, Paulsen and Rahaman formulated the complex and real versions of this conjecture. The paper traces the entanglement-breaking notion to Horodecki, Shor and Ruskai. Chiribella、Davidson、Paulsen 和 Rahaman 并列提出本猜想的复数域与实数域版本。原论文将破坏纠缠映射的概念归功于 Horodecki、Shor 和 Ruskai。

Previous manuscript commit: `77bde289c73089c52cc36774f5370b8eeef76bf3`

## 中文题面

证明：对每个正整数 $n$ 及每个复线性 IPT 映射 $\Phi\colon M_n(\mathbb{C})\to M_n(\mathbb{C})$，复合 $\Phi\circ\Phi$ 在复数域上破坏纠缠。具体而言，对每个正整数 $r$ 和每个半正定矩阵 $P\in M_n(\mathbb{C})\otimes M_r(\mathbb{C})$，矩阵
$$
((\Phi\circ\Phi)\otimes\operatorname{id}_r)(P)
$$
在复数域上可分。
