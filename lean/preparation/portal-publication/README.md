# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Stasiuk–Lütkenhaus–Tan operational error-state erasure conjecture

## Original statement

    Let $E$ be a finite-dimensional complex Hilbert space and let $\sigma_{E\mid ab}$, for $a,b\in\{0,1\}$, be Eve’s four conditional density operators conditioned on Alice’s and Bob’s binary outputs in a key-generation round before bit symmetrization. Write $\bar a=a\oplus 1$ and $\bar b=b\oplus 1$. On $E\otimes T$, where $T$ is the public flip-bit register, form the states in equation (6) of the paper
    $$
    \rho_{ET\mid ab}
    =\tfrac12\sigma_{E\mid ab}\otimes |0\rangle\langle 0|_T
    +\tfrac12\sigma_{E\mid\bar a\bar b}\otimes |1\rangle\langle 1|_T.
    $$
    
    For every such $E$ and every choice of the four states, does there exist a single completely positive trace-preserving map $\Phi$ from operators on $E\otimes T$ to operators on $E\otimes T$ satisfying the following equalities?
    $$
    \begin{aligned}
    \Phi(\rho_{ET\mid 00}) &= \rho_{ET\mid 00},\\
    \Phi(\rho_{ET\mid 11}) &= \rho_{ET\mid 11},\\
    \Phi(\rho_{ET\mid 01}) &= \Phi(\rho_{ET\mid 10})
    \end{aligned}
    $$

## Source or original work

    Stasiuk, Lütkenhaus and Tan pose the operational conjecture in §III A, p. 5, immediately after Theorem 2 of arXiv:2212.06975v3. Equation (6) on p. 3 specifies the flagged states. The paper discusses the same conjecture in §IV, pp. 7–8.

## Definitions and assumptions

    Each $\sigma_{E\mid ab}$ is positive semidefinite with trace one. The two orthogonal flag states of $T$ enter with weight $1/2$ as specified in equation (6). The map may act jointly on both registers and must satisfy the three equalities simultaneously.
