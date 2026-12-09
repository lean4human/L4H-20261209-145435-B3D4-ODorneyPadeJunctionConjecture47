# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    O’Dorney’s Conjecture 4.7 on invisible junctions

## Original statement

    For \(0\le j\le 2i\), let \(\beta_j\) be the coefficient of \(X^{2i-j}\) in \(h(X)^{i-1}(X-\alpha)^2\). Set \(\beta_j=0\) for all other integers \(j\). Define the Toeplitz determinant
    \[
    \Upsilon_{k,i}(\alpha)=\det\!\left[(\beta_{i+c-r})_{0\le r,c<k-i}\right],
    \]
    where \(r\) and \(c\) index rows and columns, respectively.
    
    The conjecture asserts that for every choice of \(a,b,k,i\) satisfying the assumptions,
    \[
    \Upsilon_{k,i}(\alpha)=0\quad\Longrightarrow\quad k=4,\qquad i=3,\qquad a^2=b,
    \]
    with all three equalities required.

## Source or original work

    Evan M. O’Dorney, Two-point Padé approximation and patterns in continued fractions for (Fₙ₊₁/Fₙ)ᵏ, arXiv:2611.01029v1 (2026). DOI 10.48550/arXiv.2611.01029. Conjecture 4.7 and Exercise 4.6, equation (4.2), on printed p. 16.

## Definitions and assumptions

    Let \(a,b\) be nonzero integers with \(D=a^2+4b>0\). Let \(k,i\) be integers with \(1\le i<k\). Write \(h(X)=X^2-aX-b\) and \(\alpha=(a+\sqrt D)/2\), the larger real root of \(h\). The coefficients and determinant lie in \(K=\mathbb Q(\alpha)\subseteq\mathbb R\).
