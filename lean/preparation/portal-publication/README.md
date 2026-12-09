# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bera–Sarbicki–Chruściński Conjecture 2, Eq. (13), on the gcd-three equator threshold

## Original statement

    Let \(\tau_{n,k}\colon M_n(\mathbb{C})\to M_n(\mathbb{C})\) be the positive map of Eqs. (3)–(5). Let \(H_v(X)=(vv^*)\circ X\) be the Hadamard multiplier with the rank-one projector \(vv^*\) in Eq. (6). Let \(\lambda_v^{\max}\) be the greatest nonnegative \(\lambda\) for which \(\tau_{n,k}-\lambda H_v\) is positive.
    
    For every \(1\le k<n\) with \(\gcd(n,k)=3\) and every \(\alpha,\beta\in\mathbb{C}\) with \(|\alpha|^2+|\beta|^2=1\) and \(|\alpha|=|\beta|\), let \(v=\alpha v_1+\beta v_2\), with the Fourier vectors \(v_1,v_2\) given by Eqs. (10)–(11). Does the following equality always hold?
    
    $$
    \lambda_v^{\max}=n-k+\frac{n-3}{n-\frac{2}{3}k}
    $$

## Source or original work

    A. Bera, G. Sarbicki and D. Chruściński, Optimizing positive maps in the matrix algebra M_n, arXiv:2309.09621v1 (18 September 2023), Conjecture 2 Eq. (13).

## Definitions and assumptions

    Here \(n\) and \(k\) are natural numbers with \(1\le k<n\) and \(\gcd(n,k)=3\). The maps use the cyclic shift and diagonal projection of Eqs. (3)–(5), the Hadamard product of Eq. (6), and the normalized Fourier vectors \(v_1\) and \(v_2\) of Eqs. (10)–(11). Positivity means preservation of positive semidefinite matrices. The parameter \(\lambda_v^{\max}\) is the greatest element of the set of nonnegative admissible parameters.

## Source attribution

Authors: Anindita Bera, Gniewomir Sarbicki, Dariusz Chruściński

Location: arXiv:2309.09621v1, Conjecture 2, Eq. (13), fixed paper text lines 126–153.

The original authors pose the formula as the equal-modulus branch of Conjecture 2. The fixed TrureTuring declaration at revision b253d330cf4d798996da941c53ba792e34f46e40 refutes the universal assertion with the exact n=6, k=3 witness in result.

Previous manuscript commit: `3ff746c4634c04f848bf82d6833ec758831efcf7`

## 中文题面

令 \(\tau_{n,k}\colon M_n(\mathbb{C})\to M_n(\mathbb{C})\) 为式 (3)–(5) 定义的正映射，令 \(H_v(X)=(vv^*)\circ X\) 为式 (6) 中以秩一投影 \(vv^*\) 作逐项乘积的 Hadamard 映射。令 \(\lambda_v^{\max}\) 为使 \(\tau_{n,k}-\lambda H_v\) 保持正性的最大非负参数 \(\lambda\)。

对所有满足 \(1\le k<n\) 与 \(\gcd(n,k)=3\) 的 \(n,k\)，以及所有满足 \(|\alpha|^2+|\beta|^2=1\) 与 \(|\alpha|=|\beta|\) 的复系数 \(\alpha,\beta\)，令 \(v=\alpha v_1+\beta v_2\)，其中 Fourier 向量 \(v_1,v_2\) 由式 (10)–(11) 给出。下式是否总成立？

$$
\lambda_v^{\max}=n-k+\frac{n-3}{n-\frac{2}{3}k}
$$

## 中文假设

其中 \(n\)、\(k\) 为满足 \(1\le k<n\) 和 \(\gcd(n,k)=3\) 的自然数。映射采用式 (3)–(5) 的循环移位与对角投影、式 (6) 的 Hadamard 乘积，以及式 (10)–(11) 的归一化 Fourier 向量 \(v_1\)、\(v_2\)。正性指保持半正定矩阵。参数 \(\lambda_v^{\max}\) 是非负可行参数集合中的最大元。
