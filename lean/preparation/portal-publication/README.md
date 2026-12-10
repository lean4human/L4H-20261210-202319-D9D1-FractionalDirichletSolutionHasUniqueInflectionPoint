# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Li, Morgan and Siegrist’s Conjecture 6.1 on Uniqueness of the Concavity Transition

## Original statement

    For every real order $1<\alpha<2$ and every forcing $f$ satisfying the assumptions below, let $F$ be the unique weak solution of the homogeneous Dirichlet problem
    $$
    \mathcal{D}_{0+}^{\alpha}F(x)=f(x),\quad x\in(0,1),
    \qquad F(0)=F(1)=0.
    $$
    Equation (7) gives its integral representation
    $$
    F(x)=(\mathcal{I}_{0+}^{\alpha}f)(x)-(\mathcal{I}_{0+}^{\alpha}f)(1)x^{\alpha-1},
    \qquad 0\le x\le 1.
    $$
    Conjecture 6.1 asserts that $F''$ has exactly one zero $\xi\in(0,1)$ and changes sign there. The sign change means that some $\delta>0$ satisfies $(\xi-\delta,\xi+\delta)\subset(0,1)$ and $F''(y)F''(z)<0$ whenever $\xi-\delta<y<\xi<z<\xi+\delta$. Thus $\xi$ is the unique inflection point of $F$.

## Source or original work

    Yulong Li, Rachel Morgan and Michael Siegrist, Concavity structure of fractional differential equations and zeros of Mittag–Leffler functions, The Journal of Analysis, version of record published 13 October 2026. DOI 10.1007/s41478-026-01192-9. Section 6, Conjecture 6.1 (Uniqueness of the concavity transition). Theorem 5.2 gives the hypotheses. Section 3, equations (6) and (7), specifies the weak solution and its representation. Definition 1.1 defines the operators.

## Definitions and assumptions

    As in Theorem 5.2, the real-valued forcing satisfies $f\in C([0,1])\cap C^1((0,1])$ and $f(1)=0$. On $[0,1]$, it satisfies $f\ge 0$ and $f\not\equiv 0$. The weighted right-hand limit is
    $$
    \lim_{x\to0^+}x^{\frac{3-\alpha}{2-\alpha}}f'(x)=0.
    $$
    For $\beta>0$, the left-sided Riemann–Liouville fractional integral with lower endpoint zero is given by the following formula whenever the integral is finite.
    $$
    (\mathcal{I}_{0+}^{\beta}u)(x)=\frac{1}{\Gamma(\beta)}
    \int_0^x (x-t)^{\beta-1}u(t)\,dt,\qquad 0<x\le 1.
    $$
    At zero, the integral of the continuous forcing is defined by continuity. For $1<\alpha<2$, the left-sided derivative is $\mathcal{D}_{0+}^{\alpha}u=\frac{d^2}{dx^2}\mathcal{I}_{0+}^{2-\alpha}u$ wherever the right-hand side exists.
