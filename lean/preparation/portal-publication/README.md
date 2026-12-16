# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bing–Borsuk conjecture on homogeneous absolute neighborhood retracts

## Original statement

    For every nonnegative integer $n$, is every nonempty separable metrizable space of Lebesgue covering dimension exactly $n$ that is topologically homogeneous and is an absolute neighborhood retract a topological $n$-manifold without boundary? This means that every point has an open neighborhood homeomorphic to an open subset of $\mathbb{R}^n$.

## Source or original work

    R. H. Bing and Karol Borsuk, Some Remarks Concerning Topologically Homogeneous Spaces, Annals of Mathematics, 1965. Halverson and Repovš, arXiv version 2, page 4, Section 3, Conjecture 3.1. Section 2 defines manifolds and homogeneity on page 2 and absolute neighborhood retracts on page 3.

## Definitions and assumptions

    - The topology of $X$ is induced by a metric, and $X$ has a countable dense subset.
    - For every pair of points $x,y\in X$, a homeomorphism of $X$ onto itself sends $x$ to $y$.
    - For each closed embedding $e\colon X\to Y$ into a metrizable space, there is an open set $U\subseteq Y$ containing $e(X)$ and a continuous map $r\colon U\to X$ with $r(e(x))=x$ for all $x\in X$.
    - Covering dimension at most $n$ means that every finite open cover has a finite open refinement that still covers $X$, with at most $n+1$ members containing any given point. Covering dimension exactly $n$ means that $n$ is the least nonnegative integer with this property.
