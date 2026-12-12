# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Occil’s two convex Bernstein correction conjectures

## Original statement

    For $n\ge 1$, use the normalized Bernstein basis and sampling operator
    $$
    b_{n,j}(x)=\binom nj x^j(1-x)^{n-j},\qquad
    B_n f(x)=\sum_{j=0}^n f(j/n)b_{n,j}(x).
    $$
    Consider Occil’s following two universal claims. In each claim the corrected polynomials $g_n$, for $n=2^k$ and $k\ge 1$, are asserted to have a representation in Bernstein form of degree $n$, to satisfy $g_n(x)\le f(x)$ on $[0,1]$ and $g_n(x)\to f(x)$ at every $x\in[0,1]$, and to have increments with a nonnegative Bernstein coefficient vector at representation degree exactly $2n$. That last condition means
    $$
    g_{2n}(x)-g_n(x)=\sum_{j=0}^{2n} a_j b_{2n,j}(x),\qquad a_j\ge 0\quad(0\le j\le 2n),
    $$
    as a polynomial identity.
    
    1. **Maximum-error correction.** For every convex $f:[0,1]\to(0,1]$, the maxima in
       $$g_n=B_n f-\max_{\lambda\in[0,1]}|B_n f(\lambda)-f(\lambda)|$$
       exist at all the indicated scales and the corrected sequence has the stated properties.
    2. **Midpoint-error correction.** For every such $f$ symmetric about $1/2$, the sequence
       $$g_n=B_n f-|B_n f(1/2)-f(1/2)|$$
       has the stated properties.

## Source or original work

    Peter Occil, Open Questions on the Bernoulli Factory Problem, version dated December 9, 2026, “Other Questions,” the unnumbered quotation introduced by “On the statement.” The notation is defined before “Main Question.”

## Definitions and assumptions

    The function is real-valued with $0<f(x)\le 1$ for every $x\in[0,1]$. Convexity means
    $$
    f(tx+(1-t)y)\le t f(x)+(1-t)f(y)
    \qquad(x,y,t\in[0,1]).
    $$
    The midpoint claim also assumes $f(1-x)=f(x)$ on $[0,1]$. A maximum is an attained upper bound for the absolute error over the closed interval. The source assumes convexity on the closed interval. Occil describes convergence from below. The formalization interprets this as pointwise convergence with the corrected polynomials lying below the function. The increment requirement applies to each finite pair of successive scales.

## Source attribution

Authors: Peter Occil

Location: Open Questions on the Bernoulli Factory Problem, Other Questions, unnumbered quotation introduced by “On the statement” in the December 9, 2026 version

Peter Occil posed both claims and credits Jessica Taylor with the quadratic counterexample she communicated on November 3, 2026. Haobo Ma and Wenlin Zhang published a written refutation of the coefficient requirement in both branches and extended the counterexample to a family of symmetric strictly convex quadratics in their Mathesis preprint, version 2, November 29, 2026, Zenodo DOI 10.5281/zenodo.24663756, page 1, section 1, second paragraph and page 3, Example 3. The fixed Trureturing formalization separately refutes both coefficient conditions at the first dyadic doubling.

Previous manuscript commit: `aa56f3e6eb0b2b62ad1a9238ede061b369e1e58f`

## 中文题面

对 $n\ge 1$，采用归一化的 Bernstein 基及采样算子
$$
b_{n,j}(x)=\binom nj x^j(1-x)^{n-j},\qquad
B_n f(x)=\sum_{j=0}^n f(j/n)b_{n,j}(x).
$$
考察 Occil 的下列两个全称断言。每个断言都要求对 $n=2^k$、$k\ge 1$，修正后的多项式 $g_n$ 可表示为 $n$ 次 Bernstein 形式，在 $[0,1]$ 上满足 $g_n(x)\le f(x)$ 并在每一点 $x\in[0,1]$ 满足 $g_n(x)\to f(x)$，且相邻尺度之差在恰为 $2n$ 次的 Bernstein 表示中系数均非负。最后一项要求存在如下多项式恒等式
$$
g_{2n}(x)-g_n(x)=\sum_{j=0}^{2n} a_j b_{2n,j}(x),\qquad a_j\ge 0\quad(0\le j\le 2n).
$$

1. **最大误差修正。** 对每个凸函数 $f:[0,1]\to(0,1]$，下式中的最大值在所有指定尺度上都能取到，而且修正序列具有上述性质。
   $$g_n=B_n f-\max_{\lambda\in[0,1]}|B_n f(\lambda)-f(\lambda)|.$$
2. **中点误差修正。** 对每个还关于 $1/2$ 对称的这类函数 $f$，下列序列具有上述性质。
   $$g_n=B_n f-|B_n f(1/2)-f(1/2)|.$$

## 中文假设

函数取实值，且对每个 $x\in[0,1]$ 有 $0<f(x)\le 1$。凸性指
$$
f(tx+(1-t)y)\le t f(x)+(1-t)f(y)
\qquad(x,y,t\in[0,1]).
$$
中点断言还假设在 $[0,1]$ 上有 $f(1-x)=f(x)$。最大值指绝对误差在闭区间上能取到的上界。原文假定函数在闭区间上凸。Occil 的原文表述为从下方收敛。形式化将其解释为修正多项式在函数下方逐点收敛。增量条件在每对相邻的有限尺度上成立。
