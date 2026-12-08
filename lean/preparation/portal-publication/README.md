# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cigler’s Conjecture 3 on Narayana Polynomial Expansions in Even Strips

## Original statement

    Prove that for every such $m,n$, the following two polynomial identities hold.
    
    $$C_{n+1}^{(2m)}(t)=\sum_{j=0}^{\lfloor n/2\rfloor} C_j^{(m-1)}\binom{n}{2j}t^j(1+t)^{n-2j},$$
    
    $$c_{n+1}^{(2m)}(t)=\sum_{j=0}^{\lfloor n/2\rfloor}(-1)^j C_j^{(m-1)}\binom{\lfloor n/2\rfloor}{j}t^j(1+t)^{n-2j}.$$

## Source or original work

    Johann Cigler, Some sequences and number triangles which are related to Narayana polynomials and to q-Narayana polynomials for q=-1, arXiv:2608.03363v2, 2 September 2026. DOI 10.48550/arXiv.2608.03363. §4, Conjecture 3, p. 21, both displayed identities (Conjecture 2, p. 18 in v1). Path weights are defined in §1, p. 2 and §2, pp. 6–7, and the coefficient triangles in §4, equation (75), p. 16.

## Definitions and assumptions

    Let $m,n$ be integers with $m\ge1$ and $n\ge0$. For nonnegative integers $h,r$, a Dyck path of semilength $r$ consists of $2r$ steps $(1,1)$ or $(1,-1)$ from $(0,0)$ to $(2r,0)$, with every height in the strip $0\le y\le h$. Write $C_r^{(h)}$ for the number of such paths. For a weight sequence $(\tau_k)_{k\ge0}$, give every up-step weight $1$ and every down-step arriving at height $k$ weight $\tau_k$. The weight of a path is the product of its step weights, with the empty product equal to $1$. Define $C_r^{(h)}(t)$ and $c_r^{(h)}(t)$ as the sums of path weights for the respective periodic sequences $(1,t,1,t,\ldots)$ and $(1,t,-1,-t,1,t,-1,-t,\ldots)$. Work in $\mathbb{Z}[t]$.
