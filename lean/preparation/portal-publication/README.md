# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Girard and Plagne’s uniqueness conjecture for longest minimal zero-sum sequences in integer squares

## Original statement

    Let $m\ge 2$ be an integer, let $B_m=\{(x,y)\in\mathbb{Z}^2\mid -m\le x\le m,\ -m\le y\le m\}$, and let $q=q(m)$ be the least prime that does not divide $m$. Define $S(m)$ by its terms and multiplicities.
    
    - $q\cdot(m-1)+m$ copies of $(m,m)$.
    - $2m^2-mq$ copies of $(-m,m-1)$.
    - $2m^2-m$ copies of $(m-q,-m)$.
    
    For every such $m$, the conjecture asserts that $S(m)$ is a minimal zero-sum sequence of maximum length in $B_m$, and every minimal zero-sum sequence of maximum length in $B_m$ is obtained from $S(m)$ by applying the same square symmetry to all terms and reordering the terms.

## Source or original work

    Benjamin Girard and Alain Plagne, The Davenport constant of low-dimensional boxes, Section Two, the uniqueness clause of Conjecture One on printed page three.

## Definitions and assumptions

    A nonempty finite sequence $v_1,\ldots,v_\ell$ is minimal zero-sum if $\sum_{i=1}^{\ell} v_i=0$ and $\sum_{i\in I}v_i\ne 0$ for every nonempty proper subset $I\subsetneq\{1,\ldots,\ell\}$. Its length $\ell$ counts repetitions. Maximum length is taken over all minimal zero-sum sequences in the box, of any support size. The eight square symmetries act by independent changes of sign of the two coordinates, optionally followed by interchanging the coordinates.
