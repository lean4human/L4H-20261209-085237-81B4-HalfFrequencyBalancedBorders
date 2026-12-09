# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Half limiting letter frequency and balanced borders (Bóna–Maga–Richey, Conjecture 6.1, first sentence)

## Original statement

    Let $w$ be a nonempty finite word over $\{0,1\}$. For each integer $n\ge 1$, let $\Omega_n^w$ be the set of binary words of length $n$ that do not contain $w$ as a contiguous factor. Write $|u|_1$ for the number of ones in $u$ and define
    $$\rho_n^w=\frac{\sum_{u\in\Omega_n^w}|u|_1}{n|\Omega_n^w|}.$$
    
    A border of $w$ is a nonempty prefix that is also a suffix of $w$. This includes $w$ itself. A border $b$ is balanced if $2|b|_1=|b|$. Write $\mathcal B(w,w)$ for the set of borders of $w$.
    
    Is it true for every such $w$ that
    $$\lim_{n\to\infty}\rho_n^w=\frac12\quad\Longleftrightarrow\quad\forall b\in\mathcal B(w,w),\ 2|b|_1=|b|.$$

## Source or original work

    Miklós Bóna, Balázs Maga, Jacob Richey. Letter frequency in shifts of finite type with one forbidden word. arXiv:2606.06655v2 (2026). §6, Conjecture 6.1, first sentence (printed p. 20).

## Definitions and assumptions

    The alphabet is $\{0,1\}$ and exactly one nonempty finite word is forbidden as a contiguous factor. The limit runs over the positive lengths $n$. Convergence to $\tfrac12$ is the left-hand side of the equivalence.
