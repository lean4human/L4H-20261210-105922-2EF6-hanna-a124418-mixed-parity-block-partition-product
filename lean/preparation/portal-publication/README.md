# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s OEIS A124418 conjecture on the product formula for mixed-parity block partitions

## Original statement

    For every nonnegative integer $n$, let $T(n,k)$ be the number of set partitions of $\{1,2,\ldots,n\}$ having exactly $k$ blocks that contain both an odd integer and an even integer.
    
    Let $S_2(r,i)$ denote the Stirling number of the second kind, counting partitions of an $r$-element set into exactly $i$ nonempty blocks, and define
    $$
    A(r,k)=\sum_{i=0}^{r}S_2(r,i)\binom{i}{k}.
    $$
    This is the triangle OEIS A049020.
    
    Prove that for all integers $n\ge 0$ and $0\le k\le\lfloor n/2\rfloor$,
    $$
    T(n,k)=k!\,A\left(\left\lfloor\frac n2\right\rfloor,k\right)\,A\left(\left\lfloor\frac{n+1}2\right\rfloor,k\right).
    $$

## Source or original work

    Paul D. Hanna, conjecture contributed on 8 November 2006 to Emeric Deutsch’s OEIS entry A124418, FORMULA (%F).

## Definitions and assumptions

    The indices $n,k$ are nonnegative integers with $k\le\lfloor n/2\rfloor$. For $n=0$, the carrier is the empty set, which has one partition with zero blocks. The usual convention $\binom{i}{k}=0$ for $k>i$ applies.
