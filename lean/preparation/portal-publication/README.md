# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Prochno–Strzelecki Conjecture on a Logarithm-Free Bound for Schatten Approximation Numbers

## Original statement

    Does there exist an absolute constant $c\in(0,1)$ such that for every pair of real exponents $1<p\le q<\infty$ there is a constant $C_{p,q}>0$ with the following property? For all positive integers $N,n$ with $1\le n\le N^2$ and
    $$
    (1-c)N^2\le n\le N^2-cN^{\alpha_{p,q}}+1,
    $$
    the identity embedding satisfies
    $$
    a_n(S_p^N\hookrightarrow S_q^N)
    \le C_{p,q}N^{\alpha_{p,q}/2-2}\sqrt{N^2-n+1}.
    $$
    Here $C_{p,q}$ may depend on $p,q$ and is uniform in $N,n$.

## Source or original work

    Joscha Prochno and Michał Strzelecki, Approximation, Gelfand, and Kolmogorov numbers of Schatten class embeddings, March 2021 preprint, arXiv version 1. Page 10, Section 1.3, Conjecture 1.2.

## Definitions and assumptions

    Let $S_r^N$ be the space of all real $N\times N$ matrices with the unnormalized Schatten norm
    $$
    \|A\|_{S_r}=\left(\sum_{j=1}^N \sigma_j(A)^r\right)^{1/r}
    \qquad (1<r<\infty),
    $$
    where $\sigma_j(A)$ are the singular values of $A$, including zeros. For the identity embedding,
    $$
    a_n(S_p^N\hookrightarrow S_q^N)=
    \inf_{\operatorname{rank}R<n}\ \sup_{\|A\|_{S_p}\le 1}\ \|A-R(A)\|_{S_q},
    $$
    where $R$ ranges over real linear maps from the matrix space to itself and its rank is the dimension of its range.
    
    Use $\alpha_{p,q}=\max\{3-2/p,1+2/q\}$ throughout the stated exponent range. Section 1.2 and Section 5.1 define this formula for $1\le p\le 2\le q\le\infty$. With the same formula on the full range stated in Conjecture 1.2, both $p>2$ and $q<2$ give $\alpha_{p,q}>2$. In either case the upper limit on $n$ gives $N^2-n+1\ge cN^{\alpha_{p,q}}$, hence $N^{\alpha_{p,q}/2-2}\sqrt{N^2-n+1}\ge\sqrt c$. The identity embedding has norm one, which gives the proposed bound on those two parts of the exponent range.
    
    The paper fixes $c$ to be the universal constant from Lemma 2.5 of Hinrichs, Prochno, and Vybíral, reference 24. The conjecture is equivalent for any fixed $c\in(0,1)$, by the small-index upper bound in Theorem B and monotonicity of $a_n$.
