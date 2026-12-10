# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s conjecture on the common sixth-order recurrence for constant-stress arrays (OEIS A235289)

## Original statement

    For positive integers $n,k$, let $T(n,k)$ be the number of $(n+1)\times(k+1)$ arrays with entries in $\{0,1,2,3\}$ such that every contiguous $2\times2$ block $\left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right)$ satisfies $\left|(a+d)-(b+c)\right|=4$. Prove both identities for all $n,k\ge 1$.
    
    $$
    \begin{aligned}
    T(n+6,k) &= 3T(n+5,k)+3T(n+4,k)-15T(n+3,k)\\
             &\quad{}+4T(n+2,k)+18T(n+1,k)-12T(n,k),\\
    T(n,k+6) &= 3T(n,k+5)+3T(n,k+4)-15T(n,k+3)\\
             &\quad{}+4T(n,k+2)+18T(n,k+1)-12T(n,k).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A235289 (entry dated 5 January 2014). FORMULA, the parenthetical “apparently every row and column satisfies the same order 6 recurrence” and the formula labeled “k=2..7”. See the entry heading and OFFSET (1,1) for the count and indexing.

## Definitions and assumptions

    Count arrays as assignments to fixed cells. The table starts at $T(1,1)$, so the recurrence starts at index $7$ along either varying dimension.
