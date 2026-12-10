# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Luo–McCullough–Tsikalas Question 9.3 on quotient positivity for complete pseudo-Pick pairs

## Original statement

    Let $X$ be a set and let $k,\ell:X\times X\to\mathbb C$ be reproducing kernels, with $k(x,y)\ne 0$ for every $x,y\in X$. Write $K\succeq 0$ when a scalar- or matrix-valued kernel $K$ is positive semidefinite, meaning that all its finite block matrices of evaluations are positive semidefinite.
    
    The pair $(k,\ell)$ is called **complete pseudo-Pick** if, for every pair of positive integers $n,m$, every list of points $z_1,\ldots,z_n\in X$, and every list of matrices $W_1,\ldots,W_n\in M_m(\mathbb C)$ satisfying
    
    $$\big[(I_m-W_iW_j^*)k(z_i,z_j)\big]_{i,j=1}^{n}\succeq 0,$$
    
    there exists a contractive multiplier $\Phi$ on the reproducing kernel Hilbert space $H_\ell\otimes\mathbb C^m$ such that $\Phi(z_i)=W_i$ for every $i$. Equivalently, $\Phi:X\to M_m(\mathbb C)$ interpolates the data and the matrix-valued kernel
    
    $$ (x,y)\longmapsto (I_m-\Phi(x)\Phi(y)^*)\ell(x,y) $$
    
    is positive semidefinite on $X$.
    
    If $(k,\ell)$ is complete pseudo-Pick, must the pointwise quotient kernel be positive semidefinite?
    
    $$\frac{\ell}{k}\succeq 0,\qquad (\ell/k)(x,y)=\frac{\ell(x,y)}{k(x,y)}.$$

## Source or original work

    Shuaibing Luo, Scott McCullough and Georgios Tsikalas, Beurling Criteria for Reproducing Kernels, arXiv:2607.25088v2, 14 August 2026. §9.2, p. 45 (PDF page 45), Definition 9.2 and Question 9.3.

## Definitions and assumptions

    Both scalar kernels are positive semidefinite. The denominator $k$ is nowhere zero on $X\times X$. The interpolation requirement ranges over all positive matrix sizes and all nonempty finite lists of observations, allowing repeated points. The multiplier acts on $H_\ell\otimes\mathbb C^m$ and has operator norm at most one.
