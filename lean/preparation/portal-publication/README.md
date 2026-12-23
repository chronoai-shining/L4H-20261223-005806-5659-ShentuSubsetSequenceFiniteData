# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finite data for Shentu's subset counting sequence through twenty thousand

## Original statement

    Set $a(1)=1$, $a(2)=2$ and $a(3)=3$. For every integer $n\ge4$, let $a(n)$ count the subsets $S\subseteq\{1,\ldots,n-1\}$ for which $\sum_{k\in S}a(k)=n$. The first $59$ terms, in order, are
    
    $(1,2,3,1,2,5,6,10,11,11,15,17,19,23,23,27,33,36,42,46)$
    
    $(49,56,61,66,72,78,86,96,106,114,123,132,143,157,170,184,198,211,229,244)$
    
    $(259,277,293,317,342,362,387,407,431,464,489,521,554,583,621,657,688,728,768)$
    
    For $8\le k\le20000$ one has $a(k)>k$. Among the first $20000$ terms precisely the first $141$ are at most $20000$, with $a(141)=19941$ and $a(142)=20559$. The only descent starts at $3$. The only adjacent ties are $a(9)=a(10)=11$ and $a(14)=a(15)=23$.
    
    One has $a(78)=1972$ and $a(k+1)\le (3/2)^{1/8}a(k)$ for $78\le k<20000$. The ratios $a(k+1)/a(k)$ at $k=78,19999$ round to $1.044,1.0006$ respectively. The values of $\log_2(a(2n)/a(n))$ for $n=100,1000,10000$ round to $4.296,7.682,12.086$ respectively.

## Source or original work

    Buyun Shentu introduced the sequence and the growth questions. His revision of December 6 distinguishes the unproved bound on successive terms from the implication it would yield.

## Definitions and assumptions

    Indices are positive integers. Each index may be chosen at most once. Equal values at different indices can be chosen independently, as with $a(1)=a(4)=1$. Descents and ties are restricted to the first $20000$ terms. Each rounded value has absolute error less than half a unit in its last decimal place.
