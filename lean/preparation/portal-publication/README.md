# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pudelko’s Conjecture 2 on the period count for the alternating cyclotomic recurrence

## Original statement

    Let $p$ be an odd prime and $m$ any positive integer. Consider the order-$p-1$ recurrence with characteristic polynomial $\Phi_{2p}(x)=\sum_{i=0}^{p-1}(-x)^i$ over $\mathbb{Z}/m\mathbb{Z}$. Let $C(p,m)$ count its distinct periods over all initial vectors, identifying cyclic shifts of the least positive period blocks. Does the following identity hold for every such $p$ and $m$?
    
    $$C(p,m)=\frac{m^{p-1}+(p-1)(1+\gcd(p,m))+\gcd(2,m)^{p-1}}{2p}.$$

## Source or original work

    Marc T. Pudelko, Modular Periodicity of Random Initialized Recurrences, arXiv:2510.24882v5 (9 April 2026). §2, Conjecture 2 (pp. 3–4), equation (5) and the worked example with p = 5 and m = 10 (p. 4). Recurrence convention in §1, equations (1)–(2), pp. 1–2.

## Definitions and assumptions

    Choose $(a_0,\ldots,a_{p-2})\in(\mathbb{Z}/m\mathbb{Z})^{p-1}$ freely. The recurrence is
    
    $$\sum_{i=0}^{p-1}(-1)^i a_{n+i}=0\qquad(n\ge 0).$$
    
    Each initial vector determines one sequence, periodic from index zero. A sequence contributes the block of its first $L$ terms, where $L$ is its least positive period. Blocks of the same length represent one distinct period exactly when they are cyclic rotations of each other.
    
    The worked example uses the third row of equation (5) when both $p$ and $2$ divide $m$. Accordingly, the first row applies when only $p$ divides $m$, and the second when only $2$ divides $m$. The stated domain also includes moduli divisible by neither. The uniform formula gives $\frac{m^{p-1}-1}{2p}+1$ in this fourth case, including $m=1$.
