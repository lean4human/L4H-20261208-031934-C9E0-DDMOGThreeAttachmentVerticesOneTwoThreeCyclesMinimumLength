# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum common cycle lengths with exactly three attachment vertices and one, two or three directed cycles

## Original statement

    For each $p\in\{1,2,3\}$, take the disjoint union of $p$ directed cycles of common length $L\ge 3$. It is feasible if it can be attached by the unshifted weighted sum to some finite difference distance magic oriented graph with exactly three base vertices incident to the added arcs, and the combined labeling is difference distance magic. Determine the least feasible $L$ in each case. The claimed values for $p=1,2,3$ are $12,6,4$, respectively. Prove that each length is attained and every feasible length in its case is at least that value.

## Source or original work

    Question 1.10 in arXiv:2611.10196v1, with exactly three attachment vertices and one, two or three directed cycles. Definitions 1.4–1.5 specify the unshifted weighted sum. Theorem 2.1 constructs the two-cycle witness at length six.

## Definitions and assumptions

    The base has some order $n$ and a bijective difference distance magic labeling by $1,\ldots,n$. The cycle vertices are labeled bijectively by $n+1,\ldots,n+pL$. The internal weight of a cycle vertex is its predecessor label minus its successor label. An internal weight $+a$ adds an arc from the cycle vertex to the base vertex labeled $a$, and $-a$ adds the reverse arc. Every nonzero magnitude must be at most $n$. Exactly three magnitudes are used, and for each one the sums of the actual cycle labels in the two signed classes must agree. The balance conditions characterize feasibility over some base, since an edgeless base can realize any balanced labeling.
