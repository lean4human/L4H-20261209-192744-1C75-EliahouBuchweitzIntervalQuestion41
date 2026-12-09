# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Buchweitz interval question (Eliahou et al., Question 4.1)

## Original statement

    For a finite set $A$ of integers and $n\ge 1$, let $nA$ be the set of sums of exactly $n$ elements of $A$, with repetitions allowed. Define the signed excess and the Buchweitz set by
    
    $$
    \beta_A(n)=|nA|-(2n-1)(|A|-1),\qquad
    \mathcal{B}(A)=\{n\in\mathbb{N}_0\mid n\ge 2,\ \beta_A(n)>0\}.
    $$
    
    Is $\mathcal{B}(A)$ always an interval of integers? In other words, whenever $r,t\in\mathcal{B}(A)$ and $r\le s\le t$ for an integer $s$, must $s\in\mathcal{B}(A)$? Does this property hold for every gapset of a numerical semigroup?

## Source or original work

    Shalom Eliahou, Juan Ignacio García-García, Daniel Marín-Aragón and Alberto Vigneron-Tenorio, The Buchweitz set of a numerical semigroup, arXiv:2011.09187v2 (24 November 2020). §4, Question 4.1, printed and PDF p. 12. Both the finite-integer-set and numerical-semigroup gapset scopes.

## Definitions and assumptions

    The general question allows every finite subset of $\mathbb{Z}$. A numerical semigroup is a subset $S\subseteq\mathbb{N}_0$ containing $0$, closed under addition and with finite complement. Its gapset is $G=\mathbb{N}_0\setminus S$. The interval condition admits empty sets, singletons and unbounded integer intervals.
