# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Abdelkhalek et al., Conjecture V.8 on independence of optimal states from the Rényi orders

## Original statement

    Let $X=(x_i)$ and $Y=(y_j)$ be orthonormal bases of a finite-dimensional complex Hilbert space, with overlap unitary $U_{ij}=\langle x_i,y_j\rangle$. For a density matrix $\rho$, put $p_X^\rho(i)=\langle x_i,\rho x_i\rangle$ and $p_Y^\rho(j)=\langle y_j,\rho y_j\rangle$.
    
    For a finite positive order $t$, write
    $$
    H_t(p)=\frac{\log\sum_i p_i^t}{1-t}\quad(t\ne1),\qquad
    H_1(p)=-\sum_i p_i\log p_i ,
    $$
    with the continuous convention for zero masses. At orders $(\alpha,\beta)$, call $\rho$ Pareto optimal if every density matrix $\sigma$ with
    $$
    H_\alpha(p_X^\sigma)\le H_\alpha(p_X^\rho),\qquad
    H_\beta(p_Y^\sigma)\le H_\beta(p_Y^\rho)
    $$
    has equality in both coordinates.
    
    For every fixed $U$, is every state that is Pareto optimal at one finite dual pair $(\alpha,\beta)$ also Pareto optimal at every finite dual pair $(\alpha',\beta')$, where all four orders are strictly greater than $1/2$ and
    $$
    \frac1\alpha+\frac1\beta=2,\qquad \frac1{\alpha'}+\frac1{\beta'}=2?
    $$

## Source or original work

    Kais Abdelkhalek, René Schwonnek, Hans Maassen, Fabian Furrer, Jörg Duhme, Philippe Raynal, Berthold-Georg Englert, and Reinhard F. Werner, “Optimality of entropic uncertainty relations”, arXiv:1509.00398v1 (1 September 2015). Journal citation: Int. J. Quantum Inf. 13, 1550045 (2015), DOI 10.1142/S0219749915500458. Section V.E, Conjecture V.8, PDF p. 21, and the exclusion of $\{1/2,\infty\}$ on pp. 21–22. Equation (2), p. 2, gives duality. Section II, p. 4, gives entropy and Pareto optimality.

## Definitions and assumptions

    The dimension is finite. The two projective measurements, their overlap unitary, and the state whose optimality is tested are fixed while the orders vary. Both the state and every competitor may be any positive semidefinite complex matrix of trace one. Both pairs satisfy (2) with all orders finite and strictly greater than $1/2$. The extremal pair $\{1/2,\infty\}$ is excluded.
