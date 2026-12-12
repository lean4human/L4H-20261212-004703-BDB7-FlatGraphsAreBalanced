# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are all flat graphs balanced? (Teimoori Faal, Conjecture Two)

## Original statement

    Is every finite simple undirected flat graph $G$ balanced? Equivalently, does $D_{\mathrm{clique}}(G)\le 1$ hold for every such graph?

## Source or original work

    Hossein Teimoori Faal, On Clique Roots of Flat Graphs, arXiv version one, 17 December 2021. Conjecture Two appears in Section Four on printed page six.

## Definitions and assumptions

    A graph is flat if every edge belongs to at most two triangles. For a graph $G$ on $n$ vertices, let $c_k(G)$ count its cliques of size $k$, with $c_0(G)=1$ for the empty clique. A clique is odd or even according to its number of vertices. Define
    $$D_{\mathrm{clique}}(G)=\left|\sum_{\substack{0\le k\le n\\ k\equiv 1\pmod{2}}}c_k(G)-\sum_{\substack{0\le k\le n\\ k\equiv 0\pmod{2}}}c_k(G)\right|.$$
    A graph is balanced when this absolute difference is at most one.
