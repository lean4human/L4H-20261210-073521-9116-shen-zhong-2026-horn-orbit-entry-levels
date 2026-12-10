# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Every positive Parrilo entry level on the unshifted Horn orbit

## Original statement

    Does every positive integer occur as the first Parrilo level of a positive diagonal scaling of the Horn matrix? That is, for every integer $r\ge 1$, does there exist a positive diagonal matrix $D$ such that
    $$DHD\in K_5^{(r)}\setminus K_5^{(r-1)}\,?$$
    By nesting of the cones, this is equivalent to $\min\{k\ge 0:DHD\in K_5^{(k)}\}=r$.

## Source or original work

    Jiachen Shen and Hui Zhong, Explicit Separators for Consecutive Levels of Parrilo’s Sum-of-Squares Hierarchy over the Copositive Cone, arXiv:2608.27743v1, 27 August 2026. DOI 10.48550/arXiv.2608.27743. §15 (Conclusions), first question, printed and PDF p. 31.

## Definitions and assumptions

    Let $C_5$ be the cycle on $\{1,\dots,5\}$ in cyclic order, $A_{C_5}$ its adjacency matrix, $I$ the identity and $J$ the all-ones matrix. The paper uses the real Horn matrix $H=2A_{C_5}+I-J$. The scaling is $DHD$ with $D=\operatorname{diag}(d_1,\ldots,d_5)$ and all $d_i>0$. A real symmetric matrix $M$ belongs to $K_5^{(k)}$ if the following polynomial is a finite sum of squares of real polynomials:
    $$\left(\sum_{i=1}^5 x_i^2\right)^k \left(\sum_{i,j=1}^5 M_{ij}x_i^2x_j^2\right).$$
    Lean orders the five coordinates as $(1,3,5,2,4)$ in the paper's labels, so the cyclically adjacent off-diagonal entries are $-1$. Simultaneous row and column relabeling preserves cone membership.
