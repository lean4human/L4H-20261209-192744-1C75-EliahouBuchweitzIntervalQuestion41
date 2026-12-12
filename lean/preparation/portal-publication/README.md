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

## Source attribution

Authors: Shalom Eliahou, Juan Ignacio García-García, Daniel Marín-Aragón, Alberto Vigneron-Tenorio

Location: §4, Question 4.1, printed and PDF p. 12. Both the finite-integer-set and numerical-semigroup gapset scopes.

Eliahou, García-García, Marín-Aragón and Vigneron-Tenorio pose both forms of Question 4.1. Buchweitz discovered the Weierstrass obstruction that motivates the question. The Trureturing dossier records a numerical semigroup gapset whose Buchweitz set consists of two and six. The fixed Trureturing universal realization theorem supplies a gapset whose Buchweitz set consists of two and four, with three absent. Considering the same gapset as a finite set of integers preserves its Buchweitz set.

Previous manuscript commit: `ef6b1d151370e5ea20ca0f5e8077125dc46f8fd0`

## 中文题面

设 $A$ 为有限整数集。对 $n\ge 1$，令 $nA$ 为恰好取 $n$ 个 $A$ 中元素所得的和集，允许重复取元素。定义带符号的超额函数与 Buchweitz 集如下。

$$
\beta_A(n)=|nA|-(2n-1)(|A|-1),\qquad
\mathcal{B}(A)=\{n\in\mathbb{N}_0\mid n\ge 2,\ \beta_A(n)>0\}.
$$

$\mathcal{B}(A)$ 总是整数区间吗？也就是说，若 $r,t\in\mathcal{B}(A)$，且整数 $s$ 满足 $r\le s\le t$，是否必有 $s\in\mathcal{B}(A)$？当 $A$ 为数值半群的缺口集时，这一性质是否总成立？

## Mathematical value

For a numerical semigroup of genus at least two, strictly positive Buchweitz excess of its gapset at any index of at least two rules out the semigroup being Weierstrass. The interval question asks whether an index between two members of the Buchweitz set can be absent from it.

## 中文价值说明

对属至少为二的数值半群，若其缺口集在某个至少为二的指标处的 Buchweitz 超额严格为正，该半群就不能是 Weierstrass 半群。区间问题问的是，Buchweitz 集的两个成员之间能否有一个指标不属于该集。
