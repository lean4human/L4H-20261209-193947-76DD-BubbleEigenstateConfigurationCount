# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Closed formula for labelled bubble-eigenstate configurations on a ring (Mukherjee–Banerjee–Sengupta–Sen)

## Original statement

    Consider a cycle of $L$ labelled sites $0,1,\ldots,L-1$, where $L\in\mathbb{N}$ and $L\ge 5$. In the bubble construction of Mukherjee, Banerjee, Sengupta and Sen, each three-site unit is of type $X$ (energy $+1$) or $Y$ (energy $-1$), and successive units must be separated by at least two down spins.
    
    Model a placement by a set $B$ of centre sites. Call it admissible if for every ordered pair of distinct sites $a,b\in B$ the clockwise distance from $a$ to $b$ is at least five. Equivalently, this distance is $b-a$ if $a<b$ and $L+b-a$ if $a>b$. A subset $x\subseteq B$ specifies the $X$ centres, with all remaining centres labelled $Y$. The energy of $(B,x)$ is $2|x|-|B|$. Let $D_B(L,E)$ count all such pairs of energy $E\in\mathbb{Z}$ with admissible $B$. Translations count separately, and the empty placement counts once at energy zero.
    
    Prove that for every $L\ge 5$ and every integer $E$,
    $$
    D_B(L,E)=\mathbf{1}_{\{E=0\}}+\sum_{n=1}^{\lfloor L/5\rfloor}
    \left(\left\lfloor\frac{L\binom{L-4n-1}{n-1}}{n}\right\rfloor\right)A(n,E),
    $$
    where
    $$
    A(n,E)=\begin{cases}
    \displaystyle\binom{n}{(n+E)/2}, & n+E\equiv 0\pmod 2\ \text{and}\ |E|\le n,\\
    0,&\text{otherwise}.
    \end{cases}
    $$
    Here $\mathbf{1}_{\{E=0\}}$ equals one when $E=0$ and zero otherwise. The placement coefficient uses natural-number division, and the guarded binomial index is a nonnegative integer.

## Source or original work

    Bhaskar Mukherjee, Debasish Banerjee, K. Sengupta and Arnab Sen, Minimal model for Hilbert space fragmentation with local constraints, Phys. Rev. B 104, 155117 (2021), DOI 10.1103/PhysRevB.104.155117, arXiv:2106.14897v3 (11 October 2021). Section III, p. 7, the paragraph beginning “While we have not been able to find a closed form expression for the degeneracy of the different bubble eigenstates for an arbitrary L” and the configuration-count prescription on the same page. Section III, p. 6, Eqs. (3.1)–(3.5) give the units, exclusion rule and energies.

## Definitions and assumptions

    $L\in\mathbb{N}$ with $L\ge5$, and $E\in\mathbb{Z}$. The sites are labelled and the boundary is periodic. The source takes an even chain length in Section II, p. 3. This configuration-counting formulation extends the same placement rule to every $L\ge5$ and addresses the combinatorial count underlying the bubble construction.
