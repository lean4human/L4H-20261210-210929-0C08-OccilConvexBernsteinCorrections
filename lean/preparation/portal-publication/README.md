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
    Show that each of Occil’s two universal claims is false. In each claim the corrected polynomials $g_n$, for $n=2^k$ and $k\ge 1$, are asserted to have a representation in Bernstein form of degree $n$, to satisfy $g_n(x)\le f(x)$ on $[0,1]$ and $g_n(x)\to f(x)$ at every $x\in[0,1]$, and to have increments with a nonnegative Bernstein coefficient vector at representation degree exactly $2n$. That last condition means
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
    The midpoint claim also assumes $f(1-x)=f(x)$ on $[0,1]$. A maximum is an attained upper bound for the absolute error over the closed interval. The source assumes convexity on the closed interval. The target uses pointwise convergence from below, and the increment requirement applies before any limit is taken.
