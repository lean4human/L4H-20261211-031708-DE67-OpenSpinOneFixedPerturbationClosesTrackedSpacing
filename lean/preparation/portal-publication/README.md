# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Tracked level spacing at fixed perturbation in the open spin-one chain

## Original statement

    For each integer $L\ge 2$, let $\mathcal H_L=(\mathbb C^3)^{\otimes L}$. For $j=0,1$, let $P^{(j)}_{x,x+1}$ be the orthogonal projector onto the total-spin-$j$ subspace on sites $x,x+1$, acting as the identity on all other sites. Define the open-chain Hamiltonian
    $$
    H_1(\varepsilon,L)=\sum_{x=1}^{L-1}\bigl(P^{(0)}_{x,x+1}-\varepsilon P^{(1)}_{x,x+1}\bigr).
    $$
    Write $D_L=\dim_{\mathbb C}\ker H_1(0,L)$ for the ground-state degeneracy at zero perturbation. Write $\lambda_1(\varepsilon,L)\le\cdots\le\lambda_{3^L}(\varepsilon,L)$ for the eigenvalues in nondecreasing order, counted with multiplicity.
    
    The conjecture is that for every fixed real $\varepsilon$ with $0<|\varepsilon|<1$,
    $$
    \lim_{L\to\infty}\bigl(\lambda_{D_L+1}(\varepsilon,L)-\lambda_{D_L}(\varepsilon,L)\bigr)=0.
    $$

## Source or original work

    Robert Ferydouni and Bruno Nachtergaele, On the Spectrum of Some Temperley–Lieb Spin Chains (2026), arXiv:2609.38074v1. Section 6.2.1, pages 32–33, Equation (6.9) and the paragraph immediately preceding Equation (6.10).

## Definitions and assumptions

    The boundaries are open. The perturbation parameter $\varepsilon$ can have either sign and stays fixed as $L$ tends to infinity through the integers.
