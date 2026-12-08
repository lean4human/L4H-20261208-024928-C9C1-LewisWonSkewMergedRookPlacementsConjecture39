# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lewis and Won’s Conjecture 3.9 on Skew-Merged Permutations and Rook Placements

## Original statement

    For every integer $n\geq 1$ and every permutation $w\in S_n$, $w$ is skew-merged if and only if $\operatorname{Grid}(w)$ admits exactly one or exactly two complete non-attacking rook placements.
    
    A permutation is skew-merged if its entries can be partitioned into an increasing subsequence and a decreasing subsequence. Equivalently it avoids both $3412$ and $2143$. A pattern occurs when four entries in increasing index order have that relative order.
    
    The grid $\operatorname{Grid}(w)$ is the $n\times n$ crossword grid with black squares $(i,w(i))$ and all other squares white. A complete non-attacking rook placement is a set of white squares meeting each maximal contiguous horizontal run and each maximal contiguous vertical run of white squares exactly once.

## Source or original work

    Joel Brewster Lewis and Robert Won, Non-attacking rook placements on crossword grids, arXiv:2609.03081v1 (2026), §3.3, Conjecture 3.9, p. 16.

## Definitions and assumptions

    The order $n$ is any positive integer and $w$ is any permutation of $\{1,\dots,n\}$. Across and down words are nonempty and include runs of length one.
