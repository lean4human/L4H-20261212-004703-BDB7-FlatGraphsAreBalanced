import Mathlib.Combinatorics.SimpleGraph.Clique

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
    (∀ u v, G.Adj u v →
      (Finset.univ.filter fun w => G.Adj u w ∧ G.Adj v w).card ≤ 2) →
    let evenMinusOdd : ℤ :=
      (Finset.range (Fintype.card V + 1)).sum fun k =>
        (-1 : ℤ) ^ k * ((G.cliqueFinset k).card : ℤ)
    Int.natAbs evenMinusOdd ≤ 1
