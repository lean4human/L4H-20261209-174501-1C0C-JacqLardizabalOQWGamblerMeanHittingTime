# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Jacq–Lardizabal mean hitting time conjecture for the open quantum gambler’s ruin

## Original statement

    For every $L,R\in M_2(\mathbb C)$ with $L^*L+R^*R=I_2$ and every integer $M\ge 3$, consider the nearest-neighbor open quantum walk on $\{0,\ldots,M\}$ with absorbing endpoints. Is the following true? There are real coefficient functions $h,j$ of $(M,k)$, chosen for the pair $(L,R)$ and the interval, such that $j(M,k)=-j(M,M-k)$ for every $1\le k\le M-1$ and such that, for every such $k$ and every initial density matrix $\rho$, the first-absorption mean is finite and satisfies
    
    $$
    E_{k,\rho}(\tau)
    =1+h(M,M-k)\rho_{11}+h(M,k)\rho_{22}+j(M,k)\operatorname{Re}(\rho_{12}).
    $$

## Source or original work

    Thomas S. Jacq and Carlos F. Lardizabal, Open Quantum Random Walks on the Half-Line: The Karlin–McGregor Formula, Path Counting and Foster’s Theorem. arXiv:1701.08400v3 (9 August 2017). J. Stat. Phys. 169, 547–594 (2017). DOI 10.1007/s10955-017-1876-x. arXiv:1701.08400v3, p. 19, §5, Remark 5.3, equation (5.33) and the final two sentences. The interval and transition assumptions are in §1.2, p. 5, Theorem 1.7. First visits are defined in §2.5, p. 8, equations (2.11)–(2.12), and §5, pp. 16–17.

## Definitions and assumptions

    The initial position is $k$ and $\rho\in M_2(\mathbb C)$ is positive semidefinite with trace one. At each interior site $L$ acts on a left step and $R$ acts on a right step. The first absorption time $\tau$ is the first visit to $\{0,M\}$. Let $\mathcal A_n(k,M)$ be the length-$n$ step words whose strict prefixes stay in the interior and whose last step reaches an endpoint. For $w\in\mathcal A_n(k,M)$ let $W_w=K_n\cdots K_1$, where $K_s$ is the step matrix at step $s$. Use the first-absorption series
    
    $$
    E_{k,\rho}(\tau)=\sum_{n\ge 1} n\sum_{w\in\mathcal A_n(k,M)}
      \operatorname{Tr}(W_w\rho W_w^*).
    $$
    
    The diagonal entries $\rho_{11}$ and $\rho_{22}$ are real. The indices in the displayed formula start at $1$.
