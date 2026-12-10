# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The off-diagonal Rado number f(Lₖ, U₃) for every k ≥ 4 (Gaiser–Zavhorodko, Open Problem 5.2)

## Original statement

    Let $L_k$ and $U_3$ be the additive and unit-fraction equations
    $$
    \sum_{i=1}^{k}x_i=y,\qquad \frac{1}{u_1}+\frac{1}{u_2}+\frac{1}{u_3}=\frac{1}{v}.
    $$
    The off-diagonal Rado number $f(L_k,U_3)$ is the least positive integer $N$ such that every red–blue coloring of $\{1,\ldots,N\}$ contains an all-red solution to $L_k$ or an all-blue solution to $U_3$.
    
    Open Problem 5.2 asks whether, for every $k>\ell\ge 3$, the value $f(L_k,U_\ell)$ is of the form $k\ell(\ell-h+1)$ for some integer $1\le h\le\ell$. Here $U_\ell$ has $\ell$ reciprocal summands. For $\ell=3$, the three allowed values are $9k$, $6k$, and $3k$, corresponding to $h=1,2,3$, respectively.
    
    Prove that for every integer $k\ge 4$,
    $$
    f(L_k,U_3)=9k.
    $$
    Thus every coloring at $N=9k$ must contain one of the prescribed solutions, and for each positive $N<9k$ there must be a coloring that avoids both.

## Source or original work

    Collier Gaiser and Mykyta Zavhorodko, Off-diagonal Rado numbers for equations with unit fractions, arXiv:2612.02949v1 (2026), DOI 10.48550/arXiv.2612.02949. Section 5, Open Problem 5.2, printed p. 16. This entry fixes ℓ = 3 and asserts the value corresponding to h = 1 for every k ≥ 4.

## Definitions and assumptions

    A coloring assigns red or blue to each integer of $\{1,\ldots,N\}$. In each solution all inputs and the output lie in this interval and have the prescribed color. Entries may repeat.
