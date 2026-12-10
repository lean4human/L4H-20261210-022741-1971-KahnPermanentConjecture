# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kahn's Permanent Conjecture (Anholcer et al., Conjecture 26)

## Original statement

    Does the following assertion hold for every field $F$, every nonnegative integer $n$, and every invertible matrix $A\in F^{n\times n}$?
    
    $$
    \operatorname{perrank}(AA)=n.
    $$
    
    Here $AA=[A\mid A]$ denotes the horizontal concatenation of two copies of $A$, an $n\times 2n$ matrix. For a matrix $B$, its permanent rank $\operatorname{perrank}(B)$ is the largest order of a square submatrix with nonzero permanent. Since $AA$ has exactly $n$ rows, the asserted equality is equivalent to the existence of an $n\times n$ submatrix of $AA$ obtained by choosing $n$ distinct columns and retaining all rows, whose permanent is nonzero.
    
    Anholcer et al. discuss this conjecture as a consequence of their Conjecture 4. The fixed TrureTuring declaration on Conjectures 4 and 28 gives a characteristic-three hypergraph counterexample. Its associated coefficient matrix has all three rows equal to $(1,1,-1)$ and is singular. This witness fails the invertibility hypothesis of Conjecture 26, whose universal matrix assertion remains unresolved by that declaration.

## Source or original work

    Marcin Anholcer, Bartłomiej Bosek, Grzegorz Gutowski, Michał Lasoń, Jakub Przybyło, Oriol Serra, Michał Tuczyński, Lluís Vena, and Mariusz Zając, “Alon–Tarsi for hypergraphs,” arXiv:2501.00157v2 (18 August 2026), Electronic Journal of Combinatorics 33(3), P3.74. §4 (Applications), Conjecture 26, printed and PDF p. 18.

## Definitions and assumptions

    The field $F$ is arbitrary, with no restriction on characteristic or cardinality. Invertibility of $A$ is equivalent to $\det A\ne 0$. For a square matrix $C=(c_{ij})_{i,j=1}^k$ its permanent is
    
    $$
    \operatorname{per}(C)=\sum_{\sigma\in S_k}\prod_{i=1}^k c_{i,\sigma(i)},
    $$
    
    where $S_k$ is the symmetric group on $k$ indices. For the $0\times 0$ matrix, use the convention $\operatorname{per}(\varnothing)=1$. The two copies of a column of $A$ in $AA$ have distinct column indices, so both may be selected.
