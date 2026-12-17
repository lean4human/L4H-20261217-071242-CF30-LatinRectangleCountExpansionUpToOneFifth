# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godsil and McKay’s conjecture on the five-term exponential expansion of Latin rectangle counts for heights up to one fifth of the width

## Original statement

    For a positive integer $n$ and a nonnegative integer $k$ with $5k\le n$, let $L(k,n)$ count the labelled $k\times n$ Latin rectangles on $n$ symbols. Each row is a permutation of the symbols, and the entries in each column are distinct. Write $[n;k]=n(n-1)\cdots(n-k+1)$ for the descending factorial, with $[n;0]=1$. Define the five explicit terms in $\ell(k,n)$ by
    
    $$
    \begin{aligned}
    P(k,n)={}&\frac{1}{4n}+\frac{k-1}{6n^2}+\frac{k^2-k-1}{8n^3}\\
    &+\frac{12k^3-13k^2-13k-6}{120n^4}\\
    &+\frac{15k^4-18k^3-18k^2-28k+47}{180n^5}.
    \end{aligned}
    $$
    
    Do there exist a real constant $C>0$ and a natural number $N$ such that for every positive integer $n\ge N$ and every nonnegative integer $k$ with $5k\le n$, there is a real $r_{k,n}$ with $|r_{k,n}|\le C k^5/n^6$ for which the following product formula holds?
    
    $$
    L(k,n)=(n!)^k\left(\frac{[n;k]}{n^k}\right)^n
    \exp\bigl(k(k-1)(P(k,n)+r_{k,n})\bigr).
    $$
    
    Here $\ell(k,n)=P(k,n)+r_{k,n}$. For fixed $k$, re-expanding the product in powers of $1/n$ gives the following first two corrections, as displayed after Theorem 6.5.
    
    $$
    \begin{aligned}
    \frac{L(k,n)}{(n!)^k e^{-\binom{k}{2}}}
    ={}&1-\frac{k(k-1)(k-2)}{6n}\\
    &+\frac{k(k-1)^2(k-2)(k^2-2k-6)}{72n^2}+\cdots.
    \end{aligned}
    $$
    
    This is the Theorem 6.5 clause of Conjecture A. Theorem 1.1 and Conjecture B concern the relative asymptotic in equation (3), in the original and conjectured sublinear height ranges, respectively.

## Source or original work

    C. D. Godsil and B. D. McKay, Asymptotic Enumeration of Latin Rectangles, Journal of Combinatorial Theory, Series B 48 (1990), 19–44. DOI 10.1016/0095-8956(90)90128-M. Printed p. 42 (PDF page 24), Conjecture A, the clause extending Theorem 6.5. Printed p. 40 (PDF page 22), Theorem 6.5, the product formula for the count, its five exponent terms and remainder, and the power expansion immediately below.

## Definitions and assumptions

    Rows, columns, and symbols are labelled. The same $C$ and $N$ must work for all eligible $n$ and $k$. The range includes $k=0$ and $k=1$, where the product formula gives $L(0,n)=1$ and $L(1,n)=n!$.
