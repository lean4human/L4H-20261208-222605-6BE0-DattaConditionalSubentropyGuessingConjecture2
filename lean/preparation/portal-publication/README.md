# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Datta–Dorlas–Jozsa–Benatti Conjecture 2 on conditional subentropy and guessing probability

## Original statement

    Show that every finite classical–quantum state satisfies the following bound.
    $$
    Q(X\mid B)=Q(\rho_{XB})-Q(\rho_B)\leq -\ln p_{\mathrm{guess}}(X\mid B).
    $$
    
    The right-hand side is the conditional min-entropy $H_{\min}(X\mid B)$ by Eq. (17).

## Source or original work

    Nilanjana Datta, Tony Dorlas, Richard Jozsa and Fabio Benatti, Properties of subentropy, arXiv:1310.1312v1 (4 October 2013). Journal version J. Math. Phys. 55, 062203 (2014), DOI 10.1063/1.4882935. arXiv:1310.1312v1, §2.5.1, p. 9, Conjecture 2 immediately after Eq. (17). Subentropy is given by Eqs. (2)–(4), p. 2, and the c-q state and conditional subentropy by Eqs. (13)–(14), p. 8.

## Definitions and assumptions

    Let $X$ be a finite nonempty set and $B$ a nonzero finite-dimensional complex Hilbert space. Let $(p_x)$ be any probability distribution on $X$, and let $\rho_B^x$ be any density operator on $B$ for each $x\in X$. Use the classical basis $|x\rangle$ to define the joint and reduced states.
    $$
    \rho_{XB}=\sum_x |x\rangle\langle x|\otimes p_x\rho_B^x,\qquad
    \rho_B=\sum_x p_x\rho_B^x.
    $$
    
    For a density operator $\rho$ of dimension $d$ with eigenvalues $\lambda$, use the subentropy from Eqs. (2)–(4).
    $$
    Q(\rho)=d\int_{\Delta_d} -(\lambda\cdot t)\ln(\lambda\cdot t)\,d\mu(t)
                 -\sum_{k=2}^{d}\frac1k,\qquad
    \Delta_d=\left\{t\in\mathbb R_{\geq 0}^d:\sum_i t_i=1\right\}.
    $$
    
    Here $\mu$ is uniform probability measure on $\Delta_d$, with density $(d-1)!$ in the first $d-1$ coordinates. Use natural logarithms and the convention $0\ln 0=0$. The guessing probability is the optimal success probability over all POVMs on $B$ with outcomes labelled by $X$.
    $$
    p_{\mathrm{guess}}(X\mid B)=\max_{\{E_x\}}\sum_x p_x\operatorname{Tr}(E_x\rho_B^x),
    \qquad E_x\succeq 0,\quad \sum_x E_x=I_B.
    $$
